---
title: "Quantitative Risk Measurement"
subtitle: "Guide 1 — Quantitative Risk Measurement"
course: "Quantitative Risk Management and Derivative Pricing"
lang: en
format:
  html:
    toc: true
    toc-depth: 2
    number-sections: false
---

# Introduction

Financial institutions and investors face many forms of uncertainty. Asset prices fluctuate, interest rates and exchange rates change, borrowers may default, and financial positions may become difficult to sell. These developments affect investment values and the ability of institutions to meet their obligations.

**Quantitative risk management** uses financial data, probability models and information about portfolio exposures to assess uncertain outcomes. Its purpose is not to eliminate uncertainty, but to identify sources of risk, describe how they interact and quantify their implications for a portfolio.

This guide focuses on **quantitative market and portfolio risk measurement**, with credit defaults providing an important example of asymmetric losses. Chapter 1 introduces financial risks and the development of risk management. Chapters 2 and 3 connect historical returns to statistical and multivariate models. Chapter 4 develops portfolio dependence, diversification and concentration. Chapter 5 moves from volatility to Value-at-Risk (VaR), coherent risk measures and Expected Shortfall (ES). Chapter 6 concludes with asset- and factor-based risk attribution.

The guide builds on earlier lectures in mathematical finance and financial time-series analysis. **Guide 2 — Hedging** develops risk-factor sensitivities, interest-rate and credit-spread exposures, immunization and hedging strategies. Thus, Guide 1 focuses on **measuring risk and identifying its sources**, while Guide 2 considers how selected exposures can be managed.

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
| **Market** | The EUR value of a USD bond declines as USD depreciates | Central: joint returns, VaR, ES and risk attribution |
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

# 4 Portfolio Returns, Dependence and Diversification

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

## 4.1 Portfolio allocation and diversification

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

## 4.2 Correlation versus dependence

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

## 4.3 Diversification and concentration risk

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

### Concentration risk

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

---

# 5 From Volatility to Tail Risk Measures

::: {.goals}
- Understand why volatility alone may be insufficient to describe financial risk.
- Model credit default losses using EAD, LGD and default probabilities.
- Define and calculate Value-at-Risk (VaR).
- Explain the limitations of VaR, particularly its treatment of extreme losses and diversification.
- Understand the axioms of coherent risk measures and the concept of convexity.
- Define Expected Shortfall (ES) and explain its advantages over VaR.
- Distinguish parametric, historical and simulation-based risk estimation.
:::

::: {.keyidea}
**Volatility measures dispersion, not specifically downside risk.** For asymmetric distributions, such as those arising from credit defaults, we need risk measures that focus on adverse outcomes. Value-at-Risk provides a loss threshold, but can ignore the severity of extreme losses and violate subadditivity. Expected Shortfall addresses both limitations.
:::

## 5.1 Why volatility is not enough: credit default risk

Portfolio volatility provides a natural measure of return uncertainty. However, it treats positive and negative deviations from expected returns symmetrically.

This limitation becomes particularly apparent for **credit default risk**, where losses are typically infrequent but potentially large.

Consider a loan with exposure at default $\mathrm{EAD}$, loss given default $\mathrm{LGD}$, and default probability $p$ over a specified horizon. Its default loss can be modelled as

$$
\boxed{
L=\mathrm{EAD}\cdot\mathrm{LGD}\cdot D,
\qquad D\sim\mathrm{Bernoulli}(p),
}
$$

where $D=1$ indicates default and $D=0$ indicates survival.

Writing $a=\mathrm{EAD}\cdot\mathrm{LGD}$, the expected loss and standard deviation are

$$
\boxed{
\mathrm{EL}=\mathbb E[L]=ap,
\qquad
\sigma_L=a\sqrt{p(1-p)}.
}
$$

As with financial returns, we can distinguish **expected and unexpected losses**:

$$
\boxed{
L=\underbrace{ap}_{\text{Expected loss}}
+\underbrace{a(D-p)}_{\text{Unexpected loss}}.
}
$$

The expected loss represents the average loss implied by the default model. The unexpected loss is the deviation from this expectation and may be positive or negative.

::: {.example title="An asymmetric credit loss"}
Consider a loan with a default probability of 4% and zero recovery. Expressing losses relative to the exposure,

