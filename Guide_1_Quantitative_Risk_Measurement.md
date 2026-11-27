---
title: "Quantitative Risk Measurement"
subtitle: "Guide 1 — Revised opening and Chapters 1–3"
course: "Quantitative Risk Management and Derivative Pricing"
lang: en
format:
  html:
    toc: true
    number-sections: false
---

# Introduction

Financial institutions and investors face many forms of uncertainty. Equity prices fluctuate, interest rates and exchange rates change, borrowers may default, and financial positions may become difficult to sell. These developments matter because they affect the value of investments and the ability of institutions to meet their obligations.

**Quantitative risk management** uses observations, probability models and portfolio information to assess uncertain financial outcomes. Its task is not to eliminate uncertainty, but to understand where exposures arise, how uncertain outcomes combine and how much risk a portfolio carries.

This guide concentrates on **market and portfolio risk**, with an extension to credit risk. We first identify the main sources of financial risk and the historical development of their measurement. We then move from historical returns to statistical models of individual and joint asset returns. Later chapters apply those models to portfolio diversification, Value-at-Risk (VaR), Expected Shortfall (ES), credit risk, factor sensitivities and risk attribution.

---

# 1 Financial Risk and the Development of Risk Management

::: {.goals}
- Distinguish market, credit and liquidity risk and recognize other risks faced by financial institutions.
- Explain why risk categories can interact rather than form independent components.
- Identify the historical developments that motivated modern quantitative risk measures.
:::

::: {.keyidea}
**Risk categories describe the sources of possible financial harm; risk measures quantify selected features of uncertain outcomes.** Different sources require different models and management techniques.
:::

## 1.1 Sources of financial risk

A useful taxonomy classifies risk by the *mechanism* through which adverse financial outcomes can arise.

- **Market risk:** Changes in observable market prices and rates affect the value of financial positions.
  - *Interest-rate risk:* changes in the level, slope or curvature of yield curves.
  - *Foreign-exchange risk:* changes in exchange rates affecting positions denominated in foreign currencies.
  - *Equity risk:* movements in broad equity markets or individual securities.
  - *Credit-spread risk:* changes in the market valuation of credit-sensitive securities as spreads change, even without a default.
  - *Volatility and commodity risk:* movements in implied volatility or commodity prices.
- **Credit risk:** A borrower or counterparty defaults or its creditworthiness deteriorates. This includes default risk, rating-migration risk and counterparty credit risk.
- **Liquidity risk:** A position cannot be traded promptly at a reasonable price (*market liquidity risk*), or an institution cannot meet payments when due (*funding liquidity risk*).
- **Model risk:** Financial losses or incorrect decisions arising from inadequate model assumptions, estimation uncertainty, poor data or implementation errors. Model risk is particularly important in quantitative risk management because all risk estimates depend on statistical and mathematical modelling.

Financial institutions also face **operational risk** (failures of processes, people, systems or external events) and **business, strategic and reputational risks**. These can result in substantial financial losses but are not the primary subject of the quantitative portfolio models developed here. Operational risk includes legal risk under the Basel definition.

| Risk category | Illustrative event | Focus in this guide |
|---|---|---|
| **Market** | The EUR value of a USD bond declines as USD depreciates | Central: joint returns, VaR, ES, factor sensitivities |
| **Credit** | An issuer misses a promised payment | Default risk and properties of risk measures |
| **Liquidity** | A fund must sell assets at unfavorable prices to meet cash calls | Context and interactions; not modelled in detail |
| **Model** | A Gaussian model understates extreme losses or historical correlations fail during market stress | Model assumptions, estimation uncertainty, limitations and validation |
| **Operational** | A trade is entered twice because of a processing error | Recognition; not modelled in detail |

**Risk categories overlap.** A corporate spread widening is a market-price movement related to changing credit perceptions. A market decline can trigger margin calls, creating funding pressure; forced sales can then aggravate market losses. An inadequate model may underestimate these interactions. The taxonomy helps identify sources of risk, but their numerical measures cannot simply be added as though they were independent.

Two further ideas become important later. **Concentration risk** concerns the distribution of exposures across assets, issuers, sectors and common factors; we will discuss it alongside portfolio diversification. **Systemic risk** concerns disturbances spreading through interconnected markets and institutions; it appears particularly clearly in financial crises.

::: {.exercise}
**1A.** Classify the main risk involved in each event: (a) USD depreciates against EUR; (b) an issuer defaults; (c) a hedge uses an incorrectly estimated beta; (d) a fund cannot meet a variation-margin call; (e) a futures order is accidentally entered twice.

::: {.solution}
**1A.** (a) Market risk (FX); (b) credit risk; (c) model risk, or operational risk if caused by a processing error; (d) funding liquidity risk; (e) operational risk. Secondary effects can involve additional categories.
:::
:::

::: {.pitfalls}
- Equating all financial-institution risks with risks arising from financial asset returns.
- Treating market, credit and liquidity risk as independent categories.
- Interpreting historical crises as evidence that a single risk measure is sufficient.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), introductory chapters; Hull (2018), introductory financial-risk chapters; Markowitz (1952); Artzner et al. (1999).
:::


## 1.2 The development of quantitative risk management

The development of quantitative risk management has been shaped by both **mathematical advances and financial crises**. Its roots extend back to the late Middle Ages and Renaissance, when merchants developed insurance and derivative-like contracts to transfer commercial risks, while mathematicians began investigating uncertain outcomes and laying the foundations of probability theory.

Over the following centuries, probability theory, stochastic modelling and portfolio theory provided increasingly sophisticated tools for understanding financial uncertainty. At the same time, financial catastrophes repeatedly exposed weaknesses in prevailing practices, motivating improvements in risk measurement, supervision and regulation.

| Period | Type | Milestone or event | Significance for risk management |
|---|---|---|---|
| **14th–16th centuries** | Development | Marine insurance and early derivative contracts | Commercial risks could be transferred or shared through contractual arrangements. |
| **1494–1657** | Development | Pacioli, Cardano, Pascal, Fermat and Huygens | Foundations of probability theory and expected values; mathematical treatment of uncertain outcomes. |
| **1636–1637** | Crisis | Dutch Tulip Mania | Speculative price dynamics illustrate the dangers of extrapolating past price increases. |
| **1720** | Crisis | South Sea and Mississippi Bubbles | Speculation, leverage and unrealistic expectations can generate substantial financial losses. |
| **1900** | Development | Bachelier, *Théorie de la spéculation* | Brownian motion provides an early mathematical model of financial price fluctuations. |
| **1907** | Crisis | US banking panic | Funding and systemic liquidity risks; the crisis helped motivate the creation of the Federal Reserve in 1913. |
| **1929–1933** | Crisis | Wall Street Crash and Great Depression | Interactions between market collapses, banking failures and economic contraction. |
| **1952** | Development | Markowitz, *Portfolio Selection*; Roy, *Safety First* | Covariance-based diversification and downside-oriented risk measurement. |
| **1971–1973** | Monetary regime change | Collapse of the Bretton Woods system | The transition from fixed to floating exchange rates increased FX volatility and strengthened demand for currency risk measurement and hedging through forwards, futures and options. |
| **1973** | Development | Black–Scholes–Merton; listed options trading | Modern derivative pricing, dynamic hedging and risk sensitivities. |
| **1974** | Crisis / response | Herstatt Bank failure; establishment of the Basel Committee | FX settlement risk and the need for international supervisory cooperation. |
| **1987** | Crisis | Black Monday | Extreme market movements and feedback trading challenge simplified risk models and portfolio-insurance strategies. |
| **1988** | Regulation | Basel I | International bank capital requirements initially focused on credit risk. |
| **1993–1994** | Crisis | Metallgesellschaft hedging crisis | Hedging long-term oil exposures with short-term futures illustrates maturity mismatch, basis risk and funding-liquidity pressures. |
| **1994** | Development | J.P. Morgan's RiskMetrics | Covariance forecasting and portfolio Value-at-Risk enter widespread use; the methodology is **publicly documented and freely implementable**. |
| **1995** | Crisis | Barings Bank collapse | Unauthorized derivatives trading highlights operational risk and inadequate internal controls. |
| **1996** | Regulation | Basel Market Risk Amendment | Extends regulatory capital requirements to market risk and permits approved internal VaR models. |
| **1998** | Crisis | LTCM near-collapse (with Nobel laureates Myron Scholes and Robert C. Merton as principals) | Leverage, illiquidity and changing dependence undermine apparent diversification and expose the limitations of sophisticated quantitative risk models. |
| **1999** | Development | Artzner and coauthors introduce coherent risk measures | Axiomatic foundations of risk measurement; VaR need not be subadditive, whereas Expected Shortfall is coherent. |
| **2000–2002** | Crisis | Dot-com bubble collapse | Sector concentration, valuation uncertainty and prolonged drawdowns. |
| **2004–2007** | Regulation | Basel II | Internal credit-risk models, operational-risk capital and the three-pillar framework. |
| **2007–2009** | Crisis | Global financial crisis | Market, credit and liquidity risks reinforce one another; historically calibrated models can underestimate systemic stress. |
| **2010s** | Regulation | Basel III, Solvency II and FRTB | Stronger capital and liquidity standards, risk-based solvency requirements and tail-sensitive market-risk measures. |
| **2020** | Crisis | COVID-19 market turmoil | Abrupt volatility changes, liquidity stress and extreme market movements. |
| **2023** | Crisis | Silicon Valley Bank failure and banking turmoil | Interest-rate risk, concentrated funding and rapid withdrawals can interact to create severe liquidity and solvency pressures. |

### Recurring lessons

Four themes emerge from this history:

- **Uncertainty and model risk:** Probability theory and statistical models provide tools for understanding financial uncertainty, but their assumptions may fail during structural changes and extreme events.
- **Diversification and dependence:** Portfolio risk depends on how financial assets move together. Correlations and other dependence relationships can change substantially during crises.
- **Leverage and liquidity:** Market losses can trigger margin calls, forced sales and funding pressures, amplifying losses and transmitting disturbances across institutions.
- **Risk measurement and regulation:** Mathematical advances improve our ability to quantify financial risk, while crises repeatedly expose limitations and motivate further development of risk-management practices and regulation.

The historical development of risk management therefore illustrates a fundamental tension: **we rely on statistical regularities to learn from the past, yet financial history repeatedly demonstrates that these regularities need not remain stable.**


---

# 2 From Historical Returns to Statistical Models

::: {.goals}
- Distinguish observed returns, estimated historical means and expected future returns.
- Decompose returns into expected and unexpected components.
- Explain the quest for approximately invariant innovations.
- Understand how a joint asset-return model and portfolio weights determine a portfolio return distribution.
- Distinguish return-based and factor-based approaches to portfolio risk.
:::

::: {.keyidea}
**Historical returns are observations; expected returns and innovations are defined by a statistical model.** A portfolio return distribution combines that model with an investment allocation.
:::

## 2.1 Historical, expected and unexpected returns

Suppose we observe simple returns $R_{i,1},\ldots,R_{i,T}$ for asset $i$. Their historical mean is

$$
\bar R_i=\frac{1}{T}\sum_{t=1}^{T}R_{i,t}.
$$

This is a statistic calculated from past observations, **not automatically the expected future return**. Under a constant-mean model, however, it is a natural estimate of that expectation.

More generally, let $\mathcal F_{t-1}$ represent the information available before period $t$. We decompose an asset's return as

$$
\boxed{R_{i,t}=\underbrace{\mu_{i,t}}_{\text{expected return}}+\underbrace{\varepsilon_{i,t}}_{\text{unexpected return}},
\qquad \mu_{i,t}=\mathbb E[R_{i,t}\mid\mathcal F_{t-1}].}
$$

By construction, $\mathbb E[\varepsilon_{i,t}\mid\mathcal F_{t-1}]=0$. The expected component can be a constant, estimated by a historical mean, or a time-varying forecast. The **unexpected return** is the surprise relative to that model—not necessarily a negative financial outcome. If a return is 2% instead of an expected 5%, the unexpected return is $-3$ percentage points, although the investment has gained value.

## 2.2 The quest for invariance

A central problem in risk measurement is using past observations to describe future uncertainty. This requires assumptions about which features of the data remain stable enough to be informative.

The **quest for invariance** seeks innovations, or transformations of returns, with approximately stable probabilistic properties. A useful schematic model is

$$
\boxed{R_{i,t}=\mu_{i,t}+\sigma_{i,t}Z_{i,t},}
$$

where $\sigma_{i,t}$ describes conditional volatility and the standardized innovations $Z_{i,t}$ are ideally modelled with a common, stable distribution. Assuming independent and identically distributed $Z_{i,t}$ is a convenient modelling hypothesis, **not an empirical fact**.

