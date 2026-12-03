---
title: "Hedging Strategies and Risk Immunization"
subtitle: "Guide 2 — Hedging and Risk Management"
course: "Quantitative Risk Management and Derivative Pricing"
author: "Dr. Simon Haller"
lang: en
format:
  html:
    toc: true
    number-sections: false
---

# Introduction

**Guide 1 — Quantitative Risk Measurement** developed models for uncertain asset returns, portfolio dependence and diversification, Value-at-Risk (VaR), Expected Shortfall (ES), coherent risk measures and Euler risk contributions. These methods tell us **how much risk a portfolio carries and where it comes from**. This guide asks the next question: **how can selected exposures be changed, neutralized or transferred?**

The emphasis shifts from modelling returns to **risk-factor sensitivities, hedging instruments and residual risk**. We begin with factor mapping and a running EUR 100 million multi-asset portfolio; proceed through interest-rate, credit, currency and equity hedges; and conclude by comparing factor immunization, minimum-variance hedging and hedging against liabilities. Risk contributions from Guide 1 help identify exposures, but do not by themselves determine the appropriate hedge.

This guide assumes the preceding lectures on bond and derivative pricing, no-arbitrage relationships, forwards, futures, options and elementary statistics. Concepts are recalled where needed, rather than re-derived from first principles. Worked examples and exercises use deliberately simplified assumptions and can be solved with a non-programmable calculator. Values are illustrative, not market quotes or trading recommendations.

**Conventions.** Portfolio profit and loss is $\Delta V$; monetary loss is $L=-\Delta V$. When a portfolio's initial value is $V_0$, its relative loss is $L/V_0$. Interest-rate and credit-spread shocks are measured in decimal units ($1\text{ bp}=0.0001$). The DV01 of a conventional *long* fixed-rate bond is quoted as a positive magnitude of loss for a one-basis-point yield rise. Signed hedge quantities are positive for long and negative for short positions. **Immunizing a sensitivity does not guarantee that total portfolio volatility, VaR or ES will decrease.**

# 1 From Risk Measurement to Hedging

::: {.goals}
- Translate market-factor changes into approximate portfolio profit and loss.
- Distinguish sensitivity, risk contribution and hedge objective.
- Identify the factor exposures of a multi-asset portfolio without double-counting currency risk.
- Contrast factor immunization, minimum-variance hedging and liability-based objectives.
:::

::: {.keyidea}
**A hedge modifies a portfolio's exposure to risk factors; it does not change the risk factors themselves.** Choosing a hedge starts with an objective: neutralize a sensitivity, reduce overall risk, limit a particular loss or match liabilities.
:::

## 1.1 From factor models to sensitivities

Guide 1 introduced factor models of the form $\boldsymbol R=\boldsymbol\alpha+B\boldsymbol f+\boldsymbol\varepsilon$ and explained how factor exposures contribute to portfolio risk. For hedging, the practical question is how a **change in a market factor affects portfolio value**.

Let $V=v(t,\boldsymbol Z)$ denote portfolio value as a function of factor levels $\boldsymbol Z$ (e.g. equity indices, exchange rates, interest rates and spreads). Over a short horizon, and ignoring time decay, coupon income and transaction costs, first-order revaluation gives

$$
\boxed{
\Delta V_P\approx\boldsymbol\delta_P^\top\Delta\boldsymbol Z,
\qquad\boldsymbol\delta_P=\nabla_{\boldsymbol Z}V.
}
$$

The sensitivity $\delta_{P,j}$ is a signed value change **per unit change in factor $j$**. A second-order approximation adds $\tfrac12\Delta\boldsymbol Z^\top\Gamma\Delta\boldsymbol Z$. Different factors have different units: relative equity and FX changes are dimensionless, while rate and spread shocks are decimal yield changes.

If the columns of $H$ contain sensitivities of one signed unit of each hedge instrument, then

$$
\boxed{
\boldsymbol\delta_{\mathrm{net}}=\boldsymbol\delta_P+H\boldsymbol h,
\qquad
\Delta V_{\mathrm{hedged}}\approx
\boldsymbol\delta_{\mathrm{net}}^\top\Delta\boldsymbol Z.
}
$$

**Factor immunization** targets selected components of $\boldsymbol\delta_{\mathrm{net}}$ (possibly zero). A **minimum-variance hedge** chooses $\boldsymbol h$ to minimize $\boldsymbol\delta_{\mathrm{net}}^\top\Sigma_Z\boldsymbol\delta_{\mathrm{net}}$ under a linear factor model, subject to any implementation constraints. These objectives are different because factor correlations may make an apparently unwanted exposure a useful diversifier.

A sensitivity describes how value responds to a factor; a **risk contribution**, introduced in Guide 1, describes how an exposure contributes to an aggregate risk measure. A large sensitivity need not imply a large or positive risk contribution.

## 1.2 The running EUR 100 million portfolio

| Position | EUR m | Main factors for a EUR investor |
|---|---:|---|
| European equities | 25 | EUR equity market |
| US equities | 20 | US equity market (local return), USD/EUR |
| Emerging-market equities | 10 | EM equity market (local return), EM currency basket/EUR |
| EUR government bonds | 20 | EUR yield curve; modified duration 7 |
| US Treasury bonds | 15 | USD yield curve, USD/EUR; modified duration 6 |
| EUR investment-grade corporates | 10 | EUR curve, credit spreads; rate duration 5, spread duration 5 |
| **Total** | **100** | |

Assume the US equity and Treasury exposures are unhedged in EUR terms. In a deliberately simple one-factor-per-market approximation, the portfolio's P&L (EUR million) is