$$
L=
\begin{cases}
0, & \text{with probability }96\%,\\
100\%, & \text{with probability }4\%.
\end{cases}
$$

The expected loss and standard deviation are

$$
\mathbb E[L]=4\%,
\qquad
\sigma_L=\sqrt{0.04(0.96)}\approx19.6\%.
$$

The standard deviation measures the dispersion of losses, but does not directly describe their asymmetry or the severity of a default event.

A risk measure focusing specifically on adverse outcomes would therefore be useful.
:::

This simple model captures **default losses only**. Changes in credit spreads, credit ratings and recovery expectations can affect the market value of a bond even without an actual default.

## 5.2 Value-at-Risk

**Value-at-Risk (VaR)** measures a loss threshold associated with a specified confidence level and risk horizon.

For a loss variable $L$, its VaR at confidence level $\alpha$ is the corresponding quantile:

$$
\boxed{
\operatorname{VaR}_\alpha(L)
=\inf\{\ell:P(L\le\ell)\ge\alpha\}.
}
$$

For example, a 95% VaR of 10% means that losses exceeding 10% occur with probability at most 5% under the assumed model.

For portfolio risk measurement, we generally work with **relative returns**. Defining the relative loss as $L=-R_P$, VaR can be obtained directly from the lower tail of the portfolio return distribution:

$$
\boxed{
\operatorname{VaR}_\alpha(R_P)
=-F_{R_P}^{-1}(1-\alpha),
}
$$

for a continuous return distribution, where $F_{R_P}^{-1}$ denotes the return quantile function.

A positive VaR indicates a potential negative return, while a negative VaR is possible if even the lower-tail return quantile is positive.

### VaR under normally distributed returns

For the familiar benchmark

$$
R_P\sim N(\mu_P,\sigma_P^2),
$$

we obtain

$$
\boxed{
\operatorname{VaR}_\alpha
=-\mu_P+z_\alpha\sigma_P,
}
$$

where $z_\alpha$ is the $\alpha$-quantile of the standard normal distribution.

At 95% confidence, $z_{0.95}\approx1.645$.

::: {.example title="Normal portfolio VaR"}
A portfolio has an expected monthly return of 0.5% and monthly volatility of 4%.

Assuming normally distributed returns, its 95% monthly VaR is

$$
\begin{aligned}
\operatorname{VaR}_{0.95}
&=-0.5\%+1.645(4\%)\\
&=\boxed{6.08\%}.
\end{aligned}
$$

Under this model, the probability of losing more than approximately 6.08% over one month is 5%.
:::

VaR provides a direct interpretation of **downside risk** and can be applied to return distributions that are not symmetric or normally distributed.

However, a quantile describes only one point of the distribution. It does not indicate how severe losses beyond that point may become.

## 5.3 The limitations of Value-at-Risk

VaR has two important limitations:

- **Tail severity:** VaR does not measure how large losses may become beyond the selected quantile.
- **Diversification:** VaR is not generally subadditive and may assign a higher risk to a combined portfolio than the sum of its individual risks.

The credit-default model makes both limitations particularly transparent.

::: {.example title="The VaR diversification paradox"}
Consider two independent loans, each with a default probability of 4% and zero recovery. Each loan represents 50% of the total credit portfolio.

Let $D_1$ and $D_2$ denote their default indicators. The relative portfolio loss is

$$
L=\frac12D_1+\frac12D_2.
$$

Its distribution is

| Portfolio loss | Probability |
|---|---:|
| 0% | 92.16% |
| 50% | 7.68% |
| 100% | 0.16% |

For each individual loan contribution, the probability of no loss is 96%. Hence,

$$
\operatorname{VaR}_{0.95}\left(\frac12D_i\right)=0.
$$

For the combined portfolio, however, the probability of no default is

$$
P(D_1=0,D_2=0)=0.96^2=0.9216<0.95.
$$

Therefore,

$$
\boxed{
\operatorname{VaR}_{0.95}(L)=50\%>0+0.
}
$$

Although the defaults are independent, the VaR of the combined portfolio exceeds the sum of the individual VaRs.

**VaR therefore violates subadditivity.**