This is why the preceding lectures examined autocorrelation, volatility clustering and models such as ARMA, EWMA and GARCH: predictable structure may need to be removed before the remaining innovations can be treated as approximately invariant. For portfolios we also need to understand **dependence among the innovations of different assets**.

### Is invariance a realistic assumption?
Financial markets evolve, and history rarely repeats itself. It is therefore reasonable to question whether any statistical properties of financial returns can truly be invariant. However, rejecting all invariance would also mean rejecting the possibility of learning about future risks from historical observations.

Without assumptions about persistent statistical regularities, historical estimates of expected returns, volatilities and correlations would provide no basis for choosing between portfolio allocations. One possible response would be a naïve allocation, such as an equally weighted portfolio, rather than an allocation based on estimated risk and return characteristics.

The quest for invariance is therefore not about finding an unchanging law of financial markets. It is about identifying useful approximations to stability, while recognizing their limitations and the possibility of structural change.


## 2.3 From individual assets to portfolios

Consider $n$ financial assets with next-period simple returns collected in the vector $\boldsymbol R_{t+1}$ and **known beginning-of-period weights** $\boldsymbol w_t$. For a portfolio held over the period without external cash flows,

$$
\boxed{R_{P,t+1}=\boldsymbol w_t^\top\boldsymbol R_{t+1}.}
$$

The expected portfolio return is the weighted average of the assets' conditional expected returns:

$$
\mu_{P,t+1\mid t}=\boldsymbol w_t^\top\boldsymbol\mu_{t+1\mid t}.
$$

The unexpected component is likewise a weighted combination of asset innovations:

$$
R_{P,t+1}-\mu_{P,t+1\mid t}=\boldsymbol w_t^\top\boldsymbol\varepsilon_{t+1}.
$$

Importantly, the distribution of this sum depends on **how asset returns move together**, not merely on each asset's individual distribution. Thus, the **joint return model** and the **portfolio allocation** are separate inputs to the portfolio return distribution. A detailed study of dependence, diversification and concentration follows in the portfolio chapter.

## 2.4 Two complementary modelling approaches

There are two complementary approaches to constructing portfolio return scenarios:

- **Return-based models** estimate the joint distribution of individual asset returns directly, including their expected returns, volatilities and dependence. Portfolio returns are then obtained by combining these distributions with the portfolio allocation.
- **Factor-based models** represent asset returns through a smaller number of common risk factors. These may be economically motivated, such as equity indices, FX rates, yield curves and credit spreads, or statistically extracted, for example using Principal Component Analysis (PCA). Factor models can improve estimation robustness through dimensionality reduction, identify common sources of portfolio risk and distinguish systematic risk (e.g., exposure to a broad market index) from idiosyncratic risk (asset-specific fluctuations). Systematic exposures can often be hedged using traded instruments, while idiosyncratic risks can often be reduced through diversification.

The two approaches are not mutually exclusive: factor models provide a structured representation of the joint return distribution and can also be used to model portfolio revaluations directly. Their explicit representation of risk exposures is particularly useful for risk attribution, sensitivity analysis and immunization, providing a natural bridge to the hedging strategies developed in Guide 2.

A conceptual map is:

$$
\begin{array}{ccc}
\text{Historical asset returns} & & \text{Historical risk factors}\\
\downarrow & & \downarrow\\
\text{Joint return model} & & \text{Factor dynamics and exposure model}\\
\searrow & & \swarrow\\[-2pt]
& \text{Portfolio return distribution} & \\
& \uparrow & \\
& \text{Portfolio allocation} & \\
& \downarrow & \\
& \text{Relative risk measures: volatility, VaR, ES} &
\end{array}
$$

The factor-based path may also use nonlinear revaluation rather than a linear weighted sum of modelled asset returns. In either approach, the statistical scenarios used for risk assessment concern **real-world probabilities**, not automatically the risk-neutral probabilities used for derivative pricing.

::: {.example title="Return-based versus factor-based risk"}
Consider a portfolio of 100 individual stocks, consisting of 50 US and 50 European equities.

A return-based model estimates the joint distribution of all 100 stock returns. Even a simple covariance-based approach requires estimating 100 volatilities and 4,950 pairwise correlations, making the model sensitive to estimation uncertainty.

A factor-based model instead represents stock returns through a smaller set of common risk factors, such as US and European equity-market indices, sector factors and exchange-rate movements (for an investor measuring returns in EUR). The remaining stock-specific fluctuations represent idiosyncratic risk.

This reduces the dimensionality of the estimation problem and helps distinguish systematic exposures, which may be managed through index or currency hedges, from idiosyncratic risks, which can often be reduced through diversification.
:::

::: {.exercise}
2A. Consider the portfolio of 50 US and 50 European stocks.

(a) How many distinct pairwise correlations must be estimated in a direct covariance model?

(b) Suggest three economically motivated risk factors for a factor-based model.

(c) Explain why holding 100 stocks does not necessarily imply that the portfolio is well diversified.

::: {.solution}
2A.

(a) The number of distinct correlations is

$$
\frac{100(100-1)}{2}=\boxed{4{,}950}.
$$

(b) Possible factors include a US equity-market index, a European equity-market index and EUR/USD exchange-rate movements. Sector factors could provide additional explanatory power.

(c) Although stock-specific fluctuations may partly offset one another, the stocks can still share substantial exposures to common market, sector or currency factors. These systematic risks cannot generally be eliminated merely by increasing the number of holdings.
:::
:::

# 3 Multivariate Models of Financial Asset Returns

::: {.goals}
- Connect the expected/unexpected decomposition to a stochastic price model.
- Interpret geometric Brownian motion as a benchmark rather than an empirical law.
- Extend Brownian return dynamics to multiple correlated assets.
- Understand how RiskMetrics updates a conditional covariance matrix.
:::

::: {.keyidea}
**A joint asset-return model describes not only the uncertainty of each asset, but also how their unexpected returns move together.** Constant-covariance and time-varying-covariance models provide progressively more flexible benchmarks.
:::

## 3.1 A benchmark: geometric Brownian motion

A simple model for an asset price $S_t$ is **geometric Brownian motion (GBM)**:

$$
\frac{dS_t}{S_t}=\mu\,dt+\sigma\,dW_t,
$$

where $\mu$ is the instantaneous expected *simple-return* rate and $\sigma$ is the constant instantaneous volatility. Over a horizon $h$, the **log return** is

$$
\boxed{
\log\frac{S_{t+h}}{S_t}
=\underbrace{\left(\mu-\tfrac12\sigma^2\right)h}_{\text{expected log return}}
+\underbrace{\sigma(W_{t+h}-W_t)}_{\text{unexpected log return}}.
}
$$

Since $W_{t+h}-W_t\sim N(0,h)$, the log return is normally distributed and the price is lognormally distributed. For equal, nonoverlapping periods the standardized innovations are iid Gaussian. This is a particularly transparent example of the quest for invariance.

**GBM is a benchmark, not an empirical law.** It assumes constant volatility and independent Gaussian log-return increments. Actual financial returns can exhibit heavy tails, volatility clustering and time-varying dependence.

For independent increments with equal variance, the variance of their sum grows linearly with the number of periods, so standard deviation follows the familiar **square-root-of-time rule**, $\sigma_h=\sigma_1\sqrt h$. The rule concerns *additive increments*; it does not generally give the exact standard deviation of compounded simple returns. Serial correlation and changing conditional variances also require care.

## 3.2 Joint return models and correlated Brownian motions

For $n$ assets, let $\boldsymbol W_t$ be a vector of independent Brownian motions and let $B$ contain their loadings on the assets:

$$
\frac{dS_{i,t}}{S_{i,t}}
=\mu_i\,dt+\sum_j B_{ij}\,dW_{j,t},
\qquad\boxed{\Sigma=BB^\top.}
$$

The matrix $\Sigma$ is the **instantaneous covariance-rate matrix** of the simple-return innovations. Its diagonal terms represent individual asset variances per unit time; its off-diagonal terms represent covariances. A common set of shocks in $\boldsymbol W_t$ generates dependence among assets.

For a fixed short horizon $h$, the log returns of these assets have a multivariate normal distribution with covariance matrix $h\Sigma$; the expected log-return vector includes the individual Itô corrections $-\tfrac12\Sigma_{ii}h$.

Under a normal model for a vector of one-period *simple* returns,

$$
\boldsymbol R\sim N(\boldsymbol\mu,\Sigma_R),
$$

the corresponding one-period portfolio simple return is normal with

$$
R_P=\boldsymbol w^\top\boldsymbol R,
\quad
\mathbb E[R_P]=\boldsymbol w^\top\boldsymbol\mu,
\quad
\boxed{\operatorname{Var}(R_P)=\boldsymbol w^\top\Sigma_R\boldsymbol w.}
$$

The **variance aggregation identity does not require normality**: it holds for any vector of simple returns with finite second moments. Only the normality conclusion uses the multivariate normal assumption. A buy-and-hold portfolio of GBM assets is generally *not itself a GBM asset* over long horizons, because portfolio weights drift as relative asset prices change.

## 3.3 Time-varying covariance: multivariate RiskMetrics

The earlier time-series lectures introduced univariate EWMA and ARCH/GARCH models. **RiskMetrics** extends EWMA to the conditional covariance matrix of multiple returns:

$$
\boxed{
\Sigma_{t+1\mid t}
=\lambda\Sigma_{t\mid t-1}
+(1-\lambda)\boldsymbol\varepsilon_t\boldsymbol\varepsilon_t^\top,
\qquad 0<\lambda<1.
}
$$

Here $\boldsymbol\varepsilon_t$ is the vector of return innovations relative to the estimated conditional expected returns. The diagonal entries update conditional variances, while the off-diagonal entries update conditional covariances. The update is positive semidefinite whenever the previous covariance estimate is positive semidefinite.

For given portfolio weights, the next-period conditional variance is

$$
\sigma_{P,t+1\mid t}^2
=\boldsymbol w_t^\top\Sigma_{t+1\mid t}\boldsymbol w_t.
$$

RiskMetrics is **a covariance forecasting method, not a complete return-distribution model or a risk measure**. A conditional mean model and a distributional assumption or simulation method are needed to obtain the full return distribution and quantities such as VaR and ES. A Gaussian conditional model is convenient but does not automatically capture heavy tails or nonlinear dependence.

::: {.example title="Two-asset covariance aggregation"}
A portfolio invests 60% in an asset with annual volatility 20% and 40% in an asset with annual volatility 10%. The correlation between the returns is $0.3$.

$$
\begin{aligned}
\sigma_P^2
&=(0.6\cdot0.20)^2+(0.4\cdot0.10)^2\\
&\quad+2(0.6)(0.4)(0.20)(0.10)(0.3)\\
&=0.01888,\\
\sigma_P&=\boxed{13.74\%}.
\end{aligned}
$$

The calculation uses **relative portfolio returns** and needs no monetary portfolio value. We will return to diversification and the interpretation of covariance in the next chapter.
:::

::: {.exercise}
**3A.** Two assets each have monthly volatility of $2\%$. Their correlation is $0.5$ and the portfolio weights are 50%/50%. Calculate monthly portfolio volatility. What would the volatility be if their correlation were $-1$?

::: {.solution}
**3A.** $\sigma_P^2=0.5^2(0.02)^2+0.5^2(0.02)^2+2(0.5)(0.5)(0.5)(0.02)^2=0.0003$, hence $\sigma_P=1.732\%$. At correlation $-1$, the equal-volatility, equal-weight exposures cancel exactly, giving $\sigma_P=0$.
:::
:::

::: {.pitfalls}
- Treating constant-volatility GBM as a faithful description of empirical returns.
- Confusing the GBM drift $\mu$ with the mean log-return rate $\mu-\tfrac12\sigma^2$.
- Summing individual log returns using fixed portfolio weights over arbitrary horizons.
- Interpreting a covariance forecast as a complete joint probability distribution.
- Applying square-root-of-time scaling without checking assumptions about return aggregation and dependence.
:::

::: {.reading}
Hull (2018), market-risk modelling and RiskMetrics; McNeil, Frey and Embrechts (2015), Chapter 2; preceding lectures on GBM, return stylized facts and EWMA/GARCH.
:::

---

*Next: portfolio returns, dependence, diversification and concentration risk.*
<!-- ### Structure of the guide

The guide begins with financial risk, expected and unexpected returns, and the historical development of risk measurement. It then develops multivariate return models, portfolio covariance and diversification, followed by VaR and Expected Shortfall.

Credit default risk provides an important example of loss distributions that differ substantially from the familiar Gaussian framework and motivates coherent and convex risk measures.