$$
\begin{aligned}
\Delta V\approx {} &25X_{\mathrm{EqEU}}+20X_{\mathrm{EqUS}}+10X_{\mathrm{EqEM}}\\
&+35X_{\mathrm{USD}}+10X_{\mathrm{EMFX}}\\
&-190\Delta y_{\mathrm{EUR}}-90\Delta y_{\mathrm{USD}}-50\Delta s_{\mathrm{IG}}.
\end{aligned}
$$

$X$ denotes a **local simple asset return or currency appreciation against EUR**, rather than a log return. The expression is **first-order**: it omits cross-products between local and currency returns, interim income, convexity and changes in sensitivities. The USD exposure of EUR 35m consists of US equities (20) **plus** Treasuries (15).

| Factor | Approximate signed exposure | P&L for a positive 1% / 1 bp factor move |
|---|---:|---:|
| EUR equity return | +25m per unit | +EUR 0.25m for +1% |
| US equity return | +20m per unit | +EUR 0.20m for +1% |
| EM equity return | +10m per unit | +EUR 0.10m for +1% |
| USD appreciation | +35m per unit | +EUR 0.35m for +1% |
| EM currency appreciation | +10m per unit | +EUR 0.10m for +1% |
| EUR yield | −190m per unit | −EUR 19,000 for +1 bp |
| USD yield | −90m per unit | −EUR 9,000 for +1 bp |
| EUR IG spread | −50m per unit | −EUR 5,000 for +1 bp |

::: {.example title="A risk-off scenario"}
Suppose EUR equities fall 10%, US equities fall 8% locally, EM equities fall 12% locally, the USD appreciates 3% against EUR, EM currencies depreciate 5%, EUR yields fall 30 bp, USD yields fall 40 bp, and EUR IG spreads widen 50 bp. Then

$$
\begin{aligned}
\Delta V\approx {}&-2.50-1.60-1.20+1.05-0.50\\
&+0.57+0.36-0.25=\boxed{-4.07\ \text{EUR m}}.
\end{aligned}
$$

The loss is EUR 4.07m. Falling yields and an appreciating USD offset part of the equity loss. **Neutralizing rates and USD mechanically would remove that protection in this scenario.** That does not prove these exposures should remain open: liability hedging or a separate currency-risk limit may justify their removal.
:::

## 1.3 Objectives before instruments

| Objective | Illustrative target | How success is assessed |
|---|---|---|
| Immunize one factor | $\delta_{\mathrm{EUR\ rate}}^{\mathrm{net}}=0$ | Residual DV01 or key-rate DV01 |
| Lower overall risk | Minimize $\operatorname{Var}(\Delta V)$ | Hedged portfolio volatility, VaR, ES |
| Liability matching | Reduce asset–liability surplus sensitivity | Surplus DV01 / ALM loss distribution |
| Preserve downside with upside | Buy an option-based hedge | Payoff floor, premium, tail risk |
| Control benchmark exposure | Reduce beta from 1.0 to 0.5 | Residual beta and tracking error |

**Hedging versus speculation.** Selling a bond future can be a hedge against an existing long-duration portfolio or a speculative short-duration position. A derivative's classification depends on the combined exposure and purpose, not its name. **Replication** is stronger than typical risk reduction: under ideal conditions a self-financing strategy replicates an entire contingent payoff, whereas factor immunization usually only cancels a local sensitivity.

::: {.exercise}
**1A.** A EUR investor holds EUR 8m of US equities and EUR 12m of US Treasury bonds, both unhedged. (a) What is the first-order USD/EUR sensitivity? (b) What is the approximate P&L from a 4% USD depreciation, holding local asset values fixed? (c) If USD appreciation usually cushions equity losses, will a full currency hedge necessarily lower total portfolio volatility?

::: {.solution}
(a) Exposure: EUR 20m per unit USD appreciation. (b) $20(-0.04)=-\text{EUR }0.80$m, a loss of EUR 0.80m. (c) No. Hedging removes FX variance *and* covariance effects; losing negative covariance with equities can increase total volatility.
:::
:::

::: {.pitfalls}
- Confusing a factor's sensitivity with its contribution to portfolio risk. A large DV01 can have a small or negative Euler contribution.
- Assuming an effective hedge must reduce *every* risk metric.
- Treating first-order sensitivities as exact for large market moves.
:::

::: {.reading}
Hull (2022), Chapter 3 (hedging with futures); McNeil, Frey and Embrechts (2015), risk-factor mapping and risk aggregation; Guide 1, Chapters 4–6.
:::

---

# 2 Interest-Rate and Credit-Risk Hedging

::: {.goals}
- Distinguish a bond's yield-to-maturity from the yield curve used to value its cash flows.
- Calculate duration, DV01, convexity and key-rate sensitivities.
- Size first-order interest-rate hedges with bond futures or swaps, using correct signs and contract units.
- Separate benchmark-rate risk from credit-spread and default risk.
- Identify residual risks after interest-rate and credit hedging.
:::

::: {.keyidea}
**Matching an aggregate duration neutralizes one approximation to interest-rate risk, not the entire bond portfolio.** Yield-curve shape, spread movements, defaults, convexity and futures delivery options create distinct residual exposures.
:::

## 2.1 Bond prices, duration and the yield curve

A fixed-income claim is a sequence of dated cash flows. A simplified bond price based on one yield-to-maturity $y$, with compatible annual compounding, is

$$
P(y)=\sum_{i=1}^{n}\frac{CF_i}{(1+y)^{t_i}}.
$$

A **yield-to-maturity** is the internal rate of return of a bond's promised cash flows; it is not the same object as the collection of maturity-specific discount rates that forms a **zero-coupon yield curve**. Curve shifts may change level, slope or curvature.

Modified duration and price convexity under the selected yield convention are

