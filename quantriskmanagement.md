---
title: "Basic Concepts in Quantitative Risk Management"
subtitle: "Block 1 · Course guide"
course: "Quantitative Risk Management and Derivative Pricing"
author: "Dr. Simon Haller"
date: "Draft, November 2026"
lang: en
---

## How to use this guide

This guide accompanies Block 1 of the course. It covers seven units, from "what is risk?" to the question of **who in a portfolio carries how much risk**. No probability theory beyond means, standard deviations and the normal distribution is required.

Every unit follows the same pattern: learning goals, the key idea, the concepts, a worked example, an exercise with solution, common pitfalls and reading. Exercises are of the type you can solve in the exam with a non-programmable calculator.

### The common thread: risk factor, return, risk

Three things are easily confused and are kept apart throughout the course:

![](guides/figures/common_thread.svg)

- A **risk factor** is an observable market variable that drives values: a yield curve, the EUR/USD rate, an equity index, a credit spread. A risk factor has no position, only a *change* $X_{t+1}$.
- A **return** or **loss** is what happens to the value of *our* position: sensitivity × factor change, plus an unexplained residual.
- **Risk** is a *statistic of the distribution* of these returns or losses: volatility, Value-at-Risk (VaR), Expected Shortfall (ES). It is not the return itself. "High expected return" and "high risk" are two different statements.

Block 2 (hedging) acts in the middle of this chain: a hedge changes the sensitivity, never the factor, and whether it worked is measured with the risk measures from this block.

## 1 Risk and risk types

::: goals
- Distinguish randomness from risk.
- Name and recognise market, credit, operational, liquidity and model risk in a concrete portfolio.
- Explain why the industry moved from volatility to VaR and from VaR to Expected Shortfall.
:::

::: keyidea
Randomness alone is not risk. **Risk** needs three ingredients: an **exposure** (we hold something), **uncertainty** about the future, and the possibility of a **loss** that matters to us. A coin toss is random; it becomes risky the moment we bet money on it.
:::

### Randomness vs. risk

The value of our portfolio tomorrow, $V_{t+1}$, is unknown today. We measure the outcome as a **loss**

$$
L_{t+1} = -\left(V_{t+1} - V_t\right),
$$

so that losses are **positive numbers** and gains are negative. This sign convention is used throughout the course. (The profit is $V_{t+1} - V_t$; the loss is its negative.)

### Risk types

| Risk type | What it is | Example |
|---|---|---|
| **Market risk** | Loss from changes in market prices: equity, interest rates, FX, credit spreads, volatility | An equity index falls 10% → a EUR 25m equity portfolio loses EUR 2.5m |
| **Credit risk** | Loss because a counterparty or issuer defaults or is downgraded | The issuer of a corporate bond defaults; the bank on the other side of an FX forward fails |
| **Operational risk** | Loss from failed processes, people, systems or external events | A futures order is booked twice; a pricing feed delivers stale prices |
| **Liquidity risk** | Assets cannot be sold quickly without a large price discount, or cash is missing to meet margin calls | EM bonds in a crisis; variation margin on futures hedges must be paid in cash |
| **Model risk** | Loss from using a wrong or wrongly calibrated model | Correlations estimated in calm years understate crisis correlation |

Market risk is split further by **risk factor**: equity, interest rate, FX, credit spread. This split is the backbone of the next unit and of the hedging block.

### A short history: why risk measures look the way they do

| Year | Event | Consequence for risk measurement |
|---|---|---|
| 1952 | Markowitz, portfolio selection | Risk = variance; diversification becomes measurable |
| 1987 | Black Monday (S&P 500 −20% in one day) | Large moves are far more frequent than the normal distribution suggests |
| 1994 | J.P. Morgan publishes RiskMetrics | Value-at-Risk becomes the industry standard |
| 1996 | Basel market risk amendment | Banks hold capital based on 10-day 99% VaR |
| 1998 | LTCM collapse | Leverage, liquidity and correlation breakdown; models calibrated to calm periods fail |
| 2007–09 | Global financial crisis | VaR says nothing about losses *beyond* the quantile; tail risk was underestimated |
| 2016–19 | Basel FRTB (Fundamental Review of the Trading Book) | Switch from **VaR 99%** to **Expected Shortfall 97.5%**, with liquidity horizons |