The final chapters introduce factor-based portfolio valuation, with particular emphasis on interest rates, yield curves and credit spreads, before examining how total portfolio risk can be attributed to individual assets and underlying risk factors.

The guide builds on the preceding lectures in mathematical finance and financial time-series analysis. Mathematical foundations and statistical models are recalled where useful, but the emphasis is on their **financial interpretation, application and limitations**. -->

<!-- 
## How to use this guide

This guide accompanies **Block 1: Quantitative Risk Measurement**. It builds on the preceding lectures in mathematical finance and financial time-series analysis. We assume familiarity with expected values, covariance, normal distributions, stochastic processes and the empirical properties of returns. The earlier lectures have also introduced no-arbitrage pricing, risk-neutral probabilities, ARMA, EWMA, ARCH/GARCH and statistical diagnostics. **These foundations are applied here rather than taught again.**

The central question is: **How do uncertain market outcomes become financial losses, how do we measure the resulting risk, and how can we identify its sources?**

We proceed from return-based portfolio models to loss distributions and risk measures, then to credit default losses, factor-based valuation and risk attribution. **Block 2** uses the resulting factor sensitivities to construct and evaluate hedges, including duration hedges and cross-hedges.

Each unit contains learning goals, a key idea, concepts, a worked example, an exercise with solution, pitfalls and reading. Numerical exercises are designed for a **non-programmable calculator**; longer modelling discussions develop interpretation and assumptions rather than computational techniques.

### The common thread: model, value, measure, act

$$
\underbrace{\text{Market outcomes}}_{\text{returns or factor changes}}
\;\xrightarrow{\ \text{portfolio valuation}\ }\;
\underbrace{L}_{\text{portfolio loss}}
\;\xrightarrow{\ \rho\ }\;
\underbrace{\rho(L)}_{\text{risk measure}}
\;\xrightarrow{\ \text{decision}\ }\;
\text{risk control}.
$$

The **return model** describes possible market developments. The **valuation model** translates them into a position's gains and losses. The **risk measure** summarizes a chosen feature of the resulting loss distribution. These three components should not be confused.

The preceding pricing lectures used a **risk-neutral measure** $\mathbb Q$ for arbitrage-free valuation. Risk measurement instead requires a **real-world probability model** $\mathbb P$ for market scenarios. For a derivative, both perspectives coexist: revalue its payoff or market value consistently, but generate future market scenarios under $\mathbb P$ when measuring risk. A risk-neutral distribution should not automatically be interpreted as the real-world loss distribution.

**Sign convention:** $\Delta V=V_{t+h}-V_t$ is profit and loss (P&L); $L=-\Delta V$ is the *loss*. Positive $L$ means a loss. Unless stated otherwise, examples exclude interim cash flows and trading costs, and exposures are measured in EUR.

## 1 Financial risk: expected returns, surprises and losses

::: {.goals}
- Distinguish financial randomness, exposure and risk.
- Explain expected returns, unexpected returns, monetary losses and unexpected losses.
- Recognize the principal categories of financial risk.
- Explain which crises and regulatory steps led from variance to VaR and Expected Shortfall.
- Explain why volatility, VaR and Expected Shortfall address different questions.
:::

::: {.keyidea}
**A return is a possible outcome; risk is an assessment of the consequences of possible outcomes.** The same market randomness may lead to different risks for different positions, liabilities or objectives.
:::

### 1.1 From observed returns to expected and unexpected performance

For a price $S_t$, recall the simple return $R_{t+h}=S_{t+h}/S_t-1$ and the log return $r_{t+h}=\log(S_{t+h}/S_t)$. For clarity we initially use *simple returns*: for a buy-and-hold investment with current value $V_t$, its future value is $V_{t+h}=V_t(1+R_{t+h})$.

The expected simple return is $\mu=\mathbb E[R]$. A realized return can always be decomposed as

$$
\boxed{R=\underbrace{\mu}_{\text{expected return}}+
\underbrace{(R-\mu)}_{\text{unexpected return}}.}
$$

A negative surprise is **not necessarily a loss**: a realized return of 2% versus an expectation of 5% is an unexpected return of $-3$ percentage points but still a positive realized return.

The monetary loss and the unexpected monetary loss are, respectively,

$$
\boxed{L=-V_tR,\qquad L-\mathbb E[L]=-V_t(R-\mu).}
$$

Expected loss is $\mathbb E[L]=-V_t\mu$ under this simple investment convention. In credit-risk applications, *expected credit loss* has a more specific default-loss interpretation (Unit 5). Do not confuse an expected loss with a risk statistic such as a loss quantile.

### 1.2 Volatility measures dispersion, not financial harm

$$
\sigma_R=\sqrt{\mathbb E[(R-\mu)^2]}.
$$

Volatility measures the size of fluctuations around expected return, including favorable fluctuations. A risk measure need not be volatility: it can focus on tail losses or falling below a liability or return target. A certain EUR 100,000 funding deficit has zero volatility but is still an adverse financial outcome.

::: {.example title="Expected and unexpected returns"}
An investment worth EUR 100 has three possible one-year returns: $+20\%$ with probability $1/4$, $+5\%$ with probability $1/2$, and $-10\%$ with probability $1/4$.

$$
\mu=0.25(0.20)+0.50(0.05)+0.25(-0.10)=0.05.
$$

$$
\sigma_R^2=0.25(0.15)^2+0.5(0)^2+0.25(-0.15)^2=0.01125,
\qquad \sigma_R\approx10.61\%.
$$

In the bad scenario, the realized loss is EUR 10; the unexpected return is $-15$ percentage points and the unexpected loss is EUR 15 relative to the expected monetary loss of $-\text{EUR }5$.
::: -->
<!-- 
### 1.3 A taxonomy of financial risk

A taxonomy sorts risks by their **cause**: which mechanism can make the value of a position fall. It is the starting point for everything that follows, because each branch is measured with different data and models, and only some branches can be hedged with traded instruments. The classification used in this course follows the usual regulatory and textbook split (MFE Ch. 1; Hull 2018).

- **Market risk**: losses from changes in market prices and rates.
    - Interest-rate risk: level, slope and curvature of yield curves
    - Foreign-exchange risk: value of foreign-currency positions in the base currency
    - Equity risk: index (systematic) and single-name (idiosyncratic) price changes
    - Credit-spread risk: price changes of bonds from spread widening, without default
    - Volatility risk: changes in implied volatility (options)
    - Commodity risk
- **Credit risk**: losses because a counterparty does not pay or becomes less creditworthy.
    - Default risk: the borrower or issuer fails to pay
    - Migration risk: a rating downgrade lowers the value of the claim
    - Counterparty risk: the other side of a derivative or repo defaults before settlement
- **Liquidity risk**
    - Market liquidity risk: a position can only be sold at a large discount or slowly
    - Funding liquidity risk: cash obligations (margin calls, redemptions) cannot be met when due
- **Operational risk**: failed processes, people, systems or external events; in the Basel definition this includes legal risk.
- **Model risk**: wrong model, wrong calibration, wrong data or wrong implementation.
- **Beyond the financial core**: business and strategic risk, reputational risk, and two cross-cutting dimensions, **concentration risk** (too much in one name, sector or factor) and **systemic risk** (losses that spread through the financial system).

| Type | Typical driver | Measured in this course with | Hedgeable with traded instruments? |
|---|---|---|---|
| **Market** | Risk factors: curves, FX rates, index levels, spreads, implied vols | Volatility, VaR, ES via factor sensitivities (Units 2–4, 6) | Largely yes: futures, swaps, forwards, options (Block 2) |
| **Credit** | Default events, rating changes, recovery | EAD · LGD · default indicator, loss distribution (Unit 5) | Partly: CDS, CDS indices, collateral |
| **Liquidity** | Bid–ask spreads, market depth, cash calls | Liquidity horizons, stress scenarios (outlook only) | Hardly; managed with cash buffers and limits |
| **Operational** | Process, people and system failures | Loss data and scenarios (not covered here) | No; managed with controls and insurance |
| **Model** | Model choice and parameter error | Backtesting, benchmarking (outlook only) | No; managed with validation |

**Example in one sentence each.** The EUR value of a USD bond falls when the USD weakens (market, FX). An issuer misses a coupon (credit, default). A fund must sell bonds at a discount to meet a margin call (funding liquidity, which turns into market liquidity). A futures order is entered twice (operational). Calm-market correlations understate stress losses (model).

The categories **overlap and interact**. A corporate spread widening is a market-price movement driven by creditworthiness. A margin call on a hedge is a funding-liquidity event caused by a market move. Stressed liquidity amplifies both market and credit losses. A taxonomy is therefore a checklist for finding risks, not a partition into independent pieces whose risk numbers could simply be added.

### 1.4 A short history of risk management

The tools in this block were not designed at once. Each was a response to a question that earlier tools could not answer, and often to a crisis that exposed the gap.

| Year | Event | Lesson for risk measurement |
|---|---|---|
| 1952 | Markowitz, *Portfolio Selection*; Roy, *Safety First* | Risk becomes measurable: variance of the portfolio, diversification through covariance; Roy already uses the probability of falling below a target |
| 1973 | Black–Scholes–Merton; listed options trading in Chicago | Derivatives can be priced and hedged with sensitivities (Greeks) |
| 1974 | Failure of Bankhaus Herstatt; Basel Committee founded | Settlement and counterparty risk cross borders; international supervision begins |
| 1987 | Black Monday: Dow Jones −22.6% in one day | Daily returns have fat tails; portfolio insurance creates feedback selling; normality understates extreme moves |
| 1988 | Basel I | First international capital rules, for credit risk only: 8% of risk-weighted assets |
| 1994 | J.P. Morgan publishes RiskMetrics | Portfolio VaR from a covariance matrix with EWMA volatilities becomes an industry standard |
| 1995 | Collapse of Barings Bank | A single trader's unauthorized positions destroy a bank: operational risk |
| 1996 | Basel market-risk amendment | Banks may compute market-risk capital with internal VaR models (99%, 10 days, multiplier at least 3) |
| 1998 | Near-collapse of LTCM | Leverage, illiquidity and correlations that jump in a crisis; diversification fails when it is needed |
| 1999 | Artzner, Delbaen, Eber, Heath: coherent risk measures | Axioms for a good risk measure; VaR is not subadditive, ES is |
| 2004 | Basel II | Three pillars; internal credit ratings; explicit capital for operational risk |
| 2007–09 | Global financial crisis | Liquidity dries up, models calibrated on calm periods fail, losses spread through the system |
| 2009–10 | Basel 2.5 and Basel III | Stressed VaR, more and better capital, leverage ratio, liquidity ratios (LCR, NSFR) |
| 2016 | Solvency II in force; Basel FRTB published (final 2019) | Insurers: 99.5% one-year VaR. Banks: 97.5% Expected Shortfall under stress with liquidity horizons replaces 99% VaR |

Three lessons recur. **Tails are fatter than the normal distribution suggests** (1987, 2008), which motivates ES and the time-series models of the preceding lectures. **Dependence is not stable** (1998, 2008): correlations estimated in calm markets rise in a crisis, which is the topic of Unit 3. **Liquidity turns market losses into solvency problems** (LTCM, 2008), which is why the taxonomy above lists it separately.

These measures **coexist** rather than replace one another: volatility describes dispersion, VaR is a loss threshold, and ES describes the severity of tail losses.

::: {.exercise}
**1A.** A EUR 2m investment has an expected return of 4% but realizes $-3\%$. Compute (i) the unexpected return, (ii) the realized monetary loss, and (iii) the unexpected monetary loss.

**1B.** Classify: (a) USD falls against EUR; (b) a borrower defaults; (c) a hedge uses the wrong beta; (d) a fund has no cash for a variation-margin call.

::: {.solution}
**1A.** (i) $-3\%-4\%=-7$ percentage points; (ii) $L=-2\text{m}(-0.03)=+\text{EUR }60{,}000$; (iii) $L-\mathbb E[L]=60{,}000-(-80{,}000)=+\text{EUR }140{,}000$.

**1B.** (a) Market (FX); (b) credit; (c) model risk, possibly operational if caused by incorrect implementation; (d) funding liquidity.
:::
:::

::: {.pitfalls}
- A negative *surprise* does not imply a monetary loss.
- $L=-\Delta V$; do not interchange a profit quantile and a loss quantile.
- Risk categories describe causes; risk measures summarize resulting distributions.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), Chapters 1–2; Hull (2018), introductory chapters on financial risk.
::: -->
<!-- 
## 2 From return series to multivariate return models

::: {.goals}
- Connect a return time series to a probabilistic price model.
- Interpret geometric Brownian motion as a benchmark, not an empirical law.
- Extend the model to correlated assets and portfolio return moments.
- Connect static covariance modelling to the multivariate RiskMetrics framework.
:::