$$
D_{\mathrm{mod}}=-\frac1P\frac{\partial P}{\partial y},
\qquad
C=\frac1P\frac{\partial^2P}{\partial y^2}.
$$

For a small yield change,

$$
\boxed{\Delta P\approx-PD_{\mathrm{mod}}\Delta y+\tfrac12 PC(\Delta y)^2.}
$$

The **dollar duration** $DD=PD_{\mathrm{mod}}$ is the positive loss sensitivity of a conventional long fixed-rate bond for a unit yield rise. Its **DV01** is $DD\times10^{-4}$ in currency per basis point; the corresponding *signed* price change for a +1 bp shock is approximately $-\mathrm{DV01}$.

For a EUR 20m government-bond sleeve with duration 7, DV01 is EUR 14,000/bp. The EUR 10m corporate sleeve in the running portfolio, with rate duration 5, adds EUR 5,000/bp. Hence total EUR benchmark-rate DV01 is **EUR 19,000/bp**. Credit-spread DV01 is accounted for separately.

## 2.2 Parallel and Nonparallel Curve Hedges

To distinguish nonparallel curve movements, take factor shocks $\Delta\boldsymbol y=(\Delta y_{2Y},\Delta y_{5Y},\Delta y_{10Y})^\top$. Let $\boldsymbol{DD}$ collect *positive* key-rate dollar-duration magnitudes using a specified bumping/interpolation convention:

$$
\boxed{\Delta P\approx-\boldsymbol{DD}^\top\Delta\boldsymbol y.}
$$

A parallel shift sets each key-rate change equal. A steepening or flattening changes different maturities differently. Level, slope and curvature can serve as alternative curve-factor representations. An aggregate DV01 cannot identify which part of the curve generates a given loss.

## 2.3 Hedging duration with futures and swaps

If a futures contract has price-equivalent DV01 $d_F>0$, short approximately

$$
N_{\mathrm{short}}=\frac{\mathrm{DV01}_P}{d_F}
$$

contracts for a first-order parallel-shift hedge. For example, a EUR rate DV01 of EUR 19,000 and a hypothetical futures-equivalent DV01 of EUR 104 imply $19{,}000/104=182.69$: **short about 183 contracts**.

For a deliverable government-bond future, $d_F$ must reflect the **cheapest-to-deliver (CTD)** bond and the applicable conversion factor. A common first approximation is

$$
\mathrm{DV01}_{F}\approx\frac{\mathrm{DV01}_{\mathrm{CTD}}}{\mathrm{conversion\ factor}},
$$

with consistent contract units. A simple futures *price times modified duration* calculation may be an illustration, but is not a substitute for CTD-based DV01 in an actual hedge. CTD switches and basis changes can alter effective sensitivity.

### Swaps

A **payer** interest-rate swap (pay fixed, receive floating) typically gains in value as rates rise and therefore offsets long fixed-rate bond duration. Size the swap by the **DV01 of the whole swap**, not merely the duration of the fixed leg unless the floating-leg effect is negligible under the chosen risk definition. If a 10-year payer swap supplies EUR 8,048 of offsetting DV01 per EUR 10m notional, a EUR 19,000 portfolio DV01 requires roughly $19{,}000/8{,}048\times\text{EUR }10\text{m}=\text{EUR }23.6\text{m}$ payer notional.

## 2.4 Key-rate immunization

A parallel curve shift is a one-dimensional approximation. Let $\boldsymbol k_P$ be a vector of *signed P&L sensitivities* to selected tenor movements, and $K_H$ the matrix of those sensitivities per signed hedge contract. An exactly immunized set of tenors satisfies

$$
\boxed{\boldsymbol k_P+K_H\boldsymbol h=\boldsymbol0.}
$$

A single future generally cannot immunize all key rates. If there are more independent exposures than hedge instruments, one may instead minimize a covariance-weighted residual:

$$
\min_{\boldsymbol h}(\boldsymbol k_P+K_H\boldsymbol h)^\top
\Sigma_y(\boldsymbol k_P+K_H\boldsymbol h).
$$

This is a *minimum-variance yield-curve hedge*, not exact factor immunization. Duration neutrality can also fail when curves move substantially, because durations and convexities change.

::: {.example title="A two-tenor immunization"}
Suppose a portfolio loses EUR 8,000 for a +1 bp move at 5 years and EUR 12,000 for +1 bp at 10 years. One **long** five-year bond future loses EUR 100 for a +1 bp five-year yield rise, while one **long** ten-year bond future loses EUR 150 for a +1 bp ten-year yield rise. Assuming negligible cross-sensitivities, **short 80 contracts of each** offsets the portfolio's negative rate sensitivities. Always establish the instrument's P&L sign before interpreting a contract ratio.
:::

## 2.5 Credit spreads, defaults and credit hedges

A useful **approximate** corporate-yield decomposition is

$$
y_{\mathrm{corp}}\approx y_{\mathrm{benchmark}}+s.
$$

Changes in benchmark yields and credit spreads are different risk factors. Under a more general pricing model, define positive dollar rate and spread durations separately:

$$
\boxed{\Delta P\approx-DD_r\Delta r-DD_s\Delta s.}
$$

A bond can lose value when its spread widens **without defaulting**. Its spread incorporates expected credit losses, compensation for bearing credit risk, liquidity and other market effects. Default losses, modelled with discrete indicators in Chapter 5 of Guide 1, are related but distinct. A government-bond future primarily targets the government/risk-free curve component, not the issuer's credit spread.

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

### Credit derivatives and residual risk