Moreover, VaR remains unchanged when the severity of outcomes beyond its threshold increases, provided the relevant quantile remains unchanged. It does not describe the severity of losses beyond that threshold.
:::

This raises a fundamental question:

**What mathematical properties should a risk measure satisfy to provide a sensible assessment of portfolio risk and diversification?**

## 5.4 Coherent and convex risk measures

Artzner and coauthors (1999) introduced the concept of **coherent risk measures**, specifying four desirable properties.

For loss variables $L$, a coherent risk measure $\rho$ satisfies:

| Axiom | Mathematical property | Interpretation |
|---|---|---|
| **Monotonicity** | $L_1\le L_2\Rightarrow\rho(L_1)\le\rho(L_2)$ | A uniformly larger loss cannot have lower measured risk. |
| **Translation invariance** | $\rho(L+c)=\rho(L)+c$ | Adding a certain loss increases risk by the same amount. |
| **Positive homogeneity** | $\rho(aL)=a\rho(L)$, $a\ge0$ | Scaling an exposure scales measured risk proportionally. |
| **Subadditivity** | $\rho(L_1+L_2)\le\rho(L_1)+\rho(L_2)$ | Combining positions does not create an artificial diversification penalty. |

These axioms apply equally to relative losses when all quantities are expressed consistently in the same return units.

The credit-default example demonstrates that **VaR is not generally coherent**, because it can violate subadditivity.

Volatility is positively homogeneous and subadditive, but is not coherent as a loss-based risk measure: adding a certain loss does not change volatility, and monotonicity does not generally hold.

### Convexity and portfolio optimization

A risk measure is **convex** if

$$
\boxed{
\rho\bigl(\theta L_1+(1-\theta)L_2\bigr)
\le
\theta\rho(L_1)+(1-\theta)\rho(L_2),
\qquad 0\le\theta\le1.
}
$$

Convexity expresses the principle that diversification should not increase measured risk beyond the weighted average of the individual risks.

Every coherent risk measure is convex, although a convex risk measure need not be positively homogeneous.

**Convexity is particularly important for portfolio optimization (risk minimization):** every local minimum of a convex objective over a convex feasible set is a global minimum. A unique optimum is guaranteed under strict convexity, but not convexity alone.

Furthermore, convex functions admit **subgradients** at interior points of their domains, extending ordinary derivatives to nonsmooth objectives. Together with positive homogeneity, this provides a foundation for generalized risk contributions, discussed in Chapter 6.

VaR is not generally convex, whereas Expected Shortfall is both coherent and convex, making it particularly suitable for portfolio optimization.


## 5.5 Expected Shortfall

The limitations of VaR motivate **Expected Shortfall (ES)**, also known as Conditional Value-at-Risk (CVaR).

While VaR identifies a loss threshold, ES measures the **average loss in the worst $1-\alpha$ fraction of outcomes**.

For a continuous loss distribution,

$$
\boxed{
\operatorname{ES}_\alpha(L)
=\mathbb E[L\mid L\ge\operatorname{VaR}_\alpha(L)].
}
$$

For general distributions, including discrete credit losses, the appropriate definition averages the upper quantiles:

$$
\boxed{
\operatorname{ES}_\alpha(L)
=\frac{1}{1-\alpha}
\int_\alpha^1\operatorname{VaR}_u(L)\,du.
}
$$

This definition correctly handles probability mass at the VaR threshold.

**Expected Shortfall is a coherent risk measure** for integrable losses. In particular, it satisfies subadditivity and is therefore consistent with the diversification principle.

### ES under normally distributed returns

For

$$
R_P\sim N(\mu_P,\sigma_P^2),
$$

the relative Expected Shortfall is

$$
\boxed{
\operatorname{ES}_\alpha
=-\mu_P+
\sigma_P\frac{\phi(z_\alpha)}{1-\alpha},
}
$$

where $\phi$ denotes the standard normal probability density.

At 95% confidence,

$$
\frac{\phi(z_{0.95})}{0.05}\approx2.063.
$$

Thus,

$$
\operatorname{ES}_{0.95}
=-\mu_P+2.063\sigma_P.
$$

Compared with VaR, ES places greater emphasis on the severity of adverse outcomes.

::: {.example title="Revisiting the two-loan portfolio"}
Recall the two independent loans with default probability 4% and portfolio weights of 50% each.

