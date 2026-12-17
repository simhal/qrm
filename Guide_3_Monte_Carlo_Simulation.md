---
title: "Monte Carlo Simulation"
subtitle: "Guide 3 — Monte Carlo Methods for Pricing and Risk"
course: "Quantitative Risk Management and Derivative Pricing"
author: "Dr. Simon Haller"
lang: en
---

**Prerequisites:** Basic probability, portfolio returns, geometric Brownian motion, derivative pricing, VaR and Expected Shortfall

## Introduction

Monte Carlo simulation evaluates financial quantities by generating random scenarios from a specified model and averaging or summarizing the resulting outcomes. It is especially useful when analytical solutions are unavailable, when payoffs depend on an entire path, or when portfolios contain many interacting risk factors.

This guide connects two applications from the preceding guides: **pricing derivatives under a risk-neutral model** and **measuring portfolio risk under a real-world model**. The simulation machinery is similar, but the probability model and economic question are different.

The Python examples use **NumPy**, **Matplotlib**, and (for one analytical benchmark) **SciPy**. Each example is self-contained and uses a fixed random seed for reproducibility.

## 1. The Monte Carlo principle

For a random variable $X$ and a function $g$, suppose we want to calculate

$$
\mu=\mathbb E[g(X)].
$$

Generate $N$ independent scenarios $X^{(1)},\ldots,X^{(N)}$. The Monte Carlo estimator is

$$
\boxed{\hat\mu_N=\frac{1}{N}\sum_{k=1}^N g(X^{(k)})}.
$$

If $g(X)$ has finite variance, the estimator has standard error

$$
\operatorname{SE}(\hat\mu_N)
=\frac{\sqrt{\operatorname{Var}(g(X))}}{\sqrt N}
\approx\frac{s_g}{\sqrt N},
$$

where $s_g$ is the sample standard deviation. The law of large numbers provides convergence; the central limit theorem motivates approximate confidence intervals such as $\hat\mu_N\pm1.96\,\widehat{\operatorname{SE}}$.

**Important consequence:** Halving Monte Carlo sampling error generally requires *four times* as many independent simulations.

### Python example 1 — Probability estimation and convergence

Estimate $P(Z>1.645)\approx5\%$ for $Z\sim N(0,1)$, and examine how the estimate changes with sample size.

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
n = 100_000
z = rng.standard_normal(n)

hits = (z > 1.645).astype(float)
count = np.arange(1, n + 1)
estimates = np.cumsum(hits) / count

print(f"Monte Carlo probability: {estimates[-1]:.4%}")

plt.plot(count, estimates, lw=1, label="Monte Carlo estimate")
plt.axhline(0.05, color="black", ls="--", label="Approx. benchmark: 5%")
plt.xscale("log")
plt.xlabel("Number of scenarios")
plt.ylabel("Estimated probability")
plt.legend()
plt.tight_layout()
plt.show()
```

The estimated probability is the average of Bernoulli indicators. Because its standard deviation is roughly $\sqrt{p(1-p)/N}$, rare-event probabilities may require very large samples.

**Exercise 1.** With $N=10{,}000$ and $p=0.05$, estimate the standard error of the simulated probability. Approximately how many scenarios are required to halve it?

**Solution.** $\sqrt{0.05(0.95)/10{,}000}\approx0.00218$, or **0.218 percentage points**. Halving it requires approximately **40,000** scenarios.

## 2. Simulating financial market scenarios

A Monte Carlo method is only as meaningful as the stochastic model used to generate its scenarios. In financial applications, the model specifies both the marginal movements of risk factors and their dependence.

### 2.1 Geometric Brownian motion

For the model

$$
\frac{dS_t}{S_t}=\mu\,dt+\sigma\,dW_t,
$$

the exact transition over an interval $\Delta t$ is

$$
\boxed{S_{t+\Delta t}=S_t\exp\!\left[(\mu-\tfrac12\sigma^2)\Delta t+\sigma\sqrt{\Delta t}\,Z\right]},
\qquad Z\sim N(0,1).
$$

Repeated independent draws generate simulated price paths. The time step determines how frequently the path is observed; for geometric Brownian motion the transition itself is exact, although discretely observing a continuously monitored payoff can still introduce bias.

### Python example 2 — Simulated price paths

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
s0, mu, sigma, maturity = 100.0, 0.06, 0.20, 1.0
n_steps, n_paths = 252, 100
dt = maturity / n_steps

z = rng.standard_normal((n_steps, n_paths))
log_increments = (mu - 0.5 * sigma**2) * dt + sigma * np.sqrt(dt) * z
log_paths = np.vstack([np.zeros(n_paths), np.cumsum(log_increments, axis=0)])
prices = s0 * np.exp(log_paths)

plt.plot(np.linspace(0, maturity, n_steps + 1), prices, alpha=0.4)
plt.xlabel("Time (years)")
plt.ylabel("Asset price")
plt.title("100 simulated GBM paths")
plt.tight_layout()
plt.show()
```