A single-name CDS can transfer certain defined credit-event risks of a reference entity, subject to contract terms, maturity, recovery and counterparty considerations. CDS indices (e.g. iTraxx or CDX) can hedge broad market credit-spread exposure but leave **issuer, sector, maturity, recovery and spread-basis risks**. Neither the absence of a perfect single-name contract nor the use of a CDS index implies that credit risk can only be measured; rather, exposure can sometimes be partially reduced with a proxy hedge.

::: {.exercise}
**2A.** A EUR 20m government-bond portfolio has modified duration 7. Compute its DV01 and first-order P&L if yields increase 40 bp.

**2B.** A EUR 5m corporate-bond position has rate duration 4 and spread duration 3.5. The benchmark yield falls 20 bp while the spread widens 60 bp. Compute the rate and spread contributions separately and their total.

**2C.** A EUR 5m long-duration bond sleeve has duration 5. One conventional *long* bond-futures contract loses EUR 125 for a +1 bp rise in the relevant yield. How many contracts and in which direction neutralize the parallel-rate DV01?

::: {.solution}
**2A.** $\mathrm{DV01}=20{,}000{,}000(7)(0.0001)=\text{EUR }14{,}000/\mathrm{bp}$. The first-order P&L is $-20(7)(0.004)=\boxed{-\text{EUR }0.56\text{m}}$.

**2B.** Rate P&L: $-5(4)(-0.002)=+\text{EUR }0.040\text{m}$. Spread P&L: $-5(3.5)(0.006)=-\text{EUR }0.105\text{m}$. Total: $\boxed{-\text{EUR }0.065\text{m}}$.

**2C.** Portfolio DV01 is $5{,}000{,}000(5)10^{-4}=\text{EUR }2{,}500/\mathrm{bp}$. The hedge is **short 20 futures**. Curve, spread, basis and convexity risk may remain.
:::
:::

::: {.pitfalls}
- Equating a yield-to-maturity with a full discount curve.
- Confusing duration in years, DV01 per basis point and contract notional.
- Using a swap's fixed-leg DV01 instead of the full swap's net DV01.
- Assuming one aggregate DV01 neutralizes every yield-curve movement.
- Treating benchmark-rate hedging as protection against credit spreads or defaults.
- Ignoring futures cheapest-to-deliver changes, conversion factors and basis risk.
:::

::: {.reading}
Hull (2022), bond futures, swaps, duration and convexity; Hull (2018), market and credit risk; Guide 1, Chapters 4–6.
:::

---

# 3 Foreign-Exchange Hedging and Cross-Hedging

::: {.goals}
- Aggregate foreign-currency exposure across asset classes.
- Derive the appropriate FX forward rate from covered interest parity and the quote convention.
- Explain hedge notional drift and currency basis risks.
- Derive a minimum-variance cross-hedge ratio.
:::

::: {.keyidea}
**An FX forward can neutralize a currency sensitivity, but its forward points are not an additional trading fee.** Cross-hedging uses an imperfectly related instrument and therefore leaves basis risk.
:::

## 3.1 Currency exposure and forward pricing

For a EUR investor, let $S$ denote **EUR per one unit of foreign currency** (for example, EUR per USD). If an asset has foreign-currency value $A^{FC}$, its EUR value is $V^{EUR}=SA^{FC}$. The exact gross return identity is

$$
1+R_{\mathrm{EUR}}=(1+R_{\mathrm{local}})(1+R_{\mathrm{FX}}),
$$

and hence $R_{\mathrm{EUR}}\approx R_{\mathrm{local}}+R_{\mathrm{FX}}$ to first order.

With continuously compounded domestic and foreign funding rates, frictionless **covered interest parity** gives

$$
\boxed{F_{\mathrm{EUR/FC}}=S_{\mathrm{EUR/FC}}e^{(r_{EUR}-r_{FC})T}.}
$$

The market usually quotes **EUR/USD as USD per EUR**, the inverse of our $S$. In that market convention, invert both spot and forward quotes.

::: {.example title="A USD forward"}
If the market EUR/USD quote is 1.10 USD/EUR, $S=1/1.10=0.90909$ EUR/USD. Let $r_{EUR}=2\%$, $r_{USD}=4\%$ and $T=1$ year. Then

$$
F_{\mathrm{EUR\ per\ USD}}=0.90909e^{-0.02}\approx0.89109\ \text{EUR/USD},
$$

or $1/F\approx1.1222$ **USD/EUR**.

Selling USD forward locks in fewer EUR per USD than today's spot quote. The forward discount reflects the interest-rate differential (and, in real markets, possible funding/cross-currency basis effects). It is misleading to label this *automatically* as a 2% economic cost or loss: the relevant comparison depends on the return and funding benchmark, exposures and objective. Transaction costs and collateral costs are additional and distinct.
:::

## 3.2 How much to hedge?

The running portfolio has EUR 35m USD exposure: EUR 20m equities and EUR 15m Treasuries. Suppose the policy hedges all Treasury currency exposure and half of the US equity currency exposure. At today's spot, the initial FX hedge is $15+0.5\times20=\text{EUR }25$m equivalent, which at EUR/USD 1.10 corresponds to **USD 27.5m sold forward**. The remaining first-order USD sensitivity is EUR 10m.

A fixed foreign-currency forward notional does not perfectly hedge a changing equity exposure indefinitely: changes in equity value modify its currency exposure. The hedge needs periodic rebalancing, and the forward's mark-to-market generates cash, collateral or settlement flows.

## 3.3 Minimum-variance cross-hedging

Suppose an exposure has change $\Delta S$ and a *long* hedge instrument has change $\Delta F$, both expressed in comparable P&L units. A short hedge of size $h$ leaves

$$
\Delta\Pi=\Delta S-h\Delta F.
$$

Minimizing its variance yields