For either individual loan contribution,

$$
\operatorname{ES}_{0.95}\left(\frac12D_i\right)
=\frac{0.04(0.5)}{0.05}
=\boxed{40\%}.
$$

For the combined portfolio, the worst 5% consists of all outcomes with a 100% loss (probability 0.16%) and 4.84 percentage points of the outcomes with a 50% loss.

Therefore,

$$
\begin{aligned}
\operatorname{ES}_{0.95}(L)
&=\frac{0.0016(1)+0.0484(0.5)}{0.05}\\
&=\boxed{51.6\%}.
\end{aligned}
$$

Consequently,

$$
\boxed{
\operatorname{ES}_{0.95}(L)
=51.6\%\le40\%+40\%.
}
$$

**Expected Shortfall respects subadditivity**, unlike VaR in this example. It also accounts for the severity of the worst loss outcomes.
:::

## 5.6 Estimating VaR and Expected Shortfall

Once a model for the portfolio return distribution has been established, VaR and ES can be estimated in several ways.

| Approach | Principle | Main limitation |
|---|---|---|
| **Parametric** | Assume a distribution, such as normal or Student-$t$, and estimate its parameters. | Results depend on the assumed distribution. |
| **Historical simulation** | Apply historical return scenarios to the current portfolio. | Assumes historical observations are informative about future outcomes. |
| **Monte Carlo simulation** | Generate scenarios from an estimated stochastic model. | Results depend on model assumptions and simulation accuracy. |

For a set of $N$ simulated or historical relative losses, sort the observations from largest to smallest:

$$
L_{[1]}\ge L_{[2]}\ge\cdots\ge L_{[N]}.
$$

The empirical VaR is the appropriate loss quantile, while ES averages the worst $1-\alpha$ fraction of observations, using fractional weights at the boundary when necessary.

The choice of method depends on the available data, the portfolio instruments and the modelling assumptions. In particular, **none of these methods eliminates model risk**.

The *quest for invariance* remains relevant: historical observations and estimated stochastic models are useful only to the extent that their statistical properties provide a reasonable description of future uncertainty.

::: {.exercise}
**5A. Default risk and VaR**

Two independent loans each represent 50% of a credit portfolio, have default probability 3% and zero recovery.

1. Calculate the expected relative portfolio loss.
2. Determine the 95% VaR of each individual loan contribution.
3. Determine the 95% VaR of the combined portfolio.
4. Is VaR subadditive?

**5B. Normal VaR and ES**

A portfolio has an expected monthly return of 0.5% and monthly volatility of 3%.

Calculate the 95% monthly VaR and ES under a normal return model, using $z_{0.95}=1.645$ and $\phi(z_{0.95})/0.05=2.063$.

**5C. Coherence**

Explain why standard deviation is not coherent as a loss-based risk measure, even though it satisfies subadditivity.

::: {.solution}
**5A.**

The relative portfolio loss is

$$
L=0.5D_1+0.5D_2.
$$

Expected loss:

$$
\mathbb E[L]=0.5(0.03)+0.5(0.03)=\boxed{3\%}.
$$

The 95% VaR of each individual contribution is zero because the probability of no default is 97%.

For the combined portfolio,

$$
P(L=0)=0.97^2=0.9409<0.95.
$$

Therefore,

$$
\boxed{
\operatorname{VaR}_{0.95}(L)=50\%>0+0.
}
$$

VaR violates subadditivity.

**5B.**

Normal VaR:

$$
\operatorname{VaR}_{0.95}
=-0.5\%+1.645(3\%)
=\boxed{4.435\%}.
$$

Normal ES:

$$
\operatorname{ES}_{0.95}
=-0.5\%+2.063(3\%)
=\boxed{5.689\%}.
$$

**5C.**

Standard deviation is unchanged when a certain loss is added:

$$
\sigma(L+c)=\sigma(L).
$$

It therefore fails translation invariance. It can also fail monotonicity because a uniformly larger loss need not have greater dispersion.

Consequently, standard deviation is not a coherent loss-based risk measure.
:::
:::