The direction is clear: from a measure of *typical* fluctuation (variance) to a quantile (VaR) to a measure of the *tail* (ES).

::: exercise
Classify each event by risk type: (a) USD falls 5% against EUR; (b) a corporate bond issuer misses a coupon; (c) a trader enters 1,000 instead of 100 futures contracts; (d) the fund cannot pay a margin call because all cash is invested; (e) the hedge ratio was computed with a beta from the wrong index.

::: solution
- **(a)** Market risk (FX factor).
- **(b)** Credit risk (default).
- **(c)** Operational risk.
- **(d)** Liquidity risk (funding liquidity).
- **(e)** Model risk (or operational, depending on the cause; the key point is that the *model input* is wrong).
:::
:::

::: pitfalls
- Writing the loss as $V_{t+1} - V_t$. That is the profit. The loss is $-(V_{t+1} - V_t)$.
- Treating "risk" and "randomness" as synonyms. Without an exposure there is no risk.
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 1 and 2.1 · Hull (2018), Ch. 1.
:::

## 2 Risk factors, returns, risk

::: goals
- Map each position of a portfolio to its risk factors.
- Write the loss of a portfolio as a function of risk factor changes, and linearise it.
- Read a factor exposure ("EUR m per 1% move") and use it in a scenario.
:::

::: keyidea
The value of a portfolio is a function of time and of a handful of observable **risk factors**. The loss is then driven by the **changes** of these factors. Most of quantitative risk management, and all of hedging, works on this mapping.
:::

### The mapping

Write the portfolio value as $V_t = f(t, Z_t)$, where $Z_t$ is the vector of risk factors (log equity prices, yields, log FX rates, spreads). The risk factor change over one period is

$$
X_{t+1} = Z_{t+1} - Z_t .
$$

The loss is $L_{t+1} = -\big(f(t+1, Z_t + X_{t+1}) - f(t, Z_t)\big)$. For small changes we use the **linearised loss**, a first-order Taylor expansion (ignoring the time effect):

$$
L^{\Delta}_{t+1} = -\sum_{i} \frac{\partial f}{\partial z_i}(t, Z_t)\, X_{t+1,i} .
$$

The partial derivatives are the **sensitivities** of the position to each factor. Three building blocks cover most portfolios:

| Position type | Risk factor | Linearised P&L |
|---|---|---|
| Equity, value $V$ | log index change $X$ (≈ return) | $V \cdot X$ |
| Bond, value $V$, modified duration $D$ | yield change $\Delta y$ | $-D \cdot V \cdot \Delta y$ |
| Anything in foreign currency, EUR value $V$ | change of the foreign currency in EUR, $X^{FX}$ | $+V \cdot X^{FX}$ (in addition to the local P&L) |

For a **stock portfolio** with EUR weights $w_i$ this gives the formula from the slides:

$$
L^{\Delta}_{t+1} = -V_t \sum_i w_i\, X_{t+1,i}.
$$

**Example: a US Treasury from the EUR perspective.** Over one month the return in EUR is approximately coupon income $-\,D \cdot \Delta y_{USD}$ + change of USD in EUR. The bond carries *two* risk factors: the USD yield curve and the exchange rate.

### Return is not risk

The formula above gives the **return or loss in one scenario**. Risk is a statement about the **distribution** of these losses over all possible scenarios. Units 3 to 5 turn the mapping into a distribution and then into a number.

::: {.example title="A US Treasury from the EUR perspective"}
A EUR investor holds US Treasuries worth EUR 10m with modified duration 6. Over one month, USD yields rise by 50bp and the USD falls 2% against the EUR. Linearised P&L:

$$
\text{P\&L} \approx -6 \cdot 10 \cdot 0.005 + 10 \cdot (-0.02) = -0.30 - 0.20 = -0.50 .
$$

The loss is $L = +0.50$ (EUR m): EUR 0.3m from the interest rate factor, EUR 0.2m from the FX factor.
:::