$$
\boxed{h^*=\frac{\operatorname{Cov}(\Delta S,\Delta F)}
{\operatorname{Var}(\Delta F)}=\rho\frac{\sigma_S}{\sigma_F}.}
$$

The theoretically eliminated fraction of variance is $\rho^2$ **for this unconstrained linear hedge and stable population moments**. If $\rho$ is negative, the minimum-variance position is a *long*, not short, hedge instrument under our convention. For contracts worth $Q_F$ and underlying exposure $Q_A$, the number sold is $N=h^*Q_A/Q_F$ only when $h^*$ refers to **percentage changes** on exposure and hedge prices with compatible normalization.

::: {.example title="Proxy-currency hedge"}
An exposure of EUR 10m has 12% volatility; a liquid proxy contract has 10% volatility; correlation is 0.8. With EUR 125,000 exposure-equivalent per contract,

$$
h^*=0.8\frac{0.12}{0.10}=0.96,\qquad
N=0.96\frac{10{,}000{,}000}{125{,}000}=76.8.
$$

Short approximately **77 proxy contracts**. Variance reduction is $0.8^2=64\%$, leaving $12\%\sqrt{1-0.64}=7.2\%$ volatility for the **original exposure**, under the same assumptions. This residual is **basis risk**; it does not disappear merely because the original currency exposure is fully notionally covered.
:::

::: {.exercise}
**3A.** The EUR/USD spot quote is 1.10 USD/EUR, $r_{EUR}=2\%$, $r_{USD}=4\%$, and maturity is three months. Find the forward quoted in USD/EUR. What is the approximate contractual USD amount sold forward to hedge a EUR 5m-equivalent USD exposure at today's spot?

::: {.solution}
$S=1/1.10$ EUR/USD, $F=S e^{(0.02-0.04)0.25}=0.90456$ EUR/USD; invert to get **1.1055 USD/EUR**. Today's USD exposure is $\text{EUR }5\text{m}\times1.10=\mathbf{USD\ 5.5m}$, so sell USD 5.5m forward (assuming a 100% initial sensitivity hedge).
:::
:::

::: {.pitfalls}
- Using the wrong exchange-rate quote orientation or interest-rate sign in covered interest parity.
- Calling forward points a separate bank fee or interpreting them as a guaranteed economic loss.
- Treating an equity FX hedge as self-adjusting when underlying equity values change.
- Applying $\rho^2$ hedge effectiveness without first confirming the linear minimum-variance assumptions.
:::

::: {.reading}
Hull (2022), Chapters 3 (futures hedging, basis and cross-hedging) and foreign-exchange forward sections; Guide 1, Chapters 3–4 and 6.
:::

---

# 4 Equity-Market Hedging with Futures and Options

::: {.goals}
- Estimate and target equity-market beta with index futures.
- Distinguish market risk from currency risk in an international equity hedge.
- Compare linear futures hedges with nonlinear option protection.
- Use option Greeks to interpret local hedge effectiveness and rebalancing needs.
:::

::: {.keyidea}
**Index futures provide approximately linear beta reduction; protective puts provide nonlinear downside protection at a premium.** A target beta and a downside floor are different hedging objectives.
:::

## 4.1 Beta hedging with index futures

For portfolio return $R_P$ and benchmark return $R_M$, the linear projection coefficient is

$$
\beta=\frac{\operatorname{Cov}(R_P,R_M)}{\operatorname{Var}(R_M)}.
$$

For index futures with per-contract underlying-equivalent notional $V_F$, a portfolio of value $V_P$ can reduce beta from $\beta$ to target $\beta^*$ by selling approximately

$$
\boxed{N_{\mathrm{short}}=(\beta-\beta^*)\frac{V_P}{V_F}.}
$$

For a EUR 25m European equity sleeve with beta 1 and Euro Stoxx future value EUR 55,000, targeting beta 0.5 requires $0.5\times25m/55{,}000=227.27$: **short approximately 227 contracts**.

For US equity index futures, the contract gain or loss is in USD. The *local equity-beta hedge* and the underlying portfolio's *EUR/USD currency hedge* are distinct. A short US equity future can offset local stock-market movements while leaving substantial EUR value sensitivity to USD appreciation or depreciation.

## 4.2 Options versus linear hedges

| Strategy | Position | Downside | Upside | Main cost/constraint |
|---|---|---|---|---|
| Short index futures | Long equity, short futures | Linear risk reduction | Linear upside also reduced | Margin, roll, basis |
| Protective put | Long equity, long put | Floor near strike at expiry | Retained above strike | Premium and expiry |
| Put spread | Long put at $K_1$, short put at $K_2<K_1$ | Protection only over a band | Retained equity upside | Net premium; capped protection |
| Collar | Long put, short out-of-money call | Floor below put strike | Capped above call strike | Lower or possibly net-zero upfront premium |

Put–call parity connects options to forwards and helps explain synthetic positions. The floor and cap are **expiry payoff features**; the hedge's interim mark-to-market behavior also depends on implied volatility, time remaining and liquidity.

A second-order approximation to an option package’s value change is

$$
\boxed{\Delta V\approx\delta\,\Delta S+\tfrac12\Gamma(\Delta S)^2
+\nu\,\Delta\sigma+\Theta\,\Delta t.}
$$

These Greeks are *local* sensitivities. A long put usually has negative delta and positive gamma; as the market falls, its delta often becomes more negative, increasing protection. Implied-volatility shocks may add value through vega; the passage of time affects value through theta. For large moves, higher-order and cross effects matter.

::: {.example title="Protective put Greek approximation"}
Per unit of index, let a put have $\delta=-0.194$, $\Gamma=0.00039$, and vega 10.6 **points of option price per one percentage-point change in volatility**. The underlying falls 500 index points and implied volatility rises **5 percentage points**.