::: {.pitfalls}
- Treating volatility as a measure of downside risk rather than overall dispersion.
- Confusing expected credit loss with unexpected loss.
- Interpreting VaR as the maximum possible loss.
- Assuming that VaR is always non-subadditive; its properties depend on the distributional assumptions.
- Calculating ES for discrete distributions without accounting for probability mass at the VaR threshold.
- Confusing convexity of portfolio variance with coherence of a risk measure.
- Assuming that historical simulation or Monte Carlo simulation eliminates model risk.
:::

::: {.reading}
- McNeil, Frey and Embrechts (2015), chapters on risk measures, aggregation and credit risk.
- Artzner, Delbaen, Eber and Heath (1999), *Coherent Measures of Risk*.
- Hull (2018), market and credit risk.
:::

---

# 6 Risk Contributions and Attribution

::: {.goals}
- Distinguish portfolio weights, marginal risk and component risk contributions.
- Apply Euler's theorem to allocate portfolio volatility across individual positions.
- Understand how risk contributions extend to VaR and Expected Shortfall.
- Attribute portfolio risk to assets or underlying risk factors.
- Recognize the distinction between identifying risk contributions and deciding which exposures to hedge.
:::

::: {.keyidea}
**Capital allocation tells us where the money is; risk attribution tells us where portfolio risk comes from.** Risk contributions identify the positions and factors driving total portfolio risk, including exposures that reduce risk through diversification.
:::

## 6.1 Euler decomposition of portfolio risk

Consider a portfolio with positions or exposures $\boldsymbol x$ and a risk measure $\rho(\boldsymbol x)$.

The **marginal risk contribution** of position $i$ measures how total portfolio risk changes when that position is increased slightly:

$$
\boxed{
MRC_i=\frac{\partial\rho}{\partial x_i}.
}
$$

The **component risk contribution** accounts for the size of the position:

$$
\boxed{
RC_i=x_i\frac{\partial\rho}{\partial x_i}.
}
$$

For a differentiable risk measure that is **positively homogeneous of degree one**, Euler's theorem gives

$$
\boxed{
\rho(\boldsymbol x)
=\sum_i x_i\frac{\partial\rho}{\partial x_i}
=\sum_i RC_i.
}
$$

Thus, total portfolio risk can be allocated exactly across its components.

Positive homogeneity is essential: scaling all positions by a common factor scales total risk by the same factor. Portfolio volatility, and VaR and ES for linear portfolio losses, have this property.

For convex, positively homogeneous risk functions that are not differentiable, a similar allocation can be constructed using **subgradients**, as discussed in Chapter 5. This is particularly relevant for empirical Expected Shortfall and discrete loss distributions.

## 6.2 Contributions to portfolio volatility

Consider the portfolio volatility

$$
\sigma_P=\sqrt{\boldsymbol x^\top\Sigma\boldsymbol x},
$$

where $\boldsymbol x$ contains portfolio exposures and $\Sigma$ is the corresponding covariance matrix.

Differentiating with respect to the individual exposures gives

$$
\frac{\partial\sigma_P}{\partial x_i}
=\frac{(\Sigma\boldsymbol x)_i}{\sigma_P}.
$$

The component risk contributions are therefore

$$
\boxed{
RC_i^\sigma
=\frac{x_i(\Sigma\boldsymbol x)_i}{\sigma_P},
\qquad
\sum_iRC_i^\sigma=\sigma_P.
}
$$

An important consequence is that **risk contributions need not be positive**. A position that offsets other portfolio exposures may have a negative contribution, even though its own return is volatile.

::: {.example title="Risk contributions in a two-asset portfolio"}

Consider the portfolio from Chapter 4, with EUR 60m invested in an asset with volatility 20% and EUR 40m in an asset with volatility 10%. Their correlation is $0.3$.

The covariance matrix and exposures are

$$
\Sigma=
\begin{pmatrix}
0.04 & 0.006\\
0.006 & 0.01
\end{pmatrix},
\qquad
\boldsymbol x=
\begin{pmatrix}
60\\40
\end{pmatrix}.
$$

Portfolio volatility in monetary units is

$$
\sigma_P
=\sqrt{\boldsymbol x^\top\Sigma\boldsymbol x}
=\sqrt{188.8}
=\boxed{13.74\ \text{EUR m}}.
$$

Since

$$
\Sigma\boldsymbol x
=
\begin{pmatrix}
2.64\\0.76
\end{pmatrix},
$$