::: {.keyidea}
**A stochastic return model turns observed time-series properties into a distribution of future returns.** Multivariate modelling adds the *joint* behavior of assets, which is essential for portfolio risk.
:::

### 2.1 A benchmark: geometric Brownian motion

The preceding lectures established log returns and non-normality, heavy tails and volatility clustering. A useful benchmark is still geometric Brownian motion (GBM):

$$
\frac{dS_t}{S_t}=\mu\,dt+\sigma\,dW_t,
\qquad
\log\frac{S_{t+h}}{S_t}\sim
N\left((\mu-\tfrac12\sigma^2)h,\sigma^2h\right).
$$

Thus the price is lognormal and log-return innovations have variance proportional to the horizon. **GBM is deliberately simplified:** its volatility is constant and its log-return increments are independent; empirical returns exhibit conditional heteroskedasticity and tails not captured by a Gaussian benchmark.

For additive independent increments, $\sigma_h=\sigma_1\sqrt h$ when the horizon is $h$ units of the base period. The square-root rule is exact for the standard deviation of sums of independent, equal-variance increments, even when their mean is nonzero. It does **not** generally give the exact volatility of compounded simple returns, and it can fail when increments are serially correlated or the variance forecast changes over time.

### 2.2 Several assets: multivariate Brownian motion

For $n$ assets, let $\boldsymbol W_t$ be a vector of independent Brownian motions and $B$ a matrix of shock loadings:

$$
\frac{dS_{i,t}}{S_{i,t}}
=\mu_i\,dt+\sum_{j}B_{ij}\,dW_{j,t},
\qquad \boxed{\Sigma=BB^\top.}
$$

$\Sigma$ is the instantaneous covariance-rate matrix of the assets' simple-return innovations. For portfolio weights $\boldsymbol w$ over a short horizon, assuming fixed weights over that instant,

$$
\boxed{\mu_P=\boldsymbol w^\top\boldsymbol\mu,
\qquad\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w.}
$$

The same covariance aggregation formula holds **exactly** for a one-period portfolio simple return $R_P=\boldsymbol w^\top\boldsymbol R$ with fixed initial weights and any return distribution possessing finite second moments. It does not require normality. A *buy-and-hold* collection of GBM assets does not generally have GBM portfolio dynamics over a long horizon, because its weights drift.

### 2.3 From a constant matrix to multivariate RiskMetrics

The earlier lectures already covered the scalar EWMA and ARCH/GARCH models. RiskMetrics generalizes the volatility update to an entire *conditional covariance matrix*:

$$
\boxed{
\Sigma_{t+1|t}=\lambda\Sigma_{t|t-1}
+(1-\lambda)\boldsymbol\varepsilon_t\boldsymbol\varepsilon_t^\top.
}
$$

Here $\boldsymbol\varepsilon_t$ is the vector of demeaned return innovations. The diagonal entries update variances; the off-diagonal entries update covariances. A given portfolio then has conditional variance

$$
\sigma_{P,t+1|t}^2=\boldsymbol w^\top\Sigma_{t+1|t}\boldsymbol w.
$$

RiskMetrics is **not a risk measure by itself**. The covariance forecast must be combined with a loss/valuation model and, for parametric VaR or ES, a distributional assumption. Under Gaussian innovations it leads to conditional normal risk calculations; it does not by itself resolve heavy tails or nonlinear dependence.

::: {.example title="Two-asset portfolio"}
A portfolio holds EUR 60m in an asset with annual volatility 20% and EUR 40m in an asset with annual volatility 10%. Correlation is $0.3$. The standard deviations of annual **monetary** P&L are EUR 12m and EUR 4m.

$$
\sigma_{\Delta V}^2=12^2+4^2+2(0.3)(12)(4)=188.8\;(\text{EUR m})^2,
\qquad \sigma_{\Delta V}=\boxed{\text{EUR }13.74\text{m}}.
$$

This portfolio will recur in Units 3 and 7.
:::

::: {.exercise}
Two assets each have monthly volatility $2\%$. Their correlation is $0.5$ and portfolio weights are 50%/50%. Compute monthly portfolio volatility. What would it be at correlation $-1$?

::: {.solution}
$\sigma_P^2=0.5^2(0.02)^2+0.5^2(0.02)^2+2(0.5)(0.5)(0.5)(0.02)^2=0.0003$, so $\sigma_P=1.732\%$. At correlation $-1$, the equal-volatility, equal-weight positions cancel and $\sigma_P=0$.
:::
:::

::: {.pitfalls}
- Treating constant-volatility GBM as an empirical description of all financial data.
- Treating portfolio returns as log returns summed with fixed portfolio weights over arbitrary horizons.
- Confusing covariance forecasting (RiskMetrics) with the risk measure applied afterward.
- Assuming the square-root-of-time rule requires zero expected return; the crucial assumptions concern additive increments and their covariance.
:::

::: {.reading}
Hull (2018), market-risk modelling and RiskMetrics; McNeil, Frey and Embrechts (2015), Chapter 2. Revisit preceding lectures on GBM assumptions, stylized facts and EWMA/GARCH.
::: -->
<!-- 
## 3 Dependence, diversification and portfolio loss distributions

::: {.goals}
- Distinguish covariance, linear correlation and general dependence.
- Interpret the diversification benefit of a joint return distribution.
- Explain why the normal-covariance model may miss joint extreme losses.
- Translate a return or P&L distribution into a loss distribution.
:::

::: {.keyidea}
**Marginal risk does not determine portfolio risk.** We must know *how positions move together*, particularly in adverse market states.
:::

### 3.1 Diversification is a property of joint outcomes

For two monetary P&Ls $\Delta V_1,\Delta V_2$,

$$
\operatorname{Var}(\Delta V_1+\Delta V_2)
=\sigma_1^2+\sigma_2^2+2\rho\sigma_1\sigma_2.
$$

Using the recurring EUR 60m/EUR 40m portfolio, portfolio volatility is EUR 16m if $\rho=1$, EUR 13.74m if $\rho=0.3$, and approximately EUR 10.58m if $\rho=-0.5$. The difference relative to EUR 16m expresses the *volatility diversification benefit* for these two positive long exposures.

### 3.2 Correlation versus dependence

Pearson correlation measures *linear* association, not the entire joint distribution. For example, if $X\sim N(0,1)$ and $Y=X^2$, then $\operatorname{Corr}(X,Y)=0$, although $Y$ is completely determined by $X$. Independence implies zero correlation when covariances exist, but not conversely.

A joint distribution can be represented via marginal distributions and a copula:

$$
F_{X,Y}(x,y)=C(F_X(x),F_Y(y)).
$$

We use this relationship conceptually, without requiring copula estimation. A Gaussian dependence model may be useful for routine portfolio calculations while understating simultaneous extremes. Correlations may vary with market conditions; positive correlation in calm markets gives no guarantee of protection during stress.

### 3.3 Losses, horizons and conditional information

$$
L_{t+h}=-(V_{t+h}-V_t),\quad
F_{L|\mathcal F_t}(\ell)=P(L_{t+h}\le \ell\mid\mathcal F_t).
$$

The **right tail** of the loss distribution corresponds to large adverse portfolio outcomes. A risk figure requires a stated horizon and probability model. The *conditional* distribution incorporates information today (such as recently elevated volatility), while an *unconditional* distribution averages across differing market conditions.

::: {.example title="A correlation stress"}
For the recurring EUR 60m/EUR 40m portfolio, raising correlation from $0.3$ to $0.8$ changes its variance from $188.8$ to $144+16+76.8=236.8$, and volatility from EUR 13.74m to EUR 15.39m. Neither individual asset's volatility needed to change: the joint behavior alone raised portfolio risk.
:::

::: {.exercise}
Portfolio monetary volatilities are EUR 8m and EUR 6m, with correlation $-0.25$. Calculate total volatility. Would zero correlation make the assets independent?

::: {.solution}
$\sigma_P=\sqrt{8^2+6^2+2(-0.25)(8)(6)}=\sqrt{76}=\text{EUR }8.72\text{m}$. No: zero correlation alone does not imply independence.
:::
:::

::: {.pitfalls}
- Adding standard deviations when aggregating assets.
- Treating correlation as a complete description of dependence.
- Inferring stability of tail dependence from a historical correlation estimate.
- Stating a VaR or volatility without its horizon.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), introductory discussion of dependence and relevant dependence chapters; preceding lectures on multivariate stylized facts.
::: -->
<!-- 
## 4 Portfolio Returns, Dependence and Diversification

::: {.goals}
- Explain how portfolio allocation and the joint distribution of asset returns determine portfolio risk.
- Understand diversification through covariance and correlation.
- Distinguish linear correlation from general dependence.
- Recognize concentration risk and the limitations of normal-covariance models.
- Interpret portfolio return distributions over different risk horizons.
:::

::: {.keyidea}
**Marginal risk does not determine portfolio risk.** Portfolio risk depends not only on the uncertainty of individual asset returns, but also on how these returns behave jointly and how the portfolio is allocated.
:::

### 4.1 Portfolio allocation and diversification

For a portfolio with asset weights $\boldsymbol w$ and individual simple returns $\boldsymbol R$, the portfolio return is

$$
R_P=\boldsymbol w^\top\boldsymbol R.
$$

Its expected return and variance are

$$
\boxed{
\mu_P=\boldsymbol w^\top\boldsymbol\mu,
\qquad
\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w.
}
$$

For two assets,

$$
\sigma_P^2
=w_1^2\sigma_1^2+w_2^2\sigma_2^2
+2w_1w_2\rho_{12}\sigma_1\sigma_2.
$$

The covariance term captures the effect of dependence on portfolio volatility. For positive portfolio weights, imperfect positive correlation generally reduces volatility relative to perfectly correlated assets.

::: {.example title="Diversification in a two-asset portfolio"}
A portfolio invests 60% in an asset with annual volatility 20% and 40% in an asset with annual volatility 10%.

| Correlation | Portfolio volatility |
|---|---:|
| $\rho=1$ | 16.00% |
| $\rho=0.3$ | 13.74% |
| $\rho=-0.5$ | 10.58% |

The individual asset volatilities and portfolio weights remain unchanged. The differences arise entirely from their joint behaviour.
:::

### 4.2 Correlation versus dependence

Pearson correlation measures **linear association**, not the complete dependence between two random variables.

For example, if $X\sim N(0,1)$ and $Y=X^2$, then

$$
\operatorname{Corr}(X,Y)=0,
$$

although $Y$ is completely determined by $X$.

Independence implies zero correlation when the relevant moments exist, but zero correlation does not generally imply independence.

A joint distribution can be represented using its marginal distributions and a *copula*:

$$
F_{X,Y}(x,y)=C(F_X(x),F_Y(y)).
$$

We use this relationship conceptually, without requiring copula estimation.

A multivariate normal model is fully characterized by its mean vector and covariance matrix. More general joint distributions can exhibit dependence that correlation alone cannot describe, particularly the tendency for assets to experience extreme outcomes simultaneously.

Moreover, dependence may change across market conditions. Correlations estimated during calm periods do not necessarily describe portfolio behaviour during stress.

### 4.3 Diversification and concentration risk

Diversification aims to reduce risk by combining assets whose returns are not perfectly dependent.

However, a portfolio containing many individual securities is not necessarily well diversified.

**Concentration risk** arises when a portfolio has substantial exposure to particular assets, issuers, sectors or common risk factors.

For example, a portfolio may hold many different bonds but remain highly exposed to interest-rate risk if their durations are similar.

Concentration therefore concerns not only portfolio weights, but also the underlying dependence and common exposures of financial assets.

Later chapters will show how risk contributions can be used to identify which assets and risk factors dominate total portfolio risk.

### 4.4 Portfolio return distributions and risk horizons

The statistical model of individual asset returns, combined with portfolio weights, determines the distribution of portfolio returns:

$$
R_{P,t+h}=\boldsymbol w_t^\top\boldsymbol R_{t+h},
$$

where $\boldsymbol R_{t+h}$ denotes the vector of simple asset returns over the horizon $[t,t+h]$, and the weights are measured at its beginning.

The distribution depends on the **risk horizon** and the available information.

A conditional distribution,

$$
F_{R_P\mid\mathcal F_t}(r),
$$

incorporates information available today, such as current volatility estimates. An unconditional distribution instead describes portfolio returns across different historical market conditions without conditioning on the current information set.

Risk measures must therefore be interpreted together with their modelling assumptions and time horizons.

::: {.example title="A correlation stress"}
Consider the preceding two-asset portfolio.

If correlation increases from $0.3$ to $0.8$, portfolio volatility increases from

$$
13.74\%\quad\text{to}\quad15.39\%.
$$