- Delta effect: $(-0.194)(-500)=+97.0$ index points.
- Gamma effect: $\tfrac12(0.00039)(500)^2=+48.75$.
- Vega effect: $10.6\times5=+53.0$.

The total second-order approximation (ignoring theta and cross terms) is **+198.75 points**. For such a large move, this approximation may differ considerably from a full revaluation.
:::

::: {.exercise}
**4A.** An actively managed EUR 5m equity portfolio has beta 1.3 to its hedge index. One future represents EUR 250,000 of index exposure. (a) How many futures should be sold for a beta-neutral hedge? (b) How many to reduce beta to 0.8? (c) Does the full beta hedge necessarily eliminate all stock-specific risk?

::: {.solution}
(a) $1.3\times5m/0.25m=26$ short futures. (b) $(1.3-0.8)\times5m/0.25m=10$ short futures. (c) No: index futures neutralize the modeled systematic exposure, not idiosyncratic stock or sector risks.
:::
:::

::: {.pitfalls}
- Omitting the contract multiplier when computing futures notional.
- Confusing futures-based beta neutrality with zero total equity risk.
- Treating delta and gamma as constants across a substantial market move.
- Calling a put spread a full tail hedge below its lower strike.
:::

::: {.reading}
Hull (2022), Chapters 3 (stock-index futures), 12 (option strategies) and 19 (Greeks and dynamic hedging).
:::

---

# 5 Basis Risk and Imperfect Hedges

::: {.goals}
- Define spot–futures basis and calculate the effective price of a hedge.
- Interpret basis risk in cross-hedges, benchmark hedges and duration hedges.
- Separate systematic and idiosyncratic equity risk.
- Calculate tracking error, residual volatility and variance hedge effectiveness.
:::

::: {.keyidea}
**A hedge instrument is rarely identical to the position being protected.** Basis risk is the uncertainty in how their values evolve relative to one another; beta estimation and nonlinear changes add further hedge error.
:::

## 5.1 Futures basis and effective hedge price

Define the basis $b_t=S_t-F_t$ using **compatible spot and futures prices**. A producer who will sell an asset at time 2 sells one futures contract at time 1 and closes the hedge at time 2. With matched quantities, its effective selling price is

$$
S_2+(F_1-F_2)=\boxed{F_1+b_2}.
$$

$F_1$ is known when the hedge is initiated, but $b_2$ is generally uncertain. At contract maturity, an appropriately matched deliverable or cash-settled future normally converges toward the relevant settlement reference; for a proxy asset or mismatched delivery characteristics, the *economic* basis of the hedged exposure may remain.

::: {.example title="A short futures hedge"}
Suppose the producer sells a future at $F_1=47$. When the hedge closes, spot is $S_2=40$ and futures $F_2=42.5$. Then $b_2=40-42.5=-2.5$, futures gain $=47-42.5=4.5$, and effective sale proceeds $=40+4.5=\boxed{44.5}$ per unit. The result is not the original futures price of 47 because the basis was not zero at closing.
:::

## 5.2 Market beta versus residual risk

For an active equity portfolio, write

$$
R_P=\alpha+\beta R_B+\varepsilon,
\qquad\operatorname{Cov}(R_B,\varepsilon)=0.
$$

Then

$$
\sigma_P^2=\beta^2\sigma_B^2+\sigma_\varepsilon^2.
$$

A full index beta hedge removes the first-order benchmark component, leaving the residual $\varepsilon$ (and deterministic or expected components, financing effects and imperfect execution). Under the linear projection assumptions, the fraction of *variance* theoretically removed is

$$
R^2=\frac{\beta^2\sigma_B^2}{\sigma_P^2}.
$$

The tracking error against an unhedged benchmark position is

$$
\mathrm{TE}=\sigma(R_P-R_B)
=\sqrt{(\beta-1)^2\sigma_B^2+\sigma_\varepsilon^2}.
$$

::: {.example title="Active European equities"}
Suppose $\beta=1.1$, benchmark volatility $\sigma_B=16\%$ annually and residual volatility $\sigma_\varepsilon=6\%$. Then

$$
\sigma_P=\sqrt{1.1^2(0.16)^2+(0.06)^2}=18.59\%,\quad
R^2=\frac{0.030976}{0.034576}=89.6\%.
$$

A full beta hedge leaves approximately 6% annual residual volatility, not zero risk. Tracking error is $\sqrt{0.1^2(0.16)^2+0.06^2}=6.21\%$.
:::

## 5.3 Sources of hedge imperfection

Basis risk can arise from differing indices, curve tenors, issuer spreads, quality, maturity, delivery options and currencies. Separate from basis are **parameter error** (estimated beta, duration or covariance), **model error** (linear approximation, unmodeled gamma or regime changes), **discrete rebalancing**, **execution and funding costs**, and **counterparty risk**. A hedge can have small expected error yet large stress losses if dependence changes in extreme scenarios.

::: {.exercise}
**5A.** A EUR 10m equity portfolio has beta 0.9, index volatility 20% and residual volatility 10% annually, with residual uncorrelated to index returns. (a) Calculate portfolio volatility. (b) Compute variance-based hedge effectiveness. (c) Compute its residual annual P&L volatility after a full beta hedge.

::: {.solution}
(a) $\sqrt{0.9^2(0.20)^2+0.10^2}=\sqrt{0.0424}=20.59\%$. (b) $R^2=0.0324/0.0424=76.42\%$. (c) $0.10\times\text{EUR }10\text{m}=\text{EUR }1\text{m}$ annual residual P&L volatility.
:::
:::