### 2.2 Correlated risk factors

Let $\boldsymbol Z\sim N(\boldsymbol 0,I)$ and let $BB^\top=\Sigma$, where $\Sigma$ is a covariance matrix. Then

$$
\boxed{\boldsymbol X=\boldsymbol\mu+B\boldsymbol Z}
$$

has mean $\boldsymbol\mu$ and covariance $\Sigma$. A Cholesky factor is convenient when $\Sigma$ is positive definite. The construction matches linear correlation under a multivariate normal model; it does not automatically reproduce heavy tails or extreme dependence.

## 3. Monte Carlo derivative pricing

For a European payoff $H(S_T)$, a constant continuously compounded risk-free rate $r$, and standard risk-neutral pricing assumptions,

$$
\boxed{V_0=e^{-rT}\mathbb E^{\mathbb Q}[H(S_T)]}.
$$

Simulate terminal asset prices under the **risk-neutral measure $\mathbb Q$** and average their discounted payoffs. Under Black–Scholes assumptions, the drift used in a non-dividend-paying stock simulation is $r$, **not** its estimated historical return $\mu$.

### Python example 3 — European call versus Black–Scholes

```python
import numpy as np
from scipy.stats import norm

rng = np.random.default_rng(42)
s0, strike, r, sigma, maturity = 100.0, 100.0, 0.03, 0.20, 1.0
n = 100_000

z = rng.standard_normal(n)
st = s0 * np.exp((r - 0.5 * sigma**2) * maturity
                 + sigma * np.sqrt(maturity) * z)
discounted_payoff = np.exp(-r * maturity) * np.maximum(st - strike, 0.0)

mc_price = discounted_payoff.mean()
mc_se = discounted_payoff.std(ddof=1) / np.sqrt(n)

d1 = (np.log(s0 / strike) + (r + 0.5 * sigma**2) * maturity) / (sigma * np.sqrt(maturity))
d2 = d1 - sigma * np.sqrt(maturity)
bs_price = s0 * norm.cdf(d1) - strike * np.exp(-r * maturity) * norm.cdf(d2)

print(f"Monte Carlo price : {mc_price:.4f}")
print(f"Black–Scholes    : {bs_price:.4f}")
print(f"Monte Carlo SE   : {mc_se:.4f}")
print(f"Approx. 95% CI   : [{mc_price - 1.96*mc_se:.4f}, {mc_price + 1.96*mc_se:.4f}]")
```

For these parameters, the analytical call price is approximately **9.41**. A correct simulation should be statistically consistent with this benchmark, but its output need not equal it exactly.

For *path-dependent* options, each scenario must retain intermediate prices. Examples include an Asian call with payoff $\max(\overline S-K,0)$ and barrier options whose payouts depend on whether a threshold is reached. More complicated exercise features, such as American-style early exercise, require additional methods beyond simple payoff averaging.