::: exercise
You own 3 shares of stock A at EUR 300 and 2 shares of stock B at EUR 100. The risk factors are the log-price changes $X^A_{t+1}$ and $X^B_{t+1}$.

1. Write the loss $L_{t+1}$ as a function of $X^A$ and $X^B$.
2. Write the linearised loss $L^{\Delta}_{t+1}$.
3. Compute both for $X^A = -7\%$, $X^B = +1\%$.

::: solution
$V_t = 3 \cdot 300 + 2 \cdot 100 = 1100$, weights $9/11$ and $2/11$.

1. $L_{t+1} = -1100\left[\tfrac{9}{11}\left(e^{X^A}-1\right) + \tfrac{2}{11}\left(e^{X^B}-1\right)\right] = -\left[900\left(e^{X^A}-1\right) + 200\left(e^{X^B}-1\right)\right]$
2. $L^{\Delta}_{t+1} = -(900\,X^A + 200\,X^B)$
3. $L^{\Delta} = -(900 \cdot (-0.07) + 200 \cdot 0.01) = 63 - 2 = 61$. Exact: $L = -[900(e^{-0.07}-1) + 200(e^{0.01}-1)] = 60.85 - 2.01 = 58.84$. The linear approximation overstates the loss slightly; the error grows with the size of the move.
:::
:::

::: pitfalls
- Confusing a risk factor with a position. The EUR/USD rate is a factor; "our USD exposure" is a sensitivity.
- Forgetting the FX factor for foreign assets. From a EUR perspective, a US Treasury is an interest rate *and* a currency position.
- Using the linearised loss for options or very large moves. It is a first-order approximation (options follow in the hedging block).
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 2.2.
:::

## 3 The portfolio value distribution

::: goals
- Describe the loss distribution as the central object of risk management.
- Apply the sign convention and choose a horizon.
- Scale volatility over time with the square-root-of-time rule, and know its limits.
:::

::: keyidea
Today's value $V_t$ is known; tomorrow's value $V_{t+1}$ is not. Every possible outcome of the risk factors gives one loss. Collecting all of them gives the **loss distribution**. Every risk measure in this block is a single number that summarises this distribution.
:::

### P&L distribution and loss distribution

The **P&L distribution** is the distribution of $V_{t+1} - V_t$; the **loss distribution** is its mirror image. In the loss picture, the dangerous outcomes sit on the **right**. Risk measures look at that right tail.

![Simulated one-month loss distribution of a portfolio with a volatility of EUR 2.47m (fat-tailed Student-t with 4 degrees of freedom). The orange bars are the worst 1% of months. VaR marks where the worst 1% begins; ES is the average loss inside it.](guides/figures/loss_distribution.svg)

### Horizon and the square-root-of-time rule

A risk number is meaningless without a **horizon**: one day for a trading desk, ten days for bank capital, one month or one year for an asset manager. If daily returns are independent and identically distributed with mean close to zero, variances add up over time:

$$
\sigma_{T\text{ days}} = \sigma_{1\text{ day}} \cdot \sqrt{T}.
$$

The rule breaks down when returns are **not independent**. Volatility comes in clusters (topics 2 and 3). It also breaks down when the mean is no longer negligible (long horizons) and when positions change during the horizon. One sentence on conditional vs. unconditional: a *conditional* loss distribution uses today's information (e.g. today's high volatility), an *unconditional* one averages over all market regimes.

::: exercise
A portfolio has a daily volatility of 1.2%. Compute the 10-day and the annual volatility (250 trading days). Which assumption are you making?

::: solution
$\sigma_{10} = 1.2\% \cdot \sqrt{10} = 3.79\%$; $\sigma_{250} = 1.2\% \cdot \sqrt{250} = 18.97\%$. Assumption: daily returns are independent and identically distributed (no autocorrelation, constant volatility).
:::
:::

::: pitfalls
- Mixing up the P&L and the loss distribution. The tail that matters is the left tail of the P&L, which is the right tail of the loss.
- Scaling with $\sqrt{T}$ in periods of volatility clustering. It understates risk after a calm period and overstates it after a volatile one.
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 2.2.
:::

## 4 Classical risk measures: volatility and quantiles