::: {.pitfalls}
- Assuming basis risk must vanish merely because a futures contract reaches expiry.
- Confusing tracking error against a benchmark with volatility of the beta-neutralized portfolio.
- Interpreting estimated $R^2$ as guaranteed out-of-sample hedge effectiveness.
:::

::: {.reading}
Hull (2022), Chapters 3 (basis risk and cross-hedging) and 19 (hedging in practice); Hull (2018), discussions of systematic and idiosyncratic risk.
:::

---

# 6 Hedge Effectiveness, Costs and Portfolio Objectives

::: {.goals}
- Evaluate the *combined portfolio*, not the hedge's isolated P&L.
- Compare factor neutrality with minimum-variance and objective-based hedging.
- Quantify basis error and understand rebalancing, funding and model risks.
- Interpret a before-and-after risk report without assuming that less exposure always means less total risk.
:::

::: {.keyidea}
**Hedging effectiveness depends on the chosen objective.** A zero DV01 is successful interest-rate immunization, even if asset-only VaR increases; an effective minimum-variance hedge may deliberately retain nonzero DV01.
:::

## 6.1 Factor neutrality versus variance minimization

Return to the interest-rate/credit-spread example. Let

$$
\Delta V_P=-DD_r\Delta r-DD_s\Delta s.
$$

Suppose a hedge adds $+h\Delta r$ to P&L. Then

$$
\Delta V_H=-(DD_r-h)\Delta r-DD_s\Delta s.
$$

- **Rate neutrality** sets $h=DD_r$.
- **Minimum variance** sets

$$
\boxed{h^*=DD_r+DD_s\frac{\operatorname{Cov}(\Delta r,\Delta s)}
{\operatorname{Var}(\Delta r)}.}
$$

When rate changes and spread changes are correlated, the objectives typically give different positions. The variance-minimizing position may intentionally leave a residual rate exposure to offset spread moves. The covariance term can have either sign; never assume a hedged factor was necessarily a diversifier or an amplifier.

::: {.example title="Immunization can raise portfolio risk"}
Suppose $DD_r=60$ and $DD_s=40$ (EUR m per unit decimal yield/spread), $\sigma_r=0.005$, $\sigma_s=0.010$, and $\rho_{r,s}=-0.5$ over the risk horizon. Then the factor covariance is $-0.5(0.005)(0.010)=-0.000025$, and

$$
h^*=60+40\frac{-0.000025}{0.000025}=\boxed{20}.
$$

Rate-neutral hedging would set $h=60$, whereas variance minimization uses only $h=20$. Without hedging, the rate and spread P&L components partially offset each other: the rate risk contributes diversification. Eliminating the entire rate sensitivity can therefore *increase* the loss variance.
:::

## 6.2 Comparing hedges using volatility, VaR and ES

A transparent hedge comparison must evaluate the **combined portfolio**, not the standalone P&L of the hedge. The rate/spread example from Section 6.1 is simple enough to compare analytically, without relying on an external simulation file.

Assume $DD_r=60$ and $DD_s=40$, with one-month rate-change volatility $50$ bp, spread-change volatility $100$ bp and correlation $-0.5$. Assume mean-zero, jointly Gaussian factor shocks. Compare three rate hedges: no hedge ($h=0$), rate immunization ($h=60$), and the minimum-variance hedge ($h=20$).

For each choice, one-month monetary volatility is

$$
\boxed{
\sigma(h)=\sqrt{(h-DD_r)^2\sigma_r^2+DD_s^2\sigma_s^2
-2(h-DD_r)DD_s\operatorname{Cov}(\Delta r,\Delta s)}.
}
$$

The following illustrative values follow from this formula and the normal-loss tail multipliers $z_{0.99}\approx2.326$ and $\phi(z_{0.975})/0.025\approx2.338$:

| Hedge | $h$ | One-month volatility (EUR m) | 99% VaR (EUR m) | 97.5% ES (EUR m) |
|---|---:|---:|---:|---:|
| Unhedged | 0 | 0.361 | 0.839 | 0.843 |
| Rate-neutral | 60 | 0.400 | 0.931 | 0.935 |
| Minimum variance | 20 | 0.346 | 0.806 | 0.810 |

**Rate immunization increases asset-only volatility and normal VaR/ES in this example.** The rate exposure previously offset some spread risk. By contrast, the minimum-variance hedge retains a carefully chosen residual rate exposure. These results depend on the assumed factor covariance; they do not justify retaining an exposure when liability matching, regulatory constraints or other mandates require its removal.

For a **full multi-asset risk report**, use the EUR 100m portfolio from Chapter 1. Compare its unhedged and hedged factor sensitivities, simulated or modelled portfolio loss distributions, stress P&L, and marginal and component risk contributions as developed in Guide 1. A reproducible numerical comparison requires an explicitly specified joint scenario distribution and hedge-instrument pricing assumptions.

## 6.3 Risk reduction, hedge costs and implementation

Risk after hedging should be evaluated **net of the economic impact and constraints** of implementation. Relevant considerations include bid–ask spreads, commissions, market impact, collateral and margin needs, liquidity stress, counterparty exposure, forward funding differentials and cross-currency basis, futures delivery options, option premium, hedging turnover and tax/accounting rules. Price an FX hedge using covered interest parity, but do not double-count the forward points as a separate extra fee.

A transparent hedge report should include: the target exposure or risk measure; unhedged and hedged sensitivities; unhedged and hedged volatility/VaR/ES; stress-scenario outcomes; costs, liquidity and collateral requirements; and the remaining basis, credit, model and rebalancing risks.

## 6.4 Beyond variance: hedging an objective