**Exercise 2.** Why would replacing $r$ by $\mu=8\%$ in the pricing simulation generally be incorrect?  
**Solution.** The discounted-payoff valuation formula uses a **risk-neutral** distribution under the assumptions stated; $\mu$ describes a real-world model and is not the appropriate drift for this valuation.

## 4. Monte Carlo portfolio risk measurement

Risk management asks a different question: *What portfolio gains and losses are plausible over a chosen future horizon?* It therefore uses a model intended to describe **real-world probabilities $\mathbb P$**.

A basic scenario workflow is:

1. Select the horizon, positions and risk factors.
2. Calibrate a real-world distribution for joint factor changes.
3. Generate scenarios and revalue the portfolio.
4. Calculate volatility, VaR, Expected Shortfall and relevant stress outcomes.

For initial portfolio value $V_0$ and simulated values $V^{(k)}$, define relative losses

$$
L^{(k)}=-\frac{V^{(k)}-V_0}{V_0}.
$$

The estimated $\alpha$-VaR is the empirical $\alpha$ quantile of these losses. For equally weighted continuous scenarios, Expected Shortfall can be estimated by averaging losses in the upper $(1-\alpha)$ tail; finite samples with ties require careful treatment of the quantile boundary.

### Python example 4 — Correlated portfolio returns, VaR and ES

The example uses normally distributed *one-year simple returns*, with zero means, two risky assets, and portfolio weights of 60% and 40%. This is a stylized benchmark, not a fully realistic return model.

```python
import numpy as np
from scipy.stats import norm

rng = np.random.default_rng(42)
n = 100_000
weights = np.array([0.60, 0.40])
vol = np.array([0.20, 0.10])
corr = 0.30
alpha = 0.95

cov = np.array([
    [vol[0]**2, corr * vol[0] * vol[1]],
    [corr * vol[0] * vol[1], vol[1]**2]
])

b = np.linalg.cholesky(cov)
asset_returns = rng.standard_normal((n, 2)) @ b.T
portfolio_losses = -(asset_returns @ weights)

mc_var = np.quantile(portfolio_losses, alpha)
mc_es = portfolio_losses[portfolio_losses >= mc_var].mean()

portfolio_vol = np.sqrt(weights @ cov @ weights)
z_alpha = norm.ppf(alpha)
normal_var = portfolio_vol * z_alpha
normal_es = portfolio_vol * norm.pdf(z_alpha) / (1 - alpha)

print(f"Portfolio volatility : {portfolio_vol:.2%}")
print(f"95% VaR — MC / model: {mc_var:.2%} / {normal_var:.2%}")
print(f"95% ES  — MC / model: {mc_es:.2%} / {normal_es:.2%}")
```

The analytical volatility is approximately **13.74%**, the normal-model **95% VaR is 22.60%**, and **95% ES is 28.35%**. The simulation should approach these values as the sample size increases.

Monte Carlo becomes especially valuable when portfolios contain nonlinear instruments or when risk-factor scenarios are not multivariate normal. However, simulating a normal model does **not** by itself overcome the limitations of normality discussed in Guide 1.

## 5. Accuracy, variance reduction and model risk

Three errors must be kept separate:

- **Monte Carlo sampling error:** Finite-sample fluctuations, typically decreasing as $1/\sqrt N$ for sample means with finite variance.
- **Discretization or valuation error:** For example, approximating path-dependent events only on a finite observation grid.
- **Model error:** Incorrect volatility, dependence, tails, dynamics or valuation assumptions. More simulations do not correct it.

Useful efficiency techniques include *antithetic variates*, *control variates* and *quasi-Monte Carlo* methods. For sufficiently rare tail events, *importance sampling* can concentrate simulation effort on relevant scenarios while adjusting statistical weights.

### Python example 5 — Antithetic variates for an option

For each normal shock $Z$, also simulate $-Z$. With the same total number of payoff evaluations, this can reduce estimator variance when the paired payoffs are negatively correlated.