the component contributions are

$$
\begin{aligned}
RC_1^\sigma&=\frac{60(2.64)}{13.74}=11.53\ \text{EUR m},\\
RC_2^\sigma&=\frac{40(0.76)}{13.74}=2.21\ \text{EUR m}.
\end{aligned}
$$

The contributions add to total portfolio volatility:

$$
11.53+2.21\approx13.74\ \text{EUR m}.
$$

Although the first asset accounts for only **60% of portfolio capital**, it contributes approximately **84% of portfolio volatility**.

This illustrates why portfolio weights alone provide an incomplete picture of risk concentration.

:::

## 6.3 Contributions to VaR and Expected Shortfall

The same principle extends to other positively homogeneous risk measures.

For a linear portfolio with normally distributed losses,

$$
L_P\sim N(\mu_L,\sigma_P^2),
$$

VaR and ES have the form

$$
\operatorname{VaR}_\alpha
=\mu_L+z_\alpha\sigma_P,
$$

$$
\operatorname{ES}_\alpha
=\mu_L+
\frac{\phi(z_\alpha)}{1-\alpha}\sigma_P.
$$

Their component risk contributions therefore combine the contributions to expected loss with the corresponding volatility contributions.

For example, writing the portfolio loss as $L_P=\sum_i x_iL_i$,

$$
\boxed{
RC_i^{VaR}
=x_i\mu_{L_i}+z_\alpha RC_i^\sigma,
}
$$

and

$$
\boxed{
RC_i^{ES}
=x_i\mu_{L_i}
+\frac{\phi(z_\alpha)}{1-\alpha}RC_i^\sigma.
}
$$

Here $\sigma_P$ and $RC_i^\sigma$ are calculated from the covariance matrix of the individual loss variables.

Under the normal model, **VaR and ES attribute the volatility component of portfolio risk in the same proportions**. Their overall contribution shares may differ when expected losses are nonzero.

For more general return distributions, the relationship is less simple.

### Expected Shortfall contributions

For a continuous portfolio loss distribution, Expected Shortfall contributions have a particularly intuitive interpretation.

Let

$$
L_P=\sum_iL_i,
$$

where $L_i$ denotes the loss contribution of position $i$.

Under suitable regularity conditions, the component contributions to ES are

$$
\boxed{
RC_i^{ES}
=
\mathbb E\left[
L_i\mid
L_P\ge\operatorname{VaR}_\alpha(L_P)
\right].
}
$$

Thus, **each position contributes its average loss during the portfolio's worst outcomes**, rather than during its own worst outcomes.

::: {.example title="Allocating Expected Shortfall"}

Consider four equally likely portfolio-loss scenarios for two positions:

| Scenario | Position A | Position B | Portfolio loss |
|---|---:|---:|---:|
| 1 | 63 | -2 | 61 |
| 2 | 18 | 10 | 28 |
| 3 | -5 | 12 | 7 |
| 4 | -10 | -4 | -14 |

At the 70% confidence level, ES averages the worst 30% of outcomes.

With four equally likely observations, this corresponds to the worst **1.2 observations**: all of scenario 1 and 20% of scenario 2.

The component ES contributions are

$$
RC_A^{ES}
=\frac{63+0.2(18)}{1.2}
=\boxed{55.5},
$$

$$
RC_B^{ES}
=\frac{-2+0.2(10)}{1.2}
=\boxed{0}.
$$

They sum to total Expected Shortfall:

$$
\operatorname{ES}_{0.70}(L_P)
=\frac{61+0.2(28)}{1.2}
=\boxed{55.5}.
$$

Position B contributes zero to portfolio ES in this example because its gain in the worst scenario offsets its loss contribution in the next-worst scenario.

:::

For discrete or empirical distributions, the ES allocation must use **the same fractional tail weights for every position**. At nondifferentiable points, the allocation may not be unique, but suitable subgradients allow the contributions to add to total ES.

## 6.4 Asset-based and factor-based risk attribution

Risk attribution can be performed at different levels.

**Asset-based attribution** allocates risk across individual securities, asset classes or portfolio segments.

**Factor-based attribution** allocates risk across common underlying drivers, such as equity markets, interest rates, foreign exchange rates or credit spreads.