Neither individual asset volatility changes. The increase in portfolio risk results entirely from stronger positive dependence.
:::

::: {.exercise}
Two assets each have monthly volatility $2\%$. Their correlation is $0.5$, and the portfolio weights are $50\%/50\%$.

1. Calculate monthly portfolio volatility.
2. What would portfolio volatility be if correlation were $-1$?
3. Would zero correlation imply independence?

::: {.solution}
The portfolio variance is

$$
\sigma_P^2
=0.5^2(0.02)^2+0.5^2(0.02)^2
+2(0.5)(0.5)(0.5)(0.02)^2
=0.0003.
$$

Therefore,

$$
\boxed{\sigma_P=1.732\%.}
$$

At correlation $-1$, the equal-weighted, equal-volatility exposures offset one another, giving $\sigma_P=0$.

Zero correlation does not generally imply independence.
:::
:::

::: {.pitfalls}
- Adding standard deviations instead of accounting for covariance.
- Treating correlation as a complete description of dependence.
- Assuming that holding many securities necessarily implies diversification.
- Assuming that historical correlations remain unchanged during market stress.
- Interpreting portfolio risk without specifying the relevant time horizon.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), introductory discussion of dependence and relevant dependence chapters; preceding lectures on multivariate stylized facts.
::: -->

## 4 Portfolio Returns, Dependence and Diversification

::: {.goals}
- Explain how portfolio allocation and the joint behaviour of asset returns determine portfolio risk.
- Understand diversification through covariance and correlation.
- Distinguish linear correlation from more general forms of dependence.
- Recognize why historical dependence relationships may break down during extreme events.
- Distinguish systematic from idiosyncratic risk and understand different forms of portfolio concentration.
:::

::: {.keyidea}
**Marginal risk does not determine portfolio risk.** The risk of a portfolio depends not only on the volatility of individual assets, but also on **how their returns move together**. Diversification benefits arise from imperfect dependence, but these benefits may be less reliable during periods of market stress.
:::

### 4.1 Portfolio allocation and diversification

For a portfolio with weights $\boldsymbol w$ and individual asset returns $\boldsymbol R$, the portfolio return is

$$
R_P=\boldsymbol w^\top\boldsymbol R.
$$

Its expected return and variance are

$$
\boxed{
\mu_P=\boldsymbol w^\top\boldsymbol\mu,
\qquad
\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w.
}
$$

While expected portfolio returns depend only on individual expected returns and portfolio weights, **portfolio risk also depends on the covariance between asset returns**.

For two assets,

$$
\boxed{
\sigma_P^2
=w_1^2\sigma_1^2+w_2^2\sigma_2^2
+2w_1w_2\rho_{12}\sigma_1\sigma_2.
}
$$

The covariance term captures the diversification effect. For two positive positions, lower correlation reduces portfolio volatility. At perfect positive correlation, no volatility reduction arises from imperfect co-movement.

::: {.example title="Diversification in a two-asset portfolio"}
Consider a portfolio with 60% invested in an asset with annual volatility 20% and 40% in an asset with annual volatility 10%.

| Correlation | Portfolio volatility |
|---|---:|
| $\rho=1$ | 16.00% |
| $\rho=0.3$ | 13.74% |
| $\rho=-0.5$ | 10.58% |

The individual asset volatilities and portfolio weights remain unchanged. The differences arise entirely from their joint behaviour.

Compared with perfect positive correlation, imperfect correlation provides a **diversification benefit** by reducing portfolio volatility.
:::

### 4.2 Correlation versus dependence

Pearson correlation measures **linear association** between returns. It does not generally describe their complete dependence structure.

For example, consider

$$
X\sim N(0,1),\qquad Y=X^2.
$$

Although $Y$ is completely determined by $X$, their correlation is zero:

$$
\operatorname{Corr}(X,Y)=0.
$$

Thus, **zero correlation does not imply independence**. Independence implies zero correlation when the relevant moments exist, but the reverse is not generally true.

Under a **(log)normal model**, the joint distribution is fully characterized by the expected values and covariance matrix of the normally distributed variables. For more general distributions, however, assets with the same volatilities and correlations may exhibit very different probabilities of simultaneous extreme losses. **Copulas** provide a mathematical framework for modelling such dependence separately from the individual return distributions.

This distinction is particularly important for **tail risk**: assets may experience extreme negative returns together more frequently than suggested by a (log)normal model. Moreover, dependence relationships can change over time, especially during periods of market stress.

Consequently, **historical correlations alone may provide an incomplete picture of portfolio risk**.

::: {.example title="Volkswagen's ordinary and preference shares (2008)"}
During Porsche's attempted takeover of Volkswagen in October 2008, the prices of Volkswagen's **ordinary shares (with voting rights)** and **preference shares (without ordinary voting rights)** diverged dramatically.

Porsche had accumulated substantial exposure to Volkswagen's voting shares through direct holdings and derivatives. Combined with large short positions and a limited supply of available shares, this triggered an exceptional **short squeeze** in Volkswagen's ordinary shares. On 28 October 2008, their price briefly exceeded €1,000, while preference shares did not experience a comparable increase.

Since ordinary and preference shares are exposed to largely the same underlying business risks, their returns would normally be expected to exhibit **high positive correlation**. During the short squeeze, however, differences in voting rights, share availability and market positioning caused their prices to diverge sharply.

The episode illustrates how **historical price relationships can break down even between securities issued by the same company**. Such events are particularly dangerous for relative-value and statistical-arbitrage strategies relying on historically stable relationships.
:::

The Volkswagen episode demonstrates a breakdown of the usual relative-price relationship, although a precise change in return correlation would require explicit statistical analysis.

::: {.example title="Changing correlations and diversification"}
Consider again the two-asset portfolio from Section 4.1.

If correlation increases from $0.3$ to $0.8$, portfolio volatility rises from

$$
13.74\%\quad\text{to}\quad15.39\%.
$$

Neither individual asset's volatility changes. The increase in portfolio risk arises entirely from stronger positive correlation, reducing the benefits of diversification.

Historical covariance estimates therefore provide no guarantee that diversification benefits will remain unchanged during periods of market stress.
:::

### 4.3 Diversification and concentration risk

Diversification reduces portfolio risk by combining assets whose returns are not perfectly dependent. However, **holding many securities does not necessarily imply effective diversification**.

Consider a portfolio of 100 individual stocks, consisting of 50 US and 50 European equities. Although stock-specific fluctuations may offset one another, the portfolio can remain strongly exposed to common risks such as global equity-market movements, sector developments or currency fluctuations.

A simple framework for understanding diversification is the **single-index market model**:

$$
R_i=\alpha_i+\beta_iR_M+\varepsilon_i,
$$

where $R_M$ is the return of a broad market index, $\beta_i$ measures the stock's sensitivity to market movements, and $\varepsilon_i$ represents its idiosyncratic return component.

Combining the individual stocks into a portfolio gives

$$
\boxed{
R_P =
\underbrace{\sum_i w_i\alpha_i}_{\text{Alpha}}
+
\underbrace{\left(\sum_i w_i\beta_i\right)R_M}_{\text{Systematic return}}
+
\underbrace{\sum_i w_i\varepsilon_i}_{\text{Idiosyncratic return}}.
}
$$

Assuming that idiosyncratic returns are **uncorrelated with the market and with one another**, portfolio variance decomposes into

$$
\boxed{
\sigma_P^2=
\underbrace{\beta_P^2\sigma_M^2}_{\text{Systematic risk}}
+
\underbrace{\sum_iw_i^2\sigma_{\varepsilon_i}^2}_{\text{Idiosyncratic risk}},
\qquad
\beta_P=\sum_iw_i\beta_i.
}
$$

For an equally weighted portfolio of $n$ stocks with identical idiosyncratic variance $\sigma_\varepsilon^2$,

$$
\sigma_P^2=\beta_P^2\sigma_M^2+\frac{\sigma_\varepsilon^2}{n}.
$$

Thus, **idiosyncratic variance declines as the number of holdings increases**, while systematic market risk generally remains.

For unequal weights, assuming identical idiosyncratic variances, the diversification effect depends on the **Herfindahl index**:

$$
\boxed{
\sigma_P^2=\beta_P^2\sigma_M^2+
\sigma_\varepsilon^2\underbrace{\sum_iw_i^2}_{H},
\qquad
N_{\mathrm{eff}}=\frac{1}{H}.
}
$$

The effective number of holdings $N_{\mathrm{eff}}$ accounts for weight concentration. For example, a **market-capitalization-weighted equity index** may contain hundreds of stocks but have a much smaller effective number of holdings because a few large companies dominate its weights.

#### Concentration risk

More generally, **concentration risk** can take two forms:

- **Asset concentration:** A small number of securities or exposures account for a disproportionately large share of the portfolio, as in highly concentrated equity indices or credit portfolios dominated by a few large loans or borrowers.
- **Factor concentration:** Many different securities share substantial exposure to common risk factors. For example, a corporate bond portfolio may be diversified across issuers but remain highly sensitive to movements in the underlying yield curve or credit spreads.

The second form is less visible from portfolio weights alone. **Diversification across securities does not necessarily imply diversification across underlying risks.**

Factor-based models help identify such common exposures, while risk-contribution methods, introduced later in the guide, quantify their importance for overall portfolio risk.

### From diversification to downside risk

Portfolio volatility provides a useful measure of overall return uncertainty, and covariance explains how diversification affects this uncertainty. However, **volatility does not distinguish between favorable and unfavorable outcomes**.

Furthermore, covariance and correlation do not generally describe the full joint distribution of asset returns. Two portfolios with similar volatilities may have very different probabilities of extreme negative returns, particularly when return distributions exhibit heavy tails or nonlinear dependence.

The next chapter therefore introduces **Value-at-Risk and Expected Shortfall**, which focus explicitly on the downside of the portfolio return distribution.

::: {.exercise}
**4A. Portfolio diversification**

Two assets each have monthly volatility $2\%$. Their correlation is $0.5$, and the portfolio weights are $50\%/50\%$.

1. Calculate monthly portfolio volatility.
2. What would portfolio volatility be if correlation were $-1$?
3. Would zero correlation imply independence?

**4B. Dependence and concentration**

A portfolio contains 100 individual stocks from different companies, but most belong to the technology sector.

1. Is the portfolio necessarily well diversified?
2. Which risks may be reduced by holding many individual stocks?
3. Which risks could remain despite the large number of holdings?
4. What does the Volkswagen short squeeze illustrate about relying on historically stable relationships?

::: {.solution}
**4A.**

The portfolio variance is

$$
\begin{aligned}
\sigma_P^2
&=0.5^2(0.02)^2+0.5^2(0.02)^2\\
&\quad+2(0.5)(0.5)(0.5)(0.02)^2\\
&=0.0003.
\end{aligned}
$$

Therefore,

$$
\boxed{\sigma_P=1.732\%.}
$$

At correlation $-1$, the equal-weighted, equal-volatility exposures offset one another, giving $\sigma_P=0$.

Zero correlation does not generally imply independence.

**4B.**

1. No. The portfolio may be concentrated in common technology-sector risks.
2. Diversification may reduce company-specific, idiosyncratic risk.
3. Systematic equity-market risk and common sector exposures remain.
4. Historical price relationships can break down under exceptional market conditions, particularly when liquidity constraints and market positioning become important.
:::
:::

::: {.pitfalls}
- Adding individual asset volatilities instead of accounting for covariance.
- Treating correlation as a complete description of dependence.
- Assuming that historical dependence relationships remain stable during market stress.
- Confusing diversification across securities with diversification across risk factors.
- Assuming that a large number of holdings necessarily implies a well-diversified portfolio.
- Treating the Herfindahl index as a complete measure of portfolio risk rather than weight concentration.
:::

::: {.reading}
- McNeil, Frey and Embrechts (2015), chapters on dependence and portfolio risk.
- Previous lectures on empirical return distributions and multivariate stylized facts.
- Allen, Haas, Nowak and Tengulov (2021), *Market Efficiency and Limits to Arbitrage: Evidence from the Volkswagen Short Squeeze*, Journal of Financial Economics.
:::

<!-- 
## 4 Portfolio Returns, Dependence and Diversification

::: {.goals}
- Explain how portfolio allocation and the joint behaviour of asset returns determine portfolio risk.
- Understand diversification through covariance and correlation.
- Distinguish linear correlation from more general forms of dependence.
- Recognize why historical dependence relationships may break down during extreme events.
- Understand concentration risk in terms of individual assets and common risk factors.
:::

::: {.keyidea}
**Marginal risk does not determine portfolio risk.** The risk of a portfolio depends not only on the volatility of individual assets, but also on **how their returns move together**. Diversification benefits arise from imperfect dependence, but these benefits may be less reliable during periods of market stress.
:::