```python
import numpy as np

rng = np.random.default_rng(42)
s0, strike, r, sigma, maturity = 100.0, 100.0, 0.03, 0.20, 1.0
n_pairs = 50_000
z = rng.standard_normal(n_pairs)

def discounted_call(shocks):
    st = s0 * np.exp((r - 0.5 * sigma**2) * maturity
                     + sigma * np.sqrt(maturity) * shocks)
    return np.exp(-r * maturity) * np.maximum(st - strike, 0.0)

# 100,000 payoff evaluations in both approaches
plain_payoffs = discounted_call(rng.standard_normal(2 * n_pairs))
paired_means = 0.5 * (discounted_call(z) + discounted_call(-z))

plain_se = plain_payoffs.std(ddof=1) / np.sqrt(2 * n_pairs)
antithetic_se = paired_means.std(ddof=1) / np.sqrt(n_pairs)

print(f"Plain MC      : {plain_payoffs.mean():.4f}, SE={plain_se:.4f}")
print(f"Antithetic MC : {paired_means.mean():.4f}, SE={antithetic_se:.4f}")
```

A conventional confidence interval or standard-error estimate remains useful even with variance reduction. For antithetic sampling, estimate uncertainty from the **independent pair averages**, not from all individual correlated payoffs as though they were independent.

Estimating high-confidence ES is particularly demanding: at 99.9% confidence, 100,000 equally weighted scenarios contain only around **100 observations beyond the VaR threshold**. This may be inadequate for stable estimation, especially under fat-tailed models.

## 6. Applications and conclusions

| Application | Probability model | Main output |
|---|---|---|
| European or path-dependent derivative pricing | Risk-neutral $\mathbb Q$ | Discounted expected payoff |
| Portfolio market risk | Real-world $\mathbb P$ | Loss distribution, VaR, ES |
| Credit portfolio risk | Default and recovery scenarios under $\mathbb P$ | Loss distribution and concentration |
| Hedge evaluation | Joint factor scenarios with position revaluation | Residual risk and hedge effectiveness |
| Asset–liability analysis | Joint asset and liability-related scenarios | Surplus and shortfall distribution |

**Main takeaways:** Monte Carlo simulation is a flexible **numerical technique**, not a financial model in itself. Its quality depends on the scenario model, valuation method, sample size and interpretation of the results. Always distinguish pricing under $\mathbb Q$ from forecasting portfolio losses under $\mathbb P$, and always report uncertainty or limitations where they materially affect decisions.

### Compact formula sheet

| Concept | Formula |
|---|---|
| Monte Carlo expectation | $\hat\mu_N=N^{-1}\sum_k g(X^{(k)})$ |
| Standard error | $\widehat{\mathrm{SE}}=s_g/\sqrt N$ |
| GBM simulation step | $S_{t+\Delta t}=S_t\exp[(\mu-\sigma^2/2)\Delta t+\sigma\sqrt{\Delta t}Z]$ |
| Correlated normal factors | $X=\mu+BZ$, $BB^\top=\Sigma$ |
| Risk-neutral derivative pricing | $V_0=e^{-rT}\mathbb E^{\mathbb Q}[H]$ |
| Simulated portfolio relative loss | $L^{(k)}=-(V^{(k)}-V_0)/V_0$ |
| Normal-model VaR (zero mean) | $\mathrm{VaR}_\alpha=\sigma_P\Phi^{-1}(\alpha)$ |
| Normal-model ES (zero mean) | $\mathrm{ES}_\alpha=\sigma_P\phi(\Phi^{-1}(\alpha))/(1-\alpha)$ |

**Suggested reading:** Hull, *Options, Futures, and Other Derivatives* (simulation in derivatives valuation); Glasserman, *Monte Carlo Methods in Financial Engineering* (advanced reference); Guide 1 (risk measures and factor dependence); Guide 2 (hedging and portfolio objectives).