::: goals
- Compute portfolio volatility from volatilities and correlations (or a covariance matrix).
- Quantify the diversification effect.
- Define a quantile, and name the limits of volatility and correlation.
:::

::: keyidea
Volatility measures the *typical size* of fluctuations. For a portfolio, it is less than the sum of the individual volatilities unless all correlations are 1. That gap is **diversification**.
:::

### Portfolio volatility

With position sizes $w$ (in EUR or as weights) and covariance matrix $\Sigma$:

$$
\sigma_P = \sqrt{w^\top \Sigma\, w}, \qquad \Sigma_{ij} = \rho_{ij}\, \sigma_i\, \sigma_j .
$$

For two positions:

$$
\sigma_P^2 = w_1^2 \sigma_1^2 + w_2^2 \sigma_2^2 + 2\, w_1 w_2\, \rho\, \sigma_1 \sigma_2 .
$$

### Diversification

Only when $\rho = 1$ is $\sigma_P = w_1 \sigma_1 + w_2 \sigma_2$. For every $\rho < 1$ the portfolio is less risky than the sum of its parts.

![Volatility of a EUR 60m position (σ = 20%) plus a EUR 40m position (σ = 10%) as a function of their correlation. The dashed line is the sum of the stand-alone volatilities (EUR 16m).](guides/figures/diversification.svg)

### Quantiles

The **α-quantile** of a loss distribution is the value that is not exceeded with probability α. The 99% quantile of a monthly loss is the loss that is exceeded in only 1 month out of 100. Quantiles lead directly to Value-at-Risk (unit 5).

### Limits of volatility and correlation

- **Symmetric.** Volatility punishes large gains as much as large losses.
- **Blind to tails.** Two distributions with the same volatility can have very different crash risk.
- **Correlation measures only *linear* dependence.** If $X$ is standard normal and $Y = X^2$, then $\rho(X, Y) = 0$, although $Y$ is completely determined by $X$.
- **Correlations are not stable.** In crises, correlations between risky assets tend to rise exactly when diversification is needed.

::: {.example title="Two positions"}
EUR 60m with $\sigma_1 = 20\%$, EUR 40m with $\sigma_2 = 10\%$, $\rho = 0.3$.

$$
\sigma_P^2 = 12^2 + 4^2 + 2 \cdot 0.3 \cdot 12 \cdot 4 = 144 + 16 + 28.8 = 188.8, \qquad \sigma_P = 13.74 .
$$

Stand-alone: $12 + 4 = 16$. Diversification benefit: EUR 2.26m.
:::

::: exercise
Recompute $\sigma_P$ for the two positions in the example with (a) $\rho = 1$ and (b) $\rho = -0.5$.

::: solution
- **(a)** $\sigma_P^2 = 144 + 16 + 96 = 256$, so $\sigma_P = 16$: no diversification.
- **(b)** $\sigma_P^2 = 144 + 16 - 48 = 112$, so $\sigma_P = 10.58$.
:::
:::

::: pitfalls
- Adding volatilities instead of variances.
- Forgetting the factor 2 in the cross term.
- Concluding "independent" from "correlation zero".
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 2.3 and 8.3 (only the parts on correlation).
:::

## 5 Value-at-Risk and Expected Shortfall

::: goals
- Define VaR and ES in words and as formulas.
- Compute VaR and ES under normality and by historical simulation.
- Explain why VaR is not the maximum loss and why regulators moved to ES.
:::

::: keyidea
**VaR** answers "how bad is a bad month?". It is the loss that is exceeded only with probability $1-\alpha$. **ES** answers "if it is one of those months, how bad on average?". It is the average loss in the worst $(1-\alpha)$ fraction of outcomes.
:::

### Definitions

$$
\mathrm{VaR}_\alpha(L) = \inf\{\, l : P(L \le l) \ge \alpha \,\}
$$

VaR is the α-quantile of the loss distribution, the smallest loss level that is not exceeded with probability at least α. It is **not** a maximum loss: in $(1-\alpha) \cdot 100\%$ of cases the loss is larger, and VaR says nothing about by how much.

$$
\mathrm{ES}_\alpha(L) = \frac{1}{1-\alpha} \int_\alpha^1 \mathrm{VaR}_u(L)\, du
$$