Recall the factor-model representation

$$
\boldsymbol R
=\boldsymbol\alpha+B\boldsymbol f+\boldsymbol\varepsilon,
$$

where $\boldsymbol f$ contains common risk factors and $B$ describes the assets' exposures to them.

For a linear portfolio, the systematic return component can be expressed using portfolio factor exposures

$$
\boldsymbol b_P=B^\top\boldsymbol w.
$$

Its variance is

$$
\boxed{
\sigma_{\mathrm{factor}}^2
=\boldsymbol b_P^\top\Sigma_f\boldsymbol b_P,
}
$$

where $\Sigma_f$ is the factor covariance matrix.

Applying the Euler decomposition gives the factor contributions to systematic volatility:

$$
\boxed{
RC_j^{\mathrm{factor}}
=
\frac{b_{P,j}(\Sigma_f\boldsymbol b_P)_j}
{\sigma_{\mathrm{factor}}}.
}
$$

These contributions sum to the **systematic factor volatility**, not necessarily to total portfolio volatility, because the portfolio may also contain idiosyncratic risk.

Factor attribution helps reveal concentration that may not be evident from security weights alone. For example, a corporate bond portfolio can be diversified across many issuers while its overall risk is dominated by common yield-curve or credit-spread movements.

Importantly, factor contributions can also be negative when exposures offset one another through their covariance structure.

## 6.5 From risk attribution to hedging

Risk attribution provides information about **where portfolio risk originates**, but it does not automatically determine which exposures should be reduced or hedged.

For example, an interest-rate exposure may have a small or even negative contribution to asset-portfolio volatility while still creating an undesirable mismatch with long-term liabilities.

This distinction is particularly important for pension funds and other institutional investors, where risk management must consider both asset risk and liability-related objectives.

**Risk attribution and hedging answer different questions:**

- **Risk attribution:** Which positions or factors contribute to total portfolio risk?
- **Hedging:** Which exposures should be reduced or neutralized to achieve a specific risk-management objective?

Guide 2 builds on these results by introducing risk-factor sensitivities, duration and key-rate exposures, and hedging instruments. It distinguishes **factor immunization** from **minimum-variance hedging** and examines the resulting basis risk and implementation costs.

::: {.exercise}

**6A. Volatility contributions**

For the EUR 60m / EUR 40m portfolio, keep volatilities of 20% and 10%, but change the correlation to $-0.2$.

1. Calculate portfolio volatility.
2. Calculate both Euler volatility contributions.
3. Compare the capital weights with the risk contributions.

**6B. Expected Shortfall attribution**

Using the four scenarios in Section 6.3, calculate the 75% ES and its component contributions.

**6C. Asset and factor risk**

A portfolio contains 200 corporate bonds issued by different companies but concentrated in long maturities.

1. Is it necessarily well diversified?
2. Which risks may be diversified across issuers?
3. Which common risk factors could still dominate?
4. Would issuer-level risk contributions alone reveal this concentration?

::: {.solution}

**6A.**

The covariance becomes

$$
\operatorname{Cov}(R_1,R_2)
=-0.2(0.2)(0.1)=-0.004.
$$

Therefore,

$$
\Sigma\boldsymbol x=
\begin{pmatrix}
0.04(60)-0.004(40)\\
-0.004(60)+0.01(40)
\end{pmatrix}
=
\begin{pmatrix}
2.24\\0.16
\end{pmatrix}.
$$

Portfolio volatility is

$$
\sigma_P
=\sqrt{60(2.24)+40(0.16)}
=\boxed{11.87\ \text{EUR m}}.
$$

The risk contributions are

$$
RC_1^\sigma
=\frac{60(2.24)}{11.87}
=\boxed{11.33\ \text{EUR m}},
$$

$$
RC_2^\sigma
=\frac{40(0.16)}{11.87}
=\boxed{0.54\ \text{EUR m}}.
$$

The approximate contribution shares are 95.5% and 4.5%, despite capital weights of 60% and 40%.

**6B.**

At 75% confidence, the worst 25% corresponds to the single worst scenario.

Therefore,

$$
\operatorname{ES}_{0.75}(L_P)=61,
$$

with component contributions

$$
RC_A^{ES}=63,\qquad RC_B^{ES}=-2.
$$