### 4.1 Portfolio allocation and diversification

For a portfolio with weights $\boldsymbol w$ and individual asset returns $\boldsymbol R$, the portfolio return is

$$
R_P=\boldsymbol w^\top\boldsymbol R.
$$

Its expected return and variance are

$$
\boxed{
\mu_P=\boldsymbol w^\top\boldsymbol\mu,
\qquad
\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w.
}
$$

While expected portfolio returns depend only on individual expected returns and portfolio weights, **portfolio risk also depends on the covariance between asset returns**.

For two assets,


$$
\boxed{
\sigma_P^2
=w_1^2\sigma_1^2+w_2^2\sigma_2^2
+2w_1w_2\rho_{12}\sigma_1\sigma_2.
}
$$

The covariance term captures the diversification effect. For two positive positions, lower correlation generally reduces portfolio volatility. At perfect positive correlation, no volatility reduction arises from imperfect co-movement.

::: {.example title="Diversification in a two-asset portfolio"}
Consider a portfolio with 60% invested in an asset with annual volatility 20% and 40% in an asset with annual volatility 10%.

| Correlation | Portfolio volatility |
|---|---:|
| $\rho=1$ | 16.00% |
| $\rho=0.3$ | 13.74% |
| $\rho=-0.5$ | 10.58% |

The individual asset volatilities and portfolio weights remain unchanged. The differences arise entirely from their joint behaviour.

Compared with perfect positive correlation, imperfect correlation provides a **diversification benefit** by reducing portfolio volatility.
:::

### 4.2 Correlation versus dependence

Pearson correlation measures **linear association** between returns. It does not generally describe their complete dependence structure.

For example, consider

$$
X\sim N(0,1),\qquad Y=X^2.
$$

Although $Y$ is completely determined by $X$, their correlation is zero:

$$
\operatorname{Corr}(X,Y)=0.
$$

Thus, **zero correlation does not imply independence**. Independence implies zero correlation when the relevant moments exist, but the reverse is not generally true.


Correlation measures linear dependence between asset returns, but does not generally describe their complete joint behaviour.

Under a (log)normal model, the joint distribution is fully characterized by its expected values and covariance matrix (for the normally distributed variables). For more general distributions, however, assets with the same volatilities and correlations may exhibit very different probabilities of simultaneous extreme losses. Copulas provide a mathematical framework for modelling such dependence separately from the individual return distributions.

This distinction is particularly important for tail risk: assets may experience extreme negative returns together more frequently than suggested by a (log)normal model. Moreover, dependence relationships can change over time, especially during periods of market stress.

Consequently, historical correlations alone may provide an incomplete picture of portfolio risk.


::: {.example title="Volkswagen's ordinary and preference shares (2008)"}
During Porsche's attempted takeover of Volkswagen in October 2008, the prices of Volkswagen's **ordinary shares (with voting rights)** and **preference shares (without ordinary voting rights)** diverged dramatically.

Porsche had accumulated substantial exposure to Volkswagen's voting shares through direct holdings and derivatives. Combined with large short positions and a limited supply of available shares, this triggered an exceptional **short squeeze** in Volkswagen's ordinary shares. On 28 October 2008, their price briefly exceeded €1,000, while preference shares did not experience a comparable increase.

The Volkswagen episode illustrates a dramatic breakdown of the usual relationship between two share classes of the same company. Since ordinary and preference shares are exposed to largely the same underlying business risks, their returns would normally be expected to exhibit high positive correlation. During the short squeeze, however, differences in voting rights, share availability and market positioning caused their prices to diverge sharply.

Such events are particularly dangerous for **relative-value and statistical-arbitrage strategies** that rely on historically stable relationships between securities.
:::


### 4.3 Diversification 

Diversification reduces portfolio risk by combining assets whose returns are not perfectly dependent. However, **holding many securities does not necessarily imply effective diversification**.

Consider a portfolio of 100 individual stocks, consisting of 50 US and 50 European equities. Although stock-specific fluctuations may offset one another, the portfolio can remain strongly exposed to common risks such as global equity-market movements, sector developments or currency fluctuations.

A simple framework for understanding diversification is the **single-index market model**:

$$
R_i=\alpha_i+\beta_iR_M+\varepsilon_i,
$$

where $R_M$ is the return of a broad market index, $\beta_i$ measures the stock's sensitivity to market movements, and $\varepsilon_i$ represents its idiosyncratic return component.

Combining the individual stocks into a portfolio gives

$$
\boxed{
R_P =
\underbrace{\sum_i w_i\alpha_i}_{\text{Alpha}}
+
\underbrace{\left(\sum_i w_i\beta_i\right)R_M}_{\text{Systematic return}}
+
\underbrace{\sum_i w_i\varepsilon_i}_{\text{Idiosyncratic return}}.
}
$$

Assuming that idiosyncratic returns are **uncorrelated with the market and with one another**, portfolio variance decomposes into

$$
\boxed{
\sigma_P^2=
\underbrace{\beta_P^2\sigma_M^2}_{\text{Systematic risk}}
+
\underbrace{\sum_i w_i^2\sigma_{\varepsilon_i}^2}_{\text{Idiosyncratic risk}},
\qquad \beta_P=\sum_iw_i\beta_i.
}
$$

For an equally weighted portfolio of $n$ stocks with identical idiosyncratic variance $\sigma_\varepsilon^2$,

$$
\sigma_P^2=\beta_P^2\sigma_M^2+\frac{\sigma_\varepsilon^2}{n}.
$$

Thus, **idiosyncratic variance declines as the number of holdings increases**, while systematic market risk generally remains.

For unequal weights, assuming identical idiosyncratic variances, the diversification effect depends on the **Herfindahl index**:

$$
\boxed{
\sigma_P^2=\beta_P^2\sigma_M^2+
\sigma_\varepsilon^2\underbrace{\sum_iw_i^2}_{H},
\qquad
N_{\mathrm{eff}}=\frac{1}{H}.
}
$$

The effective number of holdings $N_{\mathrm{eff}}$ accounts for weight concentration. For example, a **market-capitalization-weighted equity index** may contain hundreds of stocks but have a much smaller effective number of holdings because a few large companies dominate its weights.


### concentration risk

More generally, **concentration risk** can take two forms:

- **Asset concentration:** A small number of securities or exposures account for a disproportionately large share of the portfolio, as in highly concentrated equity indices or credit portfolios dominated by a few large loans or borrowers.
- **Factor concentration:** Many different securities share substantial exposure to common risk factors. For example, a corporate bond portfolio may be diversified across issuers but remain highly sensitive to movements in the underlying yield curve or credit spreads.

The second form is less visible from portfolio weights alone. **Diversification across securities does not necessarily imply diversification across underlying risks.**

Factor-based models help identify such common exposures, while risk-contribution methods, introduced later in the guide, quantify their importance for overall portfolio risk.

### From diversification to downside risk

Portfolio volatility provides a useful measure of overall return uncertainty, and covariance explains how diversification affects this uncertainty. However, **volatility does not distinguish between favorable and unfavorable outcomes**.

Furthermore, covariance and correlation do not generally describe the full joint distribution of asset returns. Two portfolios with similar volatilities may have very different probabilities of extreme negative returns, particularly when return distributions exhibit heavy tails or nonlinear dependence.

The next chapter therefore introduces **Value-at-Risk and Expected Shortfall**, which focus explicitly on the downside of the portfolio return distribution.

::: {.exercise}
**4A. Portfolio diversification**

Two assets each have monthly volatility $2\%$. Their correlation is $0.5$, and the portfolio weights are $50\%/50\%$.

1. Calculate monthly portfolio volatility.
2. What would portfolio volatility be if correlation were $-1$?
3. Would zero correlation imply independence?

**4B. Dependence and concentration**

A portfolio contains 100 individual stocks from different companies, but most belong to the technology sector.

1. Is the portfolio necessarily well diversified?
2. Which risks may be reduced by holding many individual stocks?
3. Which risks could remain despite the large number of holdings?
4. What does the Volkswagen short squeeze illustrate about relying on historically stable relationships?

::: {.solution}
**4A.**

The portfolio variance is

$$
\begin{aligned}
\sigma_P^2
&=0.5^2(0.02)^2+0.5^2(0.02)^2\\
&\quad+2(0.5)(0.5)(0.5)(0.02)^2\\
&=0.0003.
\end{aligned}
$$

Therefore,

$$
\boxed{\sigma_P=1.732\%.}
$$

At correlation $-1$, the equal-weighted, equal-volatility exposures offset one another, giving $\sigma_P=0$.

Zero correlation does not generally imply independence.

**4B.**

1. No. The portfolio may be concentrated in common technology-sector risks.
2. Diversification may reduce company-specific, idiosyncratic risk.
3. Systematic equity-market risk and common sector exposures remain.
4. Historical price relationships can break down under exceptional market conditions, particularly when liquidity constraints and market positioning become important.
:::
:::

::: {.pitfalls}
- Adding individual asset volatilities instead of accounting for covariance.
- Treating correlation as a complete description of dependence.
- Assuming that historical dependence relationships remain stable during market stress.
- Confusing diversification across securities with diversification across risk factors.
- Assuming that a large number of holdings necessarily implies a well-diversified portfolio.
:::

::: {.reading}
- McNeil, Frey and Embrechts (2015), chapters on dependence and portfolio risk.
- Previous lectures on empirical return distributions and multivariate stylized facts.
- Allen, Haas, Nowak and Tengulov (2021), *Market Efficiency and Limits to Arbitrage: Evidence from the Volkswagen Short Squeeze*, Journal of Financial Economics.
::: -->
<!-- 
## 4 Portfolio Value-at-Risk and Expected Shortfall

::: {.goals}
- Define VaR and ES using the loss sign convention.
- Calculate normal VaR and ES and explain their relationship to volatility.
- Estimate VaR and ES from a small empirical loss sample, including fractional tail weights.
- Distinguish historical simulation, parametric and Monte Carlo loss modelling.
:::

::: {.keyidea}
**VaR identifies a threshold; ES measures the average severity of the worst outcomes.** Neither is the maximum possible loss, and both depend on the underlying loss model.
:::

### 4.1 Formal definitions

For loss $L$ and confidence level $\alpha$,

$$
\boxed{\operatorname{VaR}_\alpha(L)=\inf\{\ell:P(L\le\ell)\ge\alpha\}.}
$$

$$
\boxed{\operatorname{ES}_\alpha(L)
=\frac{1}{1-\alpha}\int_\alpha^1\operatorname{VaR}_u(L)\,du.}
$$

For a continuous distribution, ES is the mean loss beyond the VaR threshold. For distributions with probability masses, using $\mathbb E[L\mid L\ge\operatorname{VaR}_\alpha]$ is generally **incorrect**: ES may require only a fraction of observations at the threshold.

If $L\sim N(\mu_L,\sigma_L^2)$, with $z_\alpha=\Phi^{-1}(\alpha)$,

$$
\operatorname{VaR}_\alpha(L)=\mu_L+z_\alpha\sigma_L,
\qquad
\operatorname{ES}_\alpha(L)=\mu_L+\sigma_L\frac{\phi(z_\alpha)}{1-\alpha}.
$$

| Confidence level | $z_\alpha$ | Normal ES multiplier |
|---|---:|---:|
| 95% | 1.645 | 2.063 |
| 97.5% | 1.960 | 2.338 |
| 99% | 2.326 | 2.665 |

For zero-mean normal losses, ES at 97.5% ($2.338\sigma$) is close to VaR at 99% ($2.326\sigma$). This numerical similarity does **not** persist generally under heavy tails.

### 4.2 Three ways to construct a loss distribution

| Approach | Procedure | Central limitation |
|---|---|---|
| **Parametric** | Assume a distribution and estimate its parameters; often a linear/normal model | Distribution and valuation assumptions |
| **Historical simulation** | Apply observed past market changes to today's holdings and revalue | Limited historical scenarios; changing regimes |
| **Monte Carlo** | Simulate market changes under a stochastic model and revalue | Simulation, calibration and model uncertainty |

Historical simulation need not assume normality, but it is not automatically a correct forecast of tomorrow's distribution. Full revaluation can capture nonlinear payoffs; a linear historical approximation cannot.

For sorted historical losses $L_{(1)}\le\dots\le L_{(n)}$, the empirical quantile is $L_{(\lceil\alpha n\rceil)}$. Historical ES uses the top $(1-\alpha)n$ observations by **fractional weight** where needed; the total tail probability must be exactly $1-\alpha$.

::: {.example title="Historical VaR and ES with discrete observations"}
Ten monthly losses in EUR m are $-2.1,0.4,1.8,-0.9,3.6,-1.2,0.7,5.1,-0.3,2.4$.