A pension fund may prefer to minimize an **asset–liability shortfall measure** rather than asset-only volatility. For assets $A_T$ and liabilities $B_T$ (using $B$ to avoid confusing liabilities with the loss variable $L$), one objective is

$$
\min_{\boldsymbol h}\operatorname{ES}_{\alpha}
\big(B_T-A_T(\boldsymbol h)\big)
$$

subject to cost, liquidity and hedge-instrument constraints. This need not produce the same portfolio as the minimum-variance or rate-neutral hedge. Risk measurement and hedging remain coherent only when they refer to the same *economic objective*.

::: {.exercise}
**6A.** A portfolio has rate and spread dollar-duration magnitudes of 60 and 40, respectively. Over one month, rate-change volatility is 50 bp and spread-change volatility is 100 bp; their correlation is **−0.5**. A hedge provides $+h\Delta r$ P&L. Calculate (a) the factor-neutral rate hedge and (b) the minimum-variance hedge. Explain the difference.

::: {.solution}
(a) $h=DD_r=60$. (b) $\operatorname{Cov}(\Delta r,\Delta s)/\operatorname{Var}(\Delta r)=\rho\sigma_s/\sigma_r=-0.5(0.01/0.005)=-1$. Thus $h^*=60+40(-1)=20$. The smaller minimum-variance hedge preserves some rate exposure because its P&L offsets the spread-driven P&L under the stated negative correlation.
:::
:::

::: {.pitfalls}
- Assessing the hedge derivative on its own instead of measuring the combined hedged portfolio.
- Treating a lower VaR as the only legitimate objective, ignoring liabilities and liquidity.
- Assuming linear factor neutrality eliminates nonlinear price, basis or model risk.
- Assuming lower estimated variance guarantees lower tail losses in regime changes.
:::

::: {.reading}
Hull (2022), Chapters 3, 6, 19 and 29 (selected relevant sections); Hull (2018), relevant risk-management chapters; Guide 1, Chapters 4–6.
:::

---

# Summary and Formula Sheet

| Concept | Formula / interpretation |
|---|---|
| First-order factor P&L | $\Delta V\approx\boldsymbol\delta^\top\Delta\boldsymbol Z$ |
| Net hedge sensitivity | $\boldsymbol\delta_{\mathrm{net}}=\boldsymbol\delta_P+H\boldsymbol h$ |
| Factor immunization | $A\boldsymbol\delta_{\mathrm{net}}=\boldsymbol0$ for the selected factors |
| Linear minimum-variance hedge | $\min_{\boldsymbol h}\;\boldsymbol\delta_{\mathrm{net}}^\top\Sigma_Z\boldsymbol\delta_{\mathrm{net}}$ |
| Duration and DV01 | $D_{\mathrm{mod}}=-P^{-1}\partial P/\partial y$, $\mathrm{DV01}=PD_{\mathrm{mod}}10^{-4}$ |
| Bond price approximation | $\Delta P\approx-PD_{\mathrm{mod}}\Delta y+\tfrac12 PC(\Delta y)^2$ |
| Futures duration hedge | Short approximately $\mathrm{DV01}_P/\mathrm{DV01}_{F}$ contracts, with matched units and signs |
| Key-rate immunization | $\boldsymbol k_P+K_H\boldsymbol h=\boldsymbol0$ |
| Rate/spread P&L | $\Delta P\approx-DD_r\Delta r-DD_s\Delta s$ |
| Currency return identity | $1+R_{\mathrm{EUR}}=(1+R_{\mathrm{local}})(1+R_{\mathrm{FX}})$ |
| FX forward, EUR per foreign unit | $F=Se^{(r_{\mathrm{EUR}}-r_{\mathrm{FC}})T}$ |
| Linear cross-hedge ratio | $h^*=\operatorname{Cov}(\Delta S,\Delta F)/\operatorname{Var}(\Delta F)$ |
| Cross-hedge variance reduction | $\rho^2$ under the unconstrained optimal linear hedge assumptions |
| Index futures beta hedge | $N_{\mathrm{short}}=(\beta-\beta^*)V_P/V_F$ |
| Option local revaluation | $\Delta V\approx\delta\Delta S+\tfrac12\Gamma(\Delta S)^2+\nu\Delta\sigma+\Theta\Delta t$ |
| Tracking error against benchmark | $\sqrt{(\beta-1)^2\sigma_B^2+\sigma_\varepsilon^2}$ under an orthogonal single-index residual |
| Short-futures effective sale price | $F_1+b_2$, $b_2=S_2-F_2$ |

**Typical calculator-based examination tasks:** identify hedgeable exposures; calculate DV01 and size futures/swap hedges; distinguish parallel from key-rate immunization; price a currency forward with correct quote orientation; derive a cross-hedge ratio and residual volatility; size index futures to reach a target beta; interpret protective puts and collars; estimate option P&L using Greeks; calculate futures basis, tracking error and remaining spread risk; and contrast factor-neutral, minimum-variance and liability-oriented hedges.

# Literature

- Hull, J. C. (2022). *Options, Futures, and Other Derivatives*, 11th ed. Pearson. Selected material on futures hedging, fixed income, swaps, options, Greeks and risk management.
- Hull, J. C. (2018). *Risk Management and Financial Institutions*, 5th ed. Wiley.
- McNeil, A. J., Frey, R., and Embrechts, P. (2015). *Quantitative Risk Management: Concepts, Techniques and Tools*, revised ed. Princeton University Press.
- *Guide 1 — Quantitative Risk Measurement*, accompanying Block 1 course guide.

*Scope note:* Duration, beta, factor and Greek hedges are local approximations. Real instruments entail contract multipliers, delivery conditions, margin and collateral requirements, transaction costs and nontrivial basis risks. All numerical values are teaching assumptions, not trading recommendations.