The contributions sum to $61$. Position B has a negative risk contribution because it offsets part of the portfolio loss in the worst scenario.

**6C.**

1. Not necessarily. Many individual holdings do not guarantee diversification across underlying risks.
2. Issuer-specific default and spread risks may be reduced through diversification.
3. Common interest-rate and credit-spread movements may remain dominant, particularly with long maturities.
4. Not necessarily. Factor-based attribution is needed to identify the concentration in common risk drivers.

:::
:::

::: {.pitfalls}
- Treating portfolio capital weights as risk shares.
- Confusing marginal risk contributions with component risk contributions.
- Assuming that all risk contributions must be positive.
- Applying Euler's theorem without checking positive homogeneity and differentiability, or using appropriate subgradients.
- Calculating ES contributions from each asset's individual tail rather than the portfolio tail.
- Confusing contributions to systematic factor risk with contributions to total portfolio risk.
- Assuming that an exposure with a large risk contribution should automatically be hedged.
:::

::: {.reading}
- McNeil, Frey and Embrechts (2015), chapters on risk aggregation and allocation.
- Hull (2018), portfolio risk management.
- Tasche (2008), *Capital Allocation to Business Units and Sub-Portfolios: The Euler Principle*.
:::


---

# Summary and Formula Sheet

| Concept | Formula / rule |
|---|---|
| Expected / unexpected return | $R=\mathbb E[R]+(R-\mathbb E[R])$ |
| Portfolio variance | $\sigma_P^2=\boldsymbol w^\top\Sigma\boldsymbol w$ |
| Multivariate EWMA | $\Sigma_{t+1\mid t}=\lambda\Sigma_{t\mid t-1}+(1-\lambda)\boldsymbol\varepsilon_t\boldsymbol\varepsilon_t^\top$ |
| Square-root scaling | $\sigma_h=\sigma_1\sqrt h$ for suitable additive increments |
| Relative loss | $L=-R_P$ for a simple-return portfolio |
| VaR | $\operatorname{VaR}_\alpha(L)=\inf\{\ell:F_L(\ell)\ge\alpha\}$ |
| ES | $\operatorname{ES}_\alpha(L)=(1-\alpha)^{-1}\int_\alpha^1\operatorname{VaR}_u(L)\,du$ |
| Normal VaR / ES of relative losses | $\mu_L+z_\alpha\sigma_L$ / $\mu_L+\sigma_L\phi(z_\alpha)/(1-\alpha)$ |
| Default loss | $L^{\mathrm{mon}}=\mathrm{EAD}\times\mathrm{LGD}\times D$ |
| Coherence | Monotonicity; translation invariance; positive homogeneity; subadditivity |
| Convexity | $\rho(\theta L_1+(1-\theta)L_2)\le\theta\rho(L_1)+(1-\theta)\rho(L_2)$ |
| Euler contributions | $RC_i=x_i\partial\rho/\partial x_i$, $\sum_i RC_i=\rho$ |
| Volatility contribution | $RC_i^\sigma=x_i(\Sigma\boldsymbol x)_i/\sigma_P$ |

**Typical examination tasks:** distinguish expected and unexpected returns; calculate portfolio volatility and assess diversification; interpret GBM and covariance forecasts; calculate normal and historical VaR/ES; model Bernoulli credit losses and demonstrate VaR's failure of subadditivity; explain coherence and convexity; calculate Euler risk contributions and interpret factor concentration.

# Literature {.nobreak}

- McNeil, A. J., Frey, R., and Embrechts, P. (2015). *Quantitative Risk Management: Concepts, Techniques and Tools*, revised edition. Princeton University Press.
- Hull, J. C. (2018). *Risk Management and Financial Institutions*, 5th edition. Wiley.
- Hull, J. C. (2022). *Options, Futures, and Other Derivatives*, 11th edition. Pearson. (Preparation for Guide 2.)
- Markowitz, H. (1952). “Portfolio Selection.” *Journal of Finance*.
- Roy, A. D. (1952). “Safety First and the Holding of Assets.” *Econometrica*.
- Artzner, P., Delbaen, F., Eber, J.-M., and Heath, D. (1999). “Coherent Measures of Risk.” *Mathematical Finance*.