Sorted: $-2.1,-1.2,-0.9,-0.3,0.4,0.7,1.8,2.4,3.6,5.1$.

At $\alpha=80\%$: $k=\lceil0.8(10)\rceil=8$; therefore $\operatorname{VaR}_{0.8}=\text{EUR }2.4\text{m}$. The worst 20% are the two largest observations, so $\operatorname{ES}_{0.8}=(3.6+5.1)/2=\boxed{\text{EUR }4.35\text{m}}$.
:::

::: {.example title="Fractional ES weighting"}
Four historical losses are $-30,-3,28,61$. At $\alpha=70\%$, $\operatorname{VaR}_{0.7}=28$. The worst $0.3\times4=1.2$ observations contain all of the largest loss 61 and $0.2$ of the second largest loss 28:

$$
\operatorname{ES}_{0.7}=\frac{61+0.2(28)}{1.2}=\boxed{55.5}.
$$

Averaging both losses at or above VaR would incorrectly average the worst 50%, rather than the worst 30%.
:::

::: {.exercise}
A one-month loss is normally distributed with expected loss EUR 0m and loss standard deviation EUR 2m. Compute one-month 99% VaR and 97.5% ES.

::: {.solution}
$\operatorname{VaR}_{0.99}=2(2.326)=\text{EUR }4.65\text{m}$; $\operatorname{ES}_{0.975}=2(2.338)=\text{EUR }4.68\text{m}$.
:::
:::

::: {.pitfalls}
- Calling VaR a maximum loss or treating 99% VaR as a guarantee.
- Applying return lower-tail quantiles without correcting the loss sign.
- Ignoring probability masses when calculating historical ES.
- Confusing a covariance *forecast* with a complete loss-distribution model.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), chapters on risk measures and market-risk estimation; Hull (2018), market-risk measurement.
::: -->

## 5 Credit defaults and coherent/convex risk measures

::: {.goals}
- Model a basic credit default loss using EAD, LGD and a default indicator.
- Calculate expected and unexpected default losses.
- Demonstrate why VaR can fail subadditivity even for independent credit exposures.
- State the axioms of coherent risk measures and the meaning of convexity.
:::

::: {.keyidea}
**Gaussian linear portfolio losses hide an important weakness of VaR.** Default losses are rare and discontinuous; they make it easy to see why an apparently reasonable quantile-based measure can penalize diversification.
:::

### 5.1 A simple default-loss model

For a fixed exposure at default $\mathrm{EAD}$, deterministic loss-given-default $\mathrm{LGD}$, and Bernoulli default indicator $D\sim\mathrm{Bernoulli}(p)$,

$$
\boxed{L=\mathrm{EAD}\cdot\mathrm{LGD}\cdot D.}
$$

Write $a=\mathrm{EAD}\cdot\mathrm{LGD}$. Then $\mathbb E[L]=ap$ and $\sigma_L=a\sqrt{p(1-p)}$. This is a **default-only credit loss**, not a complete mark-to-market bond-loss model; spread movements and migrations can matter before default (Unit 6).

### 5.2 The VaR diversification paradox

Consider two independent loans, each with loss EUR 1m if default occurs and $p=4\%$:

$$
P(L_i=0)=0.96,\qquad P(L_i=1)=0.04.
$$

At confidence level 95%, each loan has $\operatorname{VaR}_{0.95}(L_i)=0$. But for both loans, the probability of no default is $0.96^2=0.9216<0.95$, hence

$$
\boxed{\operatorname{VaR}_{0.95}(L_1+L_2)=1>0+0.}
$$

The loss distribution of the combined loans is:

| Combined loss (EUR m) | Probability |
|---|---:|
| 0 | 92.16% |
| 1 | 7.68% |
| 2 | 0.16% |

For each loan, $\operatorname{ES}_{0.95}(L_i)=0.04/0.05=0.8$. For the combination, take the 0.16% probability of loss 2 and 4.84% probability of loss 1 to fill exactly the worst 5%:

$$
\operatorname{ES}_{0.95}(L_1+L_2)=
\frac{0.0016(2)+0.0484(1)}{0.05}=\boxed{1.032\le1.6}.
$$

The example shows why it is insufficient to judge an aggregated portfolio only by the individual VaRs.

### 5.3 Axioms of coherent risk measures

For **loss** variables, a coherent monetary risk measure $\rho$ satisfies:

| Axiom | Formula | Meaning |
|---|---|---|
| Monotonicity | $L_1\le L_2\Rightarrow\rho(L_1)\le\rho(L_2)$ | A uniformly worse loss cannot be less risky |
| Cash/translation invariance | $\rho(L+c)=\rho(L)+c$ | Adding a certain loss adds the same amount of risk |
| Positive homogeneity | $\rho(aL)=a\rho(L)$, $a\ge0$ | Scaling a position scales risk proportionally |
| Subadditivity | $\rho(L_1+L_2)\le\rho(L_1)+\rho(L_2)$ | Combining positions does not create an artificial diversification penalty |

ES is coherent for integrable losses. VaR is generally **not** subadditive, as the example shows. Standard deviation is subadditive and positively homogeneous, but is **not** coherent as a monetary loss measure: adding a certain loss does not increase standard deviation, and monotonicity can fail.

### 5.4 Why convexity is a different statement

A convex risk measure satisfies monotonicity, cash invariance and

$$
\boxed{\rho(\theta L_1+(1-\theta)L_2)
\le\theta\rho(L_1)+(1-\theta)\rho(L_2),\quad 0\le\theta\le1.}
$$

A coherent measure is convex, but a convex measure need not be positively homogeneous. A familiar example is the **entropic risk measure** $\rho_\gamma(L)=\gamma^{-1}\log\mathbb E[e^{\gamma L}]$ ($\gamma>0$), for distributions where this expectation exists. For $L\sim N(\mu,\sigma^2)$, $\rho_\gamma(L)=\mu+\gamma\sigma^2/2$.

Do not confuse **convexity in the portfolio weights** with coherence as a **functional of losses**. Because $\Sigma$ is positive semidefinite, $\boldsymbol w^\top\Sigma\boldsymbol w$ is convex, and $\sqrt{\boldsymbol w^\top\Sigma\boldsymbol w}$ is a seminorm. Under a *linear Gaussian* loss model and confidence level above 50%, VaR is a mean-plus-volatility expression and is subadditive. The credit-default example shows that this property is not universal.

::: {.exercise}
Two independent loans have zero recovery, each has default probability 3% and loss EUR 2m in default. Determine the 95% VaR for each loan and for the combined position. Is VaR subadditive?

::: {.solution}
Each individual VaR is zero because $P(L_i=0)=0.97>0.95$. For both, $P(L_1+L_2=0)=0.97^2=0.9409<0.95$, so combined VaR is EUR 2m. Hence $2>0+0$: subadditivity fails.
:::
:::

::: {.pitfalls}
- Claiming that VaR is never subadditive; it is subadditive in many restricted models, including linear jointly normal losses at the usual upper-tail confidence levels.
- Confusing convexity of the covariance quadratic form with coherence of a monetary risk measure.
- Using $\mathbb E[L\mid L\ge\mathrm{VaR}]$ for discrete ES without fractional boundary weighting.
- Conflating a default event with a continuous credit-spread movement.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), coherent and convex risk measures; Artzner et al. (1999), *Coherent Measures of Risk*; Hull (2018), credit risk.
:::

## 6 From asset returns to risk-factor models: rates and credit spreads

::: {.goals}
- Explain why a factor model is useful even when portfolio-return covariance is known.
- Translate factor changes into portfolio P&L using sensitivities.
- Calculate bond duration, DV01, spread duration and elementary yield-curve scenario losses.
- Distinguish parallel yield shifts, key-rate movements, spread changes and defaults.
- Explain *factor immunization* as a targeted sensitivity objective ahead of Block 2.
:::

::: {.keyidea}
**Return models measure how assets co-move; risk-factor models explain the market drivers to which the positions are exposed.** This makes it possible to attribute—and ultimately neutralize—*selected* risks, not just reduce total volatility.
:::

### 6.1 From direct return models to common drivers

Instead of estimating the full covariance matrix of every security return, write

$$
\boldsymbol R=\boldsymbol\alpha+B\boldsymbol f+\boldsymbol\varepsilon,
\qquad
\Sigma_R=B\Sigma_fB^\top+\Sigma_\varepsilon,
$$

assuming $\boldsymbol f$ and $\boldsymbol\varepsilon$ are uncorrelated. Factors can be observed (equity indices, yields, FX, spreads) or statistical (principal components); not every statistical factor corresponds directly to a traded hedging instrument. Factor models can reduce dimensionality and make risks economically interpretable.

For general positions, particularly derivatives and bonds, model **value** as $V_t=v(t,\boldsymbol Z_t)$ for a vector of market-factor levels $\boldsymbol Z_t$. Set $\Delta\boldsymbol Z=\boldsymbol Z_{t+h}-\boldsymbol Z_t$. Ignoring passage-of-time/carry effects, a first-order approximation gives

$$
\boxed{\Delta V\approx\boldsymbol\delta^\top\Delta\boldsymbol Z,
\qquad \boldsymbol\delta=\nabla_{\boldsymbol Z}v.}
$$

A second-order approximation adds $\tfrac12\Delta\boldsymbol Z^\top\Gamma\Delta\boldsymbol Z$. Factor covariance then produces $\operatorname{Var}(\Delta V)\approx\boldsymbol\delta^\top\Sigma_Z\boldsymbol\delta$. **Factor units matter**: equity and FX log changes are dimensionless; yield changes are decimal rate changes (100 bp = 0.01).

### 6.2 Interest rates are a curve, not one number

Fixed-income prices depend on dated cash flows and the term structure of discount rates. Under a single yield-to-maturity $y$ with consistent annual compounding, a simplified bond price is

$$
P(y)=\sum_{i=1}^n\frac{CF_i}{(1+y)^{t_i}}.
$$

A yield-to-maturity is an internal rate of return for that bond's cash flows, **not** the same object as the zero-coupon yield curve used to discount each cash flow. A yield curve contains many maturities; its changes need not be parallel. The hedging block will use futures and swaps to control these exposures.

For a single-yield sensitivity, *modified duration* and *convexity* are

$$
D_{\mathrm{mod}}=-\frac1P\frac{\partial P}{\partial y},
\qquad C=\frac1P\frac{\partial^2P}{\partial y^2}.
$$

For a small yield change,

$$
\boxed{\frac{\Delta P}{P}\approx
-D_{\mathrm{mod}}\Delta y+\tfrac12C(\Delta y)^2.}
$$

**Dollar duration** $DD=PD_{\mathrm{mod}}$ is the positive magnitude of the rate sensitivity for a conventional long fixed-rate bond. **DV01** is $DD\times10^{-4}$, expressed in currency units per one basis point. The signed price change for a *rise* of one bp is approximately $-\mathrm{DV01}$.

### 6.3 Yield-curve risk and key-rate sensitivities

To distinguish nonparallel curve movements, take factor shocks $\Delta\boldsymbol y=(\Delta y_{2Y},\Delta y_{5Y},\Delta y_{10Y})^\top$. Let $\boldsymbol{DD}$ collect *positive* key-rate dollar-duration magnitudes using a specified bumping/interpolation convention:

$$
\boxed{\Delta P\approx-\boldsymbol{DD}^\top\Delta\boldsymbol y.}
$$

A parallel shift sets each key-rate change equal. A steepening or flattening changes different maturities differently. Level, slope and curvature can serve as alternative curve-factor representations. An aggregate DV01 cannot identify which part of the curve generates a given loss.

### 6.4 Credit spreads, spread duration and defaults

A useful **approximate** corporate-yield decomposition is

$$
y_{\mathrm{corp}}\approx y_{\mathrm{benchmark}}+s.
$$

Changes in benchmark yields and credit spreads are different risk factors. Under a more general pricing model, define positive dollar rate and spread durations separately:

$$
\boxed{\Delta P\approx-DD_r\Delta r-DD_s\Delta s.}
$$

A bond can lose value when its spread widens **without defaulting**. Its spread incorporates expected credit losses, compensation for bearing credit risk, liquidity and other market effects. Default losses, modelled with discrete indicators in Unit 5, are related but distinct. A government-bond future primarily targets the government/risk-free curve component, not the issuer's credit spread.

::: {.example title="Rates and spreads in a corporate bond"}
A corporate-bond sleeve has value EUR 10m, rate duration 6 and spread duration 5.5. The benchmark yield rises 50 bp and credit spread widens 30 bp:

$$
\Delta P\approx-10(6)(0.005)-10(5.5)(0.003)
=-0.300-0.165=\boxed{-\text{EUR }0.465\text{m}}.
$$