In words: **ES is the average of the worst $(1-\alpha) \cdot 100\%$ of losses.** For continuous distributions this equals $E[L \mid L \ge \mathrm{VaR}_\alpha]$. For data (historical simulation) we use the "average of the worst $(1-\alpha) \cdot n$ losses" version below. This is the convention used in this course and in the exam.

### Under normality

If $L \sim N(\mu, \sigma^2)$, with $\Phi$ the standard normal distribution function and $\varphi$ its density:

$$
\mathrm{VaR}_\alpha = \mu + \sigma\, \Phi^{-1}(\alpha), \qquad
\mathrm{ES}_\alpha = \mu + \sigma\, \frac{\varphi\!\left(\Phi^{-1}(\alpha)\right)}{1-\alpha}.
$$

| α | $\Phi^{-1}(\alpha)$ (VaR multiplier) | ES multiplier |
|---|--:|--:|
| 95% | 1.645 | 2.063 |
| 97.5% | 1.960 | 2.338 |
| 99% | 2.326 | 2.665 |

Under normality, **ES 97.5% ≈ VaR 99%** (2.338 vs. 2.326). This is why the FRTB switch to ES 97.5% was designed to keep capital roughly unchanged *for normal tails*, while charging more for fat tails.

### Estimation methods

| Method | How | Strength | Weakness |
|---|---|---|---|
| **Parametric** (variance–covariance) | Estimate $\mu$, $\Sigma$; assume normality; use the formulas above | Fast, analytic, gives risk contributions directly | Normality understates fat tails; linear positions only |
| **Historical simulation** | Revalue today's portfolio with the factor changes of the last $n$ periods; sort the losses | No distributional assumption; fat tails and dependence included | Only as good as the history window; few tail observations |
| **Monte Carlo** | Simulate factor changes from a model, revalue | Flexible (options, any distribution) | Model risk, computation time (topic 7) |

**Historical simulation recipe.** Sort the $n$ losses from smallest to largest, $L_{(1)} \le \dots \le L_{(n)}$.

- $\mathrm{VaR}_\alpha = L_{(k)}$ with $k = \lceil \alpha n \rceil$.
- $\mathrm{ES}_\alpha$ = average of the worst $(1-\alpha) n$ losses. If $(1-\alpha) n$ is not an integer, the observation at the VaR enters with the remaining fractional weight.

**Fat tails.** For the simulated distribution of unit 3 (volatility EUR 2.47m), the normal formulas give VaR 99% = 5.74. The simulation itself gives VaR 99% = **6.55** and ES 99% = **9.15**. The normal model understates the tail, and ES reacts to the tail shape much more than VaR does.

::: {.example title="Historical simulation with ten observations"}
Ten monthly losses (EUR m): −2.1, 0.4, 1.8, −0.9, 3.6, −1.2, 0.7, 5.1, −0.3, 2.4. Compute VaR and ES at α = 80%.

Sorted: −2.1, −1.2, −0.9, −0.3, 0.4, 0.7, 1.8, **2.4**, **3.6**, **5.1**.

$k = \lceil 0.8 \cdot 10 \rceil = 8$, so $\mathrm{VaR}_{0.8} = 2.4$. The worst $(1-0.8) \cdot 10 = 2$ losses are 3.6 and 5.1, so $\mathrm{ES}_{0.8} = (3.6 + 5.1)/2 = 4.35$.
:::

::: {.exercise title="Practice problem from the slides"}
The stock portfolio from unit 2 ($L^{\Delta} = -(900 X^A + 200 X^B)$) has the following historical monthly log-returns (in %):

| Lag | 3 | 2 | 1 | 0 |
|---|--:|--:|--:|--:|
| Stock A | 4.0 | −2.0 | 0.0 | −7.0 |
| Stock B | −3.0 | −5.0 | 1.5 | 1.0 |

Estimate $\mathrm{VaR}_{0.7}$ and $\mathrm{ES}_{0.7}$ of $L^{\Delta}$ by historical simulation.

::: solution
Simulated losses: lag 3: $-(36 - 6) = -30$; lag 2: $-(-18 - 10) = 28$; lag 1: $-(0 + 3) = -3$; lag 0: $-(-63 + 2) = 61$.