Approximately EUR 300,000 of loss is attributable to the rate shock and EUR 165,000 to spread widening, ignoring convexity, carry and default. The factor decomposition tells us what a *rates-only* hedge could and could not remove.
:::

::: {.example title="A US Treasury held by a EUR investor"}
A EUR investor holds US Treasuries worth EUR 10m with duration 6. Over one month, USD yields rise 50 bp and the USD weakens 2% against EUR. First-order EUR P&L is

$$
\Delta V\approx-6(10)(0.005)+10(-0.02)
=\boxed{-\text{EUR }0.50\text{m}}.
$$

The US-yield and EUR/USD exposures are distinct even though they belong to one security. The exact EUR return also contains an interaction between local-asset and FX returns.
:::

### 6.5 Factor immunization: the bridge to hedging

Suppose a portfolio has sensitivities $\boldsymbol\delta_P$ and hedge instruments have sensitivity columns collected in $H$. With signed hedge positions $\boldsymbol h$, the residual exposure is

$$
\boldsymbol\delta_{\mathrm{res}}=\boldsymbol\delta_P+H\boldsymbol h.
$$

To neutralize selected factors, use a selection matrix $A$ and target

$$
\boxed{A(\boldsymbol\delta_P+H\boldsymbol h)=\boldsymbol0.}
$$

This is **first-order factor immunization**: it makes the portfolio locally insensitive to specified shocks. It need not minimize total portfolio risk. A factor that partly offsets another exposure can have a negative risk contribution; eliminating it may even increase portfolio volatility. Block 2 distinguishes exact sensitivity matching, cross-hedging and minimum-variance hedging, with basis risk and costs.

::: {.exercise}
**6A.** A EUR 20m government-bond portfolio has modified duration 7. Compute its DV01 and first-order P&L if yields increase 40 bp.

**6B.** A EUR 5m corporate bond has rate duration 4, spread duration 3.5. The benchmark yield falls 20 bp while the spread widens 60 bp. Compute the first-order rate and spread P&L separately and the total.

::: {.solution}
**6A.** $\mathrm{DV01}=20{,}000{,}000(7)(0.0001)=\text{EUR }14{,}000/\mathrm{bp}$. $\Delta P\approx-20(7)(0.004)=-\text{EUR }0.56\text{m}$.

**6B.** Rate component $-5(4)(-0.002)=+\text{EUR }0.040\text{m}$; spread component $-5(3.5)(0.006)=-\text{EUR }0.105\text{m}$. Total $-\text{EUR }0.065\text{m}$.
:::
:::

::: {.pitfalls}
- Equating a bond's yield-to-maturity with a full discount curve.
- Forgetting the unit conversion: 1 bp is 0.0001 in decimal yield units.
- Assuming one aggregate DV01 immunizes against every yield-curve movement.
- Treating credit-spread widening as identical to actual default.
- Assuming that neutralizing one factor necessarily lowers total risk.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), risk-factor mapping; Hull (2018), market and credit risk; Hull (2022), bond duration and fixed-income hedging chapters (anticipation of Block 2).
:::

## 7 Risk contributions, attribution and the handover to hedging

::: {.goals}
- Distinguish capital weights, marginal risk and component risk.
- Apply Euler's theorem to portfolio volatility and Gaussian VaR/ES.
- Explain how risk attribution can be performed by asset or by risk factor.
- Distinguish a factor's risk contribution from the desirability of immunizing it.
:::

::: {.keyidea}
**Capital allocation tells us where the money is; risk attribution tells us where total risk comes from.** This is essential for choosing *which* risk to manage—but risk contribution alone does not determine what should be hedged.
:::

### 7.1 Euler decomposition

For a differentiable positively homogeneous risk functional $\rho(\boldsymbol x)$ of degree one, Euler's theorem gives

$$
\boxed{\rho(\boldsymbol x)=\sum_i x_i\frac{\partial\rho}{\partial x_i}.}
$$

The derivative $\partial\rho/\partial x_i$ is the **marginal risk contribution** (per additional unit of position $i$). The **component contribution** is

$$
\boxed{RC_i=x_i\frac{\partial\rho}{\partial x_i},\qquad\sum_iRC_i=\rho.}
$$

Differentiability matters: credit default portfolios, VaR at mass points and some finite-scenario ES calculations can have nonsmooth points. An Euler decomposition then needs suitable care or conventions.

### 7.2 Volatility contributions

For exposures $\boldsymbol x$ and a covariance matrix $\Sigma$ compatible with their units,

$$
\sigma_P=\sqrt{\boldsymbol x^\top\Sigma\boldsymbol x},
\qquad
\boxed{RC_i^{\sigma}=\frac{x_i(\Sigma\boldsymbol x)_i}{\sigma_P}.}
$$

The contributions sum to portfolio volatility, and **individual contributions can be negative** if an exposure offsets the portfolio's other risks. Under a zero-mean normal *monetary loss* model, VaR and ES contributions are the same volatility contributions multiplied by their respective normal tail multipliers.

::: {.example title="The EUR 60m / EUR 40m portfolio"}
Recall asset return volatilities $20\%$ and $10\%$, and correlation $0.3$:

$$
\Sigma=\begin{pmatrix}0.04&0.006\\0.006&0.01\end{pmatrix},
\quad \boldsymbol x=\begin{pmatrix}60\\40\end{pmatrix},
\quad \sigma_P=\sqrt{188.8}=13.74\;\text{EUR m}.
$$

$$
\Sigma\boldsymbol x=\begin{pmatrix}2.64\\0.76\end{pmatrix},
\quad RC_1=\frac{60(2.64)}{13.74}=11.53,
\quad RC_2=\frac{40(0.76)}{13.74}=2.21.
$$

The EUR 60m asset supplies approximately **84% of total volatility** even though it accounts for only 60% of capital. The sum $11.53+2.21\approx13.74$ checks the allocation. In this case, the percentages also describe the normal zero-mean VaR/ES allocation.
:::

### 7.3 Contributions to ES and the factor perspective

For a linear portfolio loss $L=\sum_iL_i$, and a continuous distribution where the needed derivatives exist, the component ES contributions can be written as the expected position losses in the portfolio's tail:

$$
RC_i^{ES}=\mathbb E[L_i\mid L\ge\operatorname{VaR}_\alpha(L)].
$$

For empirical losses and discrete distributions, use **the same fractional tail weights** for every component as for the total ES. The allocations then add to total ES. In Unit 4's four-observation example, if the largest loss 61 comprises position losses $(63,-2)$ and the next-largest 28 comprises $(18,10)$, the 70% ES contributions are

$$
RC_A^{ES}=\frac{63+0.2(18)}{1.2}=55.5,\qquad
RC_B^{ES}=\frac{-2+0.2(10)}{1.2}=0.
$$

Now replace asset exposures by **factor sensitivities** $\boldsymbol\delta$ and asset covariance by factor-change covariance $\Sigma_Z$:

$$
\sigma_{\Delta V}=\sqrt{\boldsymbol\delta^\top\Sigma_Z\boldsymbol\delta},
\quad
RC_j^{\sigma}=\frac{\delta_j(\Sigma_Z\boldsymbol\delta)_j}{\sigma_{\Delta V}}.
$$

This can identify contributions from equity, EUR and USD rates, FX and credit spreads, including negative contributions from diversifying exposures.

### 7.4 The conceptual bridge to Block 2

Risk attribution can suggest **where** total volatility arises. Factor immunization asks a different question: **which sensitivity should be constrained to a target?** A pension portfolio may choose to reduce interest-rate mismatch against liabilities even when the interest-rate component contributes little—or negatively—to asset-only volatility.

Block 2 begins with a EUR 100m multi-asset portfolio and uses the factor exposures developed here. It then constructs rate, FX and equity hedges; compares their effects on VaR and ES; and examines residual credit, single-name, basis and liquidity risks. The distinction between (i) *neutralizing an exposure* and (ii) *minimizing an aggregate risk measure* is central.

::: {.exercise}
For the EUR 60m / EUR 40m portfolio, keep volatilities 20% and 10% but change correlation to $-0.2$. Compute portfolio volatility and both Euler volatility contributions.

::: {.solution}
$\operatorname{Cov}(R_1,R_2)=-0.2(0.2)(0.1)=-0.004$. Then

$$
\Sigma\boldsymbol x=
\begin{pmatrix}0.04(60)-0.004(40)\\-0.004(60)+0.01(40)\end{pmatrix}
=\begin{pmatrix}2.24\\0.16\end{pmatrix}.
$$

$$
\sigma_P=\sqrt{60(2.24)+40(0.16)}=\sqrt{140.8}=11.87\ \text{EUR m}.
$$

$RC_1=60(2.24)/11.87=11.33$ (95.5%); $RC_2=40(0.16)/11.87=0.54$ (4.5%). Despite a EUR 4m stand-alone volatility, asset 2 contributes only about EUR 0.54m to total volatility.
:::
:::

::: {.pitfalls}
- Treating portfolio weights as risk shares.
- Summing marginal contributions instead of **component** contributions.
- Assuming every component risk contribution must be positive.
- Inferring that an exposure with a small contribution should always be hedged away.
:::

::: {.reading}
McNeil, Frey and Embrechts (2015), chapters on risk aggregation and allocation; Hull (2018), portfolio risk management.
:::

## Summary and formula sheet

| Concept | Formula / rule |
|---|---|
| Expected / unexpected return | $R=\mathbb E[R]+(R-\mathbb E[R])$ |
| Loss convention | $L=-\Delta V=-V_tR$ (simple buy-and-hold, ignoring cash flows) |
| GBM log returns | $\log(S_{t+h}/S_t)\sim N((\mu-\tfrac12\sigma^2)h,\sigma^2h)$ |
| Portfolio variance | $\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w$ |
| Multivariate EWMA | $\Sigma_{t+1|t}=\lambda\Sigma_{t|t-1}+(1-\lambda)\varepsilon_t\varepsilon_t^\top$ |
| Square-root scaling | $\sigma_h=\sigma_1\sqrt h$ under appropriate additive-increment assumptions |
| VaR | $\operatorname{VaR}_\alpha(L)=\inf\{\ell:F_L(\ell)\ge\alpha\}$ |
| ES | $(1-\alpha)^{-1}\int_\alpha^1\operatorname{VaR}_u(L)du$ |
| Normal VaR / ES | $\mu_L+z_\alpha\sigma_L$ / $\mu_L+\sigma_L\phi(z_\alpha)/(1-\alpha)$ |
| Basic default loss | $L=\mathrm{EAD}\times\mathrm{LGD}\times D$ |
| Coherence | Monotonicity; cash invariance; homogeneity; subadditivity |
| Convexity | $\rho(\theta L_1+(1-\theta)L_2)\le\theta\rho(L_1)+(1-\theta)\rho(L_2)$ |
| Factor valuation | $\Delta V\approx\boldsymbol\delta^\top\Delta\boldsymbol Z$ |
| Rate sensitivity | $\Delta P\approx-PD_{\mathrm{mod}}\Delta y$; $\mathrm{DV01}=PD_{\mathrm{mod}}10^{-4}$ |
| Rates and spreads | $\Delta P\approx-DD_r\Delta r-DD_s\Delta s$ |
| Factor immunization | $A(\boldsymbol\delta_P+H\boldsymbol h)=0$ |
| Euler contributions | $RC_i=x_i\partial\rho/\partial x_i$, $\sum_iRC_i=\rho$ |
| Volatility contribution | $RC_i=x_i(\Sigma\boldsymbol x)_i/\sigma_P$ |

**Typical examination tasks:** distinguish expected/unexpected returns and losses; calculate portfolio volatility from covariance; interpret GBM and volatility scaling; use a given conditional covariance update; compute normal and historical VaR/ES; model a simple Bernoulli default loss; exhibit a VaR subadditivity failure; compute DV01, rate/spread scenario P&L and factor exposures; derive Euler risk contributions for a small portfolio. No programming or stochastic-calculus derivations are required.

## Literature {.nobreak}

- McNeil, A. J., Frey, R., and Embrechts, P. (2015). *Quantitative Risk Management: Concepts, Techniques and Tools*, revised edition. Princeton University Press.
- Hull, J. C. (2018). *Risk Management and Financial Institutions*, 5th edition. Wiley.
- Hull, J. C. (2022). *Options, Futures, and Other Derivatives*, 11th edition. Pearson. (Preparation for Block 2.)
- Markowitz, H. (1952). “Portfolio Selection.” *Journal of Finance*.
- Roy, A. D. (1952). “Safety First and the Holding of Assets.” *Econometrica*.
- Artzner, P., Delbaen, F., Eber, J.-M., and Heath, D. (1999). “Coherent Measures of Risk.” *Mathematical Finance*.