Sorted: −30, −3, 28, 61. $k = \lceil 0.7 \cdot 4 \rceil = 3$, so $\mathrm{VaR}_{0.7} = 28$.

ES averages the worst $(1-0.7) \cdot 4 = 1.2$ observations: the full 61 and 0.2 of the 28:

$$
\mathrm{ES}_{0.7} = \frac{61 + 0.2 \cdot 28}{1.2} = \frac{66.6}{1.2} = 55.5 .
$$

The value 44.5 on the old slide averages all losses $\ge$ VaR, $(28 + 61)/2$. That averages over the worst 50% of outcomes instead of the worst 30% and understates ES. For data, always use the fractional weighting.
:::
:::

::: exercise
The monthly loss of a portfolio is normal with $\mu = 0$ and $\sigma$ = EUR 2m. Compute $\mathrm{VaR}_{0.99}$ and $\mathrm{ES}_{0.975}$.

::: solution
$\mathrm{VaR}_{0.99} = 2 \cdot 2.326 = 4.65$; $\mathrm{ES}_{0.975} = 2 \cdot 2.338 = 4.68$ (EUR m).
:::
:::

::: pitfalls
- Calling VaR the "maximum loss".
- Sign errors: compute VaR and ES on **losses**. Taking `quantile(-returns, alpha)` and then negating again gives the risk of the *profit* (the left tail of the loss), which is wrong.
- Stating a VaR without level and horizon. "VaR = 5.7m" means nothing; "one-month 99% VaR = EUR 5.7m" does.
- Averaging all losses $\ge$ VaR for discrete data (see the practice problem).
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 2.3 and 9.2.
:::

## 6 Coherent risk measures

::: goals
- State the four axioms of a coherent risk measure, with intuition.
- Show that volatility and VaR are not coherent, and that ES is.
:::

::: keyidea
What should a sensible risk measure do? Four simple requirements (Artzner et al., 1999) capture it. The most important is **subadditivity**: merging two portfolios must never increase risk, otherwise the measure punishes diversification.
:::

### The four axioms (for losses $L$)

| Axiom | Formula | Intuition |
|---|---|---|
| Monotonicity | $L_1 \le L_2 \Rightarrow \rho(L_1) \le \rho(L_2)$ | Always-worse losses have higher risk |
| Translation invariance | $\rho(L + c) = \rho(L) + c$ | Adding a sure loss $c$ adds exactly $c$; adding cash ($c<0$) reduces risk |
| Positive homogeneity | $\rho(\lambda L) = \lambda\, \rho(L)$, $\lambda \ge 0$ | Doubling the position doubles the risk |
| Subadditivity | $\rho(L_1 + L_2) \le \rho(L_1) + \rho(L_2)$ | Diversification does not increase risk |

### Which measures are coherent?

| | Monotone | Transl. inv. | Pos. homog. | Subadditive | Coherent |
|---|:-:|:-:|:-:|:-:|:-:|
| Volatility $\sigma(L)$ | ✗ | ✗ ($\sigma(L+c) = \sigma(L)$) | ✓ | ✓ | ✗ |
| VaR | ✓ | ✓ | ✓ | ✗ in general (✓ for normal) | ✗ |
| ES (definition above) | ✓ | ✓ | ✓ | ✓ | ✓ |

**Convex risk measures** relax positive homogeneity (useful for illiquid positions, where doubling a position more than doubles the risk). They are only an outlook here.

::: {.example title="VaR is not subadditive: two loans"}
Two independent loans, each EUR 1m, each defaulting with probability 4% (total loss). α = 95%.

- Each loan: $P(L_i = 0) = 0.96 \ge 0.95$, so $\mathrm{VaR}_{0.95}(L_i) = 0$.
- Both loans: $P(L_1 + L_2 = 0) = 0.96^2 = 0.9216 < 0.95$ and $P(L_1 + L_2 \le 1) = 1 - 0.04^2 = 0.9984$, so $\mathrm{VaR}_{0.95}(L_1 + L_2) = 1$.

$\mathrm{VaR}(L_1 + L_2) = 1 > 0 + 0$. VaR claims that lending to two independent borrowers is riskier than the sum of lending to each. ES gets it right: $\mathrm{ES}_{0.95}(L_i) = 0.04/0.05 = 0.8$, and for the pair the worst 5% consist of 0.16% with loss 2 and 4.84% with loss 1, so $\mathrm{ES}_{0.95}(L_1 + L_2) = (0.0032 + 0.0484)/0.05 = 1.03 \le 1.6$.
:::

::: exercise
Show with an example that volatility is not monotone.

::: solution
Let $L_1 = \pm 1$ with probability ½ each, and $L_2 = 5$ for sure. Then $L_1 \le L_2$ in every scenario, but $\sigma(L_1) = 1 > 0 = \sigma(L_2)$. Volatility calls the always-worse position riskless.
:::
:::

::: pitfalls
- "ES = mean of all losses $\ge$ VaR" is coherent only for continuous distributions; for discrete ones use the fractional (integral) definition.
- VaR is subadditive for normal (elliptical) distributions. The failure shows up with skewed, discrete losses such as credit losses.
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 8.1.
:::

## 7 Risk contributions and Euler decomposition

::: goals
- Split portfolio volatility, VaR and ES into contributions per position or per risk factor that add up to the total.
- Distinguish marginal from component contributions.
- Identify the dominant risk drivers of a portfolio, as the starting point for hedging.
:::

::: keyidea
Weights tell us where the money is. **Risk contributions** tell us where the risk is. For every positively homogeneous risk measure (volatility, VaR, ES), Euler's theorem gives a decomposition into contributions that add up exactly to the total.
:::

### Euler's theorem

If $\rho(\lambda w) = \lambda\, \rho(w)$, then

$$
\rho(w) = \sum_i w_i\, \frac{\partial \rho}{\partial w_i}(w).
$$

- **Marginal contribution** $\partial \rho / \partial w_i$: how much the risk changes per additional euro in position $i$.
- **Component contribution** $RC_i = w_i\, \partial \rho / \partial w_i$: the share of total risk assigned to position $i$. The components add up to $\rho$.

### Volatility contributions

$$
RC_i = \frac{w_i\, (\Sigma w)_i}{\sigma_P}, \qquad \sum_i RC_i = \sigma_P .
$$

$(\Sigma w)_i$ is the covariance of position $i$ with the whole portfolio. A position that is negatively correlated with the rest can have a **negative** contribution: it is a hedge.

**VaR and ES under normality** ($\mu = 0$): multiply by the same factor, $RC_i^{\mathrm{VaR}} = \Phi^{-1}(\alpha) \cdot RC_i$. The percentage split is identical to the volatility split.

**ES under historical simulation:** the contribution of position $i$ is its average loss in exactly those scenarios (with the same weights) that make up the ES. In words: $E[L_i \mid L \text{ in the tail}]$.

### Diversification in contributions

$RC_i \le \sigma_i$ (stand-alone), with equality only if position $i$ is perfectly correlated with the portfolio. The difference $\sigma_i - RC_i$ is the diversification credit of position $i$.

::: {.example title="Two positions"}
EUR 60m ($\sigma_1 = 20\%$), EUR 40m ($\sigma_2 = 10\%$), $\rho = 0.3$, $\sigma_P = 13.74$ from unit 4.

$$
\Sigma w = \begin{pmatrix} 0.04 \cdot 60 + 0.006 \cdot 40 \\ 0.006 \cdot 60 + 0.01 \cdot 40 \end{pmatrix} = \begin{pmatrix} 2.64 \\ 0.76 \end{pmatrix}
\quad (\text{covariance } 0.3 \cdot 0.2 \cdot 0.1 = 0.006)
$$

$$
RC_1 = \frac{60 \cdot 2.64}{13.74} = 11.53 \;(83.9\%), \qquad RC_2 = \frac{40 \cdot 0.76}{13.74} = 2.21 \;(16.1\%).
$$

Check: $11.53 + 2.21 = 13.74$. With 60% of the capital, position 1 carries 84% of the risk. Marginal: one more EUR 1m in position 1 raises $\sigma_P$ by about $2.64/13.74 = 0.19$.
:::

### From positions to risk factors

The same decomposition works **per risk factor**. Replace the position sizes $w$ by the factor exposures from unit 2 and $\Sigma$ by the covariance matrix of the factor changes. The result tells us which *factor* (equity market, rates, FX, credit spread) carries the risk. This is the starting point of Block 2: hedging acts on factors, and it should start with the factors that carry the most risk.

::: exercise
Same two positions as in the example, but $\rho = -0.2$. Compute $\sigma_P$ and both volatility contributions.

::: solution
Covariance $= -0.2 \cdot 0.2 \cdot 0.1 = -0.004$. $\Sigma w = (0.04 \cdot 60 - 0.004 \cdot 40,\; -0.004 \cdot 60 + 0.01 \cdot 40) = (2.24,\; 0.16)$.

$\sigma_P^2 = 60 \cdot 2.24 + 40 \cdot 0.16 = 134.4 + 6.4 = 140.8$, so $\sigma_P = 11.87$.

$RC_1 = 134.4 / 11.87 = 11.33$ (95.5%), $RC_2 = 6.4 / 11.87 = 0.54$ (4.5%). The negatively correlated position has a stand-alone volatility of 4 but contributes only 0.54.
:::
:::

::: {.exercise title="ES contributions by historical simulation"}
For the practice problem of unit 5 ($\mathrm{ES}_{0.7} = 55.5$), split the ES into the contributions of stock A ($L^A = -900 X^A$) and stock B ($L^B = -200 X^B$).

::: solution
The ES uses lag 0 with weight $1/1.2$ and lag 2 with weight $0.2/1.2$. Lag 0: $L^A = 63$, $L^B = -2$. Lag 2: $L^A = 18$, $L^B = 10$.

$RC_A = (63 + 0.2 \cdot 18)/1.2 = 55.5$, $RC_B = (-2 + 0.2 \cdot 10)/1.2 = 0$. Sum: 55.5. In the tail scenarios, stock B gains about as often as it loses. All tail risk comes from stock A.
:::
:::

::: pitfalls
- Reading weights as risk shares. In a 55/45 equity/bond portfolio, equities carry almost all the risk.
- Forgetting that contributions can be negative (hedging positions).
- Mixing marginal and component contributions: only the components add up to the total.
:::

::: reading
McNeil, Frey, Embrechts (2015), Ch. 8.5.
:::

## Summary and formula sheet

| Concept | Formula / rule |
|---|---|
| Loss | $L_{t+1} = -(V_{t+1} - V_t)$, losses positive |
| Linearised loss, stocks | $L^{\Delta} = -V_t \sum_i w_i X_i$ |
| Bond P&L | $\Delta V \approx -D \cdot V \cdot \Delta y$ |
| Time scaling | $\sigma_T = \sigma_1 \sqrt{T}$ (i.i.d. returns) |
| Portfolio volatility | $\sigma_P = \sqrt{w^\top \Sigma w}$ |
| VaR, ES (normal) | $\mu + \sigma \Phi^{-1}(\alpha)$; $\mu + \sigma\, \varphi(\Phi^{-1}(\alpha))/(1-\alpha)$ |
| VaR, ES (historical) | $L_{(\lceil \alpha n \rceil)}$; average of worst $(1-\alpha)n$ losses |
| Coherence | monotone, translation invariant, positively homogeneous, subadditive |
| Euler (volatility) | $RC_i = w_i (\Sigma w)_i / \sigma_P$, $\sum_i RC_i = \sigma_P$ |

**Typical exam tasks (A1):** assign risk types; set up the loss and linearised loss of a portfolio; portfolio volatility from a covariance matrix; VaR/ES under normality with given $\Phi^{-1}(\alpha)$; VaR/ES by historical simulation from a few observations; check axioms or give the subadditivity counterexample; volatility or VaR contributions for two or three positions.

### Literature

- McNeil, A., Frey, R., Embrechts, P. (2015): *Quantitative Risk Management*, revised ed., Princeton University Press.
- Hull, J. (2018): *Risk Management and Financial Institutions*, 5th ed., Wiley.
- Hull, J. (2022): *Options, Futures and Other Derivatives*, 11th ed., Pearson.
