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

**Guide 1 — Quantitative Risk Measurement** developed models for asset returns, portfolio dependence and diversification, Value-at-Risk (VaR), Expected Shortfall (ES) and risk contributions. Guide 2 starts with the same asset-allocation portfolio and asks a practical question: **how can hedging change its return distribution and reduce selected risks?**

We first express all asset returns in the portfolio currency (EUR), then separate local-market and exchange-rate returns. We therefore begin with currency hedging, before turning to interest-rate and credit-risk hedging, equity hedges, basis risk, and the evaluation of hedged portfolio risk. We use **modified duration (MDur)**, DV01, equity beta and option Greeks only where the corresponding instrument calls for them.

The guide assumes prior lectures on derivative pricing, forwards, futures, swaps and options. Worked examples and exercises use stylized assumptions and can be solved with a non-programmable calculator. Values are illustrative, not market quotes.

**Conventions.** Returns are **simple holding-period returns** unless explicitly stated otherwise. The portfolio's base currency is EUR. For derivative positions whose initial value may be zero, a "hedge return" means the derivative's P&L divided by a specified **reference notional or initial portfolio value**—not the percentage return on its initial market value. Interest-rate and credit-spread shocks are measured in decimal units ($1\text{ bp}=0.0001$). The DV01 of a conventional long fixed-rate bond is the positive magnitude of the price loss for a one-basis-point yield rise.

---

# 1 From Risk Measurement to Hedging

::: {.goals}
- Express portfolio returns in the portfolio currency and calculate portfolio risk from weights and return covariances.
- Split foreign-asset returns into local-market and exchange-rate components.
- Recognize why the exact FX return decomposition is nonlinear.
- Explain what a hedge changes and distinguish risk reduction from eliminating a specific exposure.
:::

::: {.keyidea}
**We hedge the risks in portfolio returns.** Start with the asset allocation, identify which market movements drive those returns, and then choose instruments to modify the exposures.
:::

## 1.1 The running EUR 100 million portfolio

Consider the following hypothetical asset allocation, with an initial market value of EUR 100 million. All portfolio returns are measured in **EUR**, even when a security is traded in another currency.

| Asset class | Currency | EUR m | Weight | Equity | Rates | Credit spread | Default | FX |
|---|---|---:|---:|:---:|:---:|:---:|:---:|:---:|
| European equities | EUR | 20 | 20% | ☑ | ☐ | ☐ | ☐ | ☐ |
| US equities | USD | 15 | 15% | ☑ | ☐ | ☐ | ☐ | ☑ |
| Japanese equities | JPY | 5 | 5% | ☑ | ☐ | ☐ | ☐ | ☑ |
| MSCI Emerging Markets equities | EM basket | 5 | 5% | ☑ | ☐ | ☐ | ☐ | ☑ |
| EUR government bonds | EUR | 20 | 20% | ☐ | ☑ | ☐ | ☐ | ☐ |
| US Treasury bonds | USD | 10 | 10% | ☐ | ☑ | ☐ | ☐ | ☑ |
| European investment-grade bonds | EUR | 10 | 10% | ☐ | ☑ | ☑ | ☑ | ☐ |
| European high-yield bonds | EUR | 5 | 5% | ☐ | ☑ | ☑ | ☑ | ☐ |
| US investment-grade bonds | USD | 5 | 5% | ☐ | ☑ | ☑ | ☑ | ☑ |
| US high-yield bonds | USD | 5 | 5% | ☐ | ☑ | ☑ | ☑ | ☑ |
| **Total** | | **100** | **100%** | | | | | |

**Risk-type checkboxes:** ☑ indicates a principal exposure explicitly considered in this guide; ☐ indicates that the risk is not separately modelled for that sleeve in this simplified example. *Rates* means changes in benchmark interest rates; *credit spread* means changes in market credit spreads; *default* means issuer credit-event risk. Even government bonds have some credit risk, and equity prices are influenced by rates and credit conditions—the table is a teaching-level classification, not a complete risk inventory. The FX checks assume unhedged foreign-currency exposure.

The listed currencies indicate the underlying economic currency exposure, not necessarily the exchange currency of a fund or ETF. We treat European equities as EUR-exposed and the emerging-market allocation as a diversified basket of local EM currency exposures. For illustrative interest-rate calculations later in this guide, assume MDur 7 for EUR government bonds, MDur 6 for US Treasuries, rate duration 5 for investment-grade bonds, and rate duration 4 for high-yield bonds. These are stylized inputs, not market estimates.

Let $R_i^{EUR}$ be the **simple EUR return** of asset class $i$ over one holding period, and $w_i$ its weight at the beginning of that period. As in Guide 1,

$$
\boxed{R_P=\sum_{i=1}^{n}w_iR_i^{EUR}=\boldsymbol w^\top\boldsymbol R^{EUR}.}
$$

The corresponding portfolio variance is

$$
\boxed{\sigma_P^2=\boldsymbol w^\top\Sigma_R\boldsymbol w,}
$$

where $\Sigma_R$ is the covariance matrix of **EUR-denominated** asset returns. These equations provide the starting point for both risk measurement and hedging. They describe the return on the initial portfolio over the holding period, before external cash flows or rebalancing.

## 1.2 Local-market returns and currency returns

For foreign investments, the return in EUR reflects **two market movements**: the asset's return in its local currency and the change in that currency against EUR. Define $R_{FX,USD}$ as the simple return on the **EUR value of one USD** (positive when USD appreciates against EUR). Then for a US investment,

$$
\boxed{1+R_i^{EUR}=(1+R_i^{USD})(1+R_{FX,USD}).}
$$

Expanding the product,

$$
\boxed{R_i^{EUR}=R_i^{USD}+R_{FX,USD}+R_i^{USD}R_{FX,USD}.}
$$

This relationship is **exact for simple returns**. Its interaction term shows that even the first decomposition of portfolio returns is not quite linear. For small movements, however,

$$
R_i^{EUR}\approx R_i^{USD}+R_{FX,USD}.
$$

::: {.example title="Local return and currency return"}
US equities gain 10% in USD, but the USD loses 5% against EUR. Their EUR return is

$$
(1+0.10)(1-0.05)-1=\boxed{4.5\%},
$$

rather than the 5% obtained by simply adding the returns. The approximation differs by the $-0.5$ percentage-point interaction term.
:::

In our portfolio, US equities (EUR 15m), US Treasuries (EUR 10m), US investment-grade bonds (EUR 5m) and US high-yield bonds (EUR 5m) have different **local-market risks**, but all are exposed to the USD. Their initial combined USD exposure is **EUR 35m**. Japanese equities add EUR 5m of JPY exposure, while the EUR 5m MSCI Emerging Markets sleeve introduces a basket of emerging-market currency exposures. Thus, currency risk cuts across asset classes.

The same idea will recur in fixed income: a bond's return responds to interest-rate changes and, for corporate bonds, credit-spread changes. These components are generally **approximations**, not exact additive return identities.

## 1.3 From portfolio returns to hedging

A hedge adds a new position whose gains and losses partly offset a selected source of risk. If $R_H$ denotes the **P&L of one unit of hedge exposure, normalized by a specified reference notional**, we can write the hedged portfolio return as

$$
\boxed{R_{P,H}=R_P+hR_H,}
$$

where $h$ is the signed hedge exposure relative to the initial portfolio value. This is a return-accounting identity under a consistent normalization and an unchanged initial portfolio reference value; it does not mean that derivatives necessarily have a meaningful return on their own initial market value.

Two common objectives are:

- **Exposure hedging (immunization):** offset a specified source of risk, such as currency exposure, portfolio beta or interest-rate sensitivity.
- **Risk-minimizing hedging:** choose the hedge to reduce a risk measure of the **combined portfolio**, such as volatility, VaR or ES.

For a linear hedge and unconstrained variance minimization,

$$
\boxed{h^*=-\frac{\operatorname{Cov}(R_P,R_H)}{\operatorname{Var}(R_H)}.}
$$

The sign of $h^*$ determines whether the hedge is long or short. Importantly, **removing one exposure need not reduce total portfolio risk**: that exposure may previously have offset other losses.

::: {.example title="A hedge can remove protection"}
Suppose equity markets fall, while government-bond yields decline and the USD strengthens against EUR. Equity returns are negative, but long government bonds may benefit from the decline in yields and unhedged USD assets benefit from currency appreciation. A full rates or currency hedge could remove some of these gains in this scenario. Whether the hedge is useful therefore depends on the objective, including any liability or currency-risk limits.
:::

We will introduce the relevant instrument-specific quantities—**modified duration (MDur), DV01, beta and option Greeks**—when calculating hedges in the following chapters. We do not need a separate general portfolio-valuation model to establish the return-based framework.

::: {.exercise}
**1A.** A EUR investor holds EUR 8m of US equities and EUR 12m of US Treasury bonds, with unchanged local-currency prices. (a) What is the combined initial USD exposure? (b) What happens to the EUR value if the USD depreciates 4%? (c) Would fully hedging USD necessarily reduce the overall portfolio volatility?

**1B.** US equities rise 6% locally while USD depreciates 3% against EUR. Calculate the exact EUR return and compare it with the first-order approximation.

::: {.solution}
**1A.** (a) EUR 20m. (b) EUR $20\times(-0.04)=-0.80$m, because the local-currency prices are fixed. (c) Not necessarily: correlations with other returns matter.

**1B.** $(1.06)(0.97)-1=0.0282=\boxed{2.82\%}$. The additive approximation is $6\%-3\%=3\%$, overstating the exact result by 0.18 percentage points.
:::
:::

::: {.pitfalls}
- Mixing local-currency returns with EUR-denominated portfolio returns.
- Using log-return addition as if it were the exact identity for **simple** returns.
- Double-counting the USD exposure in US equities and US Treasuries.
- Assuming a factor-neutral hedge must reduce total portfolio risk.
- Treating a futures contract's P&L divided by its initial market value as a useful return definition.
:::

::: {.reading}
Guide 1, Chapters 2–4 and 6; Hull (2022), Chapter 3 (hedging with futures).
:::

---

# 2 Foreign-Exchange Hedging and Cross-Hedging

::: {.goals}
- Aggregate foreign-currency exposure across asset classes.
- Derive the appropriate FX forward rate from covered interest parity and the quote convention.
- Explain hedge notional drift and currency basis risks.
- Derive a minimum-variance cross-hedge ratio.
:::

::: {.keyidea}
**An FX forward can neutralize a currency sensitivity, but its forward points are not an additional trading fee.** Cross-hedging uses an imperfectly related instrument and therefore leaves basis risk.
:::

## 2.1 Currency exposure and forward pricing


## 2.1 Currency exposure and forward pricing

Chapter 1 established that the EUR return of a foreign investment combines its local-market return and its FX return:

$$
1+R_i^{EUR}=(1+R_i^{local})(1+R_i^{FX}).
$$

**Currency hedging is therefore our first practical application of return decomposition.** We aim to offset some or all of the FX component while retaining the underlying local-market exposure. A fixed FX forward hedge exactly offsets a fixed foreign-currency cash amount at maturity; it does not perfectly hedge a security whose foreign-currency value changes over time.



## 2.1 Currency exposure and forward pricing

Chapter 1 established that the EUR return of a foreign investment combines its local-market return and its FX return:

$$
1+R_i^{EUR}=(1+R_i^{local})(1+R_i^{FX}).
$$

**Currency hedging is therefore our first practical application of return decomposition.** We aim to offset some or all of the FX component while retaining the underlying local-market exposure. A fixed FX forward hedge exactly offsets a fixed foreign-currency cash amount at maturity; it does not perfectly hedge a security whose foreign-currency value changes over time.

### Covered interest parity

Let $S$ denote the **EUR price of one foreign-currency unit** (EUR per USD, for example). Thus, an increase in $S$ represents an appreciation of the foreign currency against EUR.

An FX forward can be replicated by borrowing one currency, exchanging it at the spot rate, and investing in the other currency. Under frictionless market conditions, the two strategies must deliver the same amount at maturity.

![Covered Interest Parity](fx_forward_parity_square_annual_compounding.svg)

Let $r_{EUR}$ and $r_{FC}$ denote **simple annualized interest rates**, and $T$ the time to maturity in years. Assuming the same accrual convention for both currencies, covered interest parity implies

$$
S(1+r_{EUR}T)=F(1+r_{FC}T).
$$

Solving for the forward exchange rate gives

$$
\boxed{
F_{\mathrm{EUR/FC}}
=S_{\mathrm{EUR/FC}}
\frac{1+r_{EUR}T}{1+r_{FC}T}.
}
$$

The market usually quotes **EUR/USD as USD per EUR**, the inverse of our $S$. In that market convention, invert both spot and forward quotes.

::: {.example title="A USD forward"}

Suppose the market EUR/USD spot quote is 1.10 USD/EUR, so

$$
S=\frac{1}{1.10}=0.90909\ \text{EUR per USD}.
$$

Let the annualized interest rates be $r_{EUR}=2\%$ and $r_{USD}=4\%$, with a maturity of $T=1$ year.

The forward rate is

$$
F_{\mathrm{EUR\ per\ USD}}
=0.90909\frac{1+0.02}{1+0.04}
\approx\boxed{0.89161\ \text{EUR per USD}}.
$$

In the usual market quotation, this corresponds to

$$
\frac{1}{F}\approx\boxed{1.1216\ \text{USD per EUR}}.
$$

Selling USD forward therefore locks in fewer EUR per USD than today's spot rate. This forward discount reflects the interest-rate differential, not a separate transaction fee.

For a three-month forward, the same formula applies with $T=0.25$:

$$
F=0.90909
\frac{1+0.02(0.25)}{1+0.04(0.25)}
\approx0.90459\ \text{EUR per USD}.
$$

The forward points are determined by the relative funding rates, while transaction costs, collateral requirements and possible cross-currency basis effects may affect actual market pricing.

:::

## 2.2 Choosing a currency hedge ratio

The running portfolio has EUR 35m USD exposure: EUR 15m US equities, EUR 10m Treasuries, EUR 5m investment-grade bonds and EUR 5m high-yield bonds. Suppose the policy hedges all USD bond exposure and half the US equity exposure. At today's spot, the initial FX hedge is $10+5+5+0.5\times15=\text{EUR }27.5$m equivalent, which at EUR/USD 1.10 corresponds to **USD 30.25m sold forward**. The remaining first-order USD exposure is EUR 7.5m. The JPY and emerging-market currency exposures remain unhedged in this example.

A fixed foreign-currency forward notional does not perfectly hedge a changing equity exposure indefinitely: changes in equity value modify its currency exposure. The hedge needs periodic rebalancing, and the forward's mark-to-market generates cash, collateral or settlement flows.

## 2.3 Cross-hedging and residual FX risk

Let $R_A$ be the return on the exposure to be hedged and $R_H$ the P&L return of a **long proxy hedge**, both defined on comparable reference notionals. If $h$ is the amount **sold short** per unit of exposure, the residual return is

$$
R_{\mathrm{res}}=R_A-hR_H.
$$

Minimizing its variance yields

$$
\boxed{h^*=\frac{\operatorname{Cov}(R_A,R_H)}{\operatorname{Var}(R_H)}
=\rho\frac{\sigma_A}{\sigma_H}.}
$$

The theoretically eliminated fraction of variance is $\rho^2$ **for this unconstrained linear hedge and stable population moments**. If $\rho$ is negative, the minimum-variance position is a *long*, not short, hedge instrument under our convention. For a portfolio exposure $Q_A$ and hedge reference notional $Q_H$ per contract, the number sold is $N=h^*Q_A/Q_H$, provided the return normalizations and contract multipliers are consistent.

::: {.example title="Proxy-currency hedge"}
An exposure of EUR 10m has 12% volatility; a liquid proxy contract has 10% volatility; correlation is 0.8. With EUR 125,000 exposure-equivalent per contract,

$$
h^*=0.8\frac{0.12}{0.10}=0.96,\qquad
N=0.96\frac{10{,}000{,}000}{125{,}000}=76.8.
$$

Short approximately **77 proxy contracts**. Variance reduction is $0.8^2=64\%$, leaving $12\%\sqrt{1-0.64}=7.2\%$ volatility for the **original exposure**, under the same assumptions. This residual is **basis risk**; it does not disappear merely because the original currency exposure is fully notionally covered.
:::

::: {.exercise}
**2A.** The EUR/USD spot quote is 1.10 USD/EUR, $r_{EUR}=2\%$, $r_{USD}=4\%$, and maturity is three months. Find the forward quoted in USD/EUR. What is the approximate contractual USD amount sold forward to hedge a EUR 5m-equivalent USD exposure at today's spot?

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

# 3 Interest-Rate and Credit-Risk Hedging

::: {.goals}
- Distinguish a bond's yield-to-maturity from the yield curve used to value its cash flows.
- Calculate duration, DV01, convexity and key-rate sensitivities.
- Size first-order interest-rate hedges with bond futures or swaps, using correct signs and contract units.
- Separate benchmark-rate risk from credit-spread and default risk.
- Identify residual risks after interest-rate and credit hedging.
:::

::: {.keyidea}
**Modified duration measures the first-order response of a bond's return to a yield change.** Matching its monetary equivalent for a hedge neutralizes one approximation to interest-rate risk, not the entire bond portfolio. Yield-curve shape, spread movements, defaults, convexity and futures delivery options create distinct residual exposures.
:::

## 3.1 Bond returns, duration and the yield curve

Having separated local returns from currency returns, we now examine a second source of portfolio risk: how **bond returns respond to changes in yields and credit spreads**. A fixed-income claim is a sequence of dated cash flows. A simplified bond price based on one yield-to-maturity $y$, with compatible annual compounding, is

$$
P(y)=\sum_{i=1}^{n}\frac{CF_i}{(1+y)^{t_i}}.
$$

A **yield-to-maturity** is the internal rate of return of a bond's promised cash flows; it is not the same object as the collection of maturity-specific discount rates that forms a **zero-coupon yield curve**. Curve shifts may change level, slope or curvature.

Modified duration (**MDur**) and price convexity under the selected yield convention are

$$
\mathrm{MDur}=-\frac1P\frac{\partial P}{\partial y},
\qquad
C=\frac1P\frac{\partial^2P}{\partial y^2}.
$$

For a small yield change, the **bond return** is approximately

$$
\boxed{R_{\mathrm{bond}}\approx-\mathrm{MDur}\,\Delta y+\tfrac12 C(\Delta y)^2.}
$$

This is the natural return-based description of interest-rate risk. To size a real futures or swap position, we also need the monetary sensitivity: **dollar duration** $DD=P\,\mathrm{MDur}$ and **DV01** $=P\,\mathrm{MDur}\times10^{-4}$, in currency per basis point. For a conventional long bond, a +1 bp yield rise produces approximately **$-\mathrm{DV01}$** of P&L. DV01 means *Dollar Value of One Basis Point* (the currency need not actually be USD).

For a EUR 20m government-bond sleeve with MDur 7, the return for a +40 bp yield shock is approximately $-7(0.004)=-2.8\%$, or EUR $-0.56$m. Its DV01 is EUR 14,000/bp. The EUR 10m investment-grade sleeve, with assumed rate duration 5, adds EUR 5,000/bp; the EUR 5m high-yield sleeve, with assumed rate duration 4, adds EUR 2,000/bp. Hence total EUR benchmark-rate DV01 is **EUR 21,000/bp**. Credit-spread sensitivities are accounted for separately. US bonds have USD yield-curve exposures and are not included in this EUR-rate DV01.

## 3.2 Parallel and nonparallel curve hedges

Interest rates at different maturities need not move together. Rather than use just one yield change, approximate the bond return by several tenor-specific changes:

$$
\boxed{R_{\mathrm{bond}}\approx-\sum_j\mathrm{KRD}_j\,\Delta y_j,}
$$

where $\mathrm{KRD}_j$ is the **key-rate duration** for tenor $j$, defined using a specified curve-bumping convention. Multiplying by the bond's market value converts each term into monetary P&L for hedge sizing. A parallel shift sets each key-rate change equal. A steepening or flattening changes different maturities differently. Level, slope and curvature can serve as alternative curve-factor representations. An aggregate DV01 cannot identify which part of the curve generates a given loss.

## 3.3 Hedging duration with futures and swaps

If a futures contract has price-equivalent DV01 $d_F>0$, short approximately

$$
N_{\mathrm{short}}=\frac{\mathrm{DV01}_P}{d_F}
$$

contracts for a first-order parallel-shift hedge. For example, a EUR rate DV01 of EUR 21,000 and a hypothetical futures-equivalent DV01 of EUR 104 imply $21{,}000/104=201.92$: **short about 202 contracts**.

For a deliverable government-bond future, $d_F$ must reflect the **cheapest-to-deliver (CTD)** bond and the applicable conversion factor. A common first approximation is

$$
\mathrm{DV01}_{F}\approx\frac{\mathrm{DV01}_{\mathrm{CTD}}}{\mathrm{conversion\ factor}},
$$

with consistent contract units. A simple futures *price times modified duration* calculation may be an illustration, but is not a substitute for CTD-based DV01 in an actual hedge. CTD switches and basis changes can alter effective sensitivity.

### Swaps

A **payer** interest-rate swap (pay fixed, receive floating) typically gains in value as rates rise and therefore offsets long fixed-rate bond duration. Size the swap by the **DV01 of the whole swap**, not merely the duration of the fixed leg unless the floating-leg effect is negligible under the chosen risk definition. If a 10-year payer swap supplies EUR 8,048 of offsetting DV01 per EUR 10m notional, a EUR 21,000 portfolio DV01 requires roughly $21{,}000/8{,}048\times\text{EUR }10\text{m}=\text{EUR }26.1\text{m}$ payer notional.

## 3.4 Key-rate immunization

A parallel duration hedge offsets only the response to a parallel yield move. To address **nonparallel changes**, match the portfolio's key-rate DV01 at several tenors with appropriately selected instruments.

For example, if the portfolio loses EUR 8,000 for a +1 bp move at five years and EUR 12,000 for the same move at ten years, the hedge needs offsetting gains of EUR 8,000/bp and EUR 12,000/bp, respectively. Matching the sum of those two figures alone would not ensure matching at both maturities.

With too few hedge instruments, exact key-rate matching may be impossible. One can then choose positions that minimize the variance of the **remaining yield-driven portfolio return**, using the covariance of yield changes. This is a *minimum-variance curve hedge*, not exact immunization. Both approaches are local approximations: duration and convexity change when yields move.

::: {.example title="A two-tenor immunization"}
Suppose a portfolio loses EUR 8,000 for a +1 bp move at 5 years and EUR 12,000 for +1 bp at 10 years. One **long** five-year bond future loses EUR 100 for a +1 bp five-year yield rise, while one **long** ten-year bond future loses EUR 150 for a +1 bp ten-year yield rise. Assuming negligible cross-sensitivities, **short 80 contracts of each** offsets the portfolio's negative rate sensitivities. Always establish the instrument's P&L sign before interpreting a contract ratio.
:::

## 3.5 Credit spreads, defaults and credit hedges

A useful **approximate** corporate-yield decomposition is

$$
y_{\mathrm{corp}}\approx y_{\mathrm{benchmark}}+s.
$$

Changes in benchmark yields and credit spreads affect the **bond return** separately. If $\mathrm{MDur}_r$ is its rate duration and $\mathrm{SDur}$ its spread duration, then

$$
\boxed{R_{\mathrm{bond}}\approx-\mathrm{MDur}_r\Delta r-\mathrm{SDur}\Delta s.}
$$

For hedge sizing, multiply by the bond's value $P$ to obtain $\Delta P\approx-P\,\mathrm{MDur}_r\Delta r-P\,\mathrm{SDur}\Delta s$. This is a first-order mark-to-market approximation, not a model of discrete default losses.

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

The US-yield and EUR/USD exposures are distinct even though they belong to one security. As in Chapters 1 and 2, their exact combination includes a return interaction: $(1-0.03)(1-0.02)-1=-4.94\%$, rather than the first-order $-5\%$.
:::

### Credit derivatives and residual risk

A single-name CDS can transfer certain defined credit-event risks of a reference entity, subject to contract terms, maturity, recovery and counterparty considerations. CDS indices (e.g. iTraxx or CDX) can hedge broad market credit-spread exposure but leave **issuer, sector, maturity, recovery and spread-basis risks**. Neither the absence of a perfect single-name contract nor the use of a CDS index implies that credit risk can only be measured; rather, exposure can sometimes be partially reduced with a proxy hedge.

::: {.exercise}
**3A.** A EUR 20m government-bond portfolio has modified duration 7. Compute its DV01 and first-order P&L if yields increase 40 bp.

**3B.** A EUR 5m corporate-bond position has rate duration 4 and spread duration 3.5. The benchmark yield falls 20 bp while the spread widens 60 bp. Compute the rate and spread contributions separately and their total.

**3C.** A EUR 5m long-duration bond sleeve has duration 5. One conventional *long* bond-futures contract loses EUR 125 for a +1 bp rise in the relevant yield. How many contracts and in which direction neutralize the parallel-rate DV01?

::: {.solution}
**3A.** $\mathrm{DV01}=20{,}000{,}000(7)(0.0001)=\text{EUR }14{,}000/\mathrm{bp}$. The first-order P&L is $-20(7)(0.004)=\boxed{-\text{EUR }0.56\text{m}}$.

**3B.** Rate P&L: $-5(4)(-0.002)=+\text{EUR }0.040\text{m}$. Spread P&L: $-5(3.5)(0.006)=-\text{EUR }0.105\text{m}$. Total: $\boxed{-\text{EUR }0.065\text{m}}$.

**3C.** Portfolio DV01 is $5{,}000{,}000(5)10^{-4}=\text{EUR }2{,}500/\mathrm{bp}$. The hedge is **short 20 futures**. Curve, spread, basis and convexity risk may remain.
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

For the EUR 20m European equity sleeve with beta 1 and Euro Stoxx future value EUR 55,000, targeting beta 0.5 requires $0.5\times20m/55{,}000=181.82$: **short approximately 182 contracts**.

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

## 6.1 Exposure neutrality versus variance minimization

Consider a corporate-bond position whose **return** responds to changes in the benchmark yield $\Delta r$ and credit spread $\Delta s$:

$$
R_B\approx-\mathrm{MDur}_r\Delta r-\mathrm{SDur}\Delta s.
$$

Suppose a rate hedge contributes $+h\Delta r$ to the **return on the same initial portfolio value**. Then

$$
\boxed{R_{B,H}\approx-(\mathrm{MDur}_r-h)\Delta r-\mathrm{SDur}\Delta s.}
$$

A **rate-neutral hedge** sets $h=\mathrm{MDur}_r$. In contrast, the **minimum-variance hedge** is

$$
\boxed{h^*=\mathrm{MDur}_r+\mathrm{SDur}\frac{\operatorname{Cov}(\Delta r,\Delta s)}{\operatorname{Var}(\Delta r)}.}
$$

The difference reflects the covariance of benchmark rates and spreads. If rate movements tend to offset spread losses, removing all rate exposure can make the combined return more volatile.

::: {.example title="Immunization can increase risk"}
Take $\mathrm{MDur}_r=6$, $\mathrm{SDur}=4$, one-month $\sigma_r=0.005$ (50 bp), $\sigma_s=0.010$ (100 bp), and correlation $\rho_{r,s}=-0.5$. Then

$$
h^*=6+4\left[-0.5\frac{0.010}{0.005}\right]=\boxed{2}.
$$

Rate neutrality requires $h=6$, while variance minimization gives $h=2$. With negatively correlated rate and spread changes, a residual rate exposure partly diversifies spread risk.
:::

## 6.2 Comparing hedges using volatility, VaR and ES

An effective hedge is judged by the **return distribution of the combined portfolio**, not the isolated derivative P&L. Use the same example as in Section 6.1, with mean-zero, jointly normal changes in rates and spreads. Compare no hedge ($h=0$), rate neutrality ($h=6$), and minimum variance ($h=2$).

The one-month return volatility is

$$
\boxed{
\sigma(h)=\sqrt{(h-6)^2\sigma_r^2+4^2\sigma_s^2
-2(h-6)4\operatorname{Cov}(\Delta r,\Delta s)}.
}
$$

Under the normal model with zero mean, relative $\mathrm{VaR}_{0.99}=2.326\sigma$ and $\mathrm{ES}_{0.975}\approx2.338\sigma$. Thus:

| Hedge | $h$ | One-month return volatility | 99% relative VaR | 97.5% relative ES |
|---|---:|---:|---:|---:|
| Unhedged | 0 | 3.61% | 8.39% | 8.43% |
| Rate-neutral | 6 | 4.00% | 9.31% | 9.35% |
| Minimum variance | 2 | 3.46% | 8.06% | 8.10% |

If the position is worth EUR 10m, the unhedged one-month P&L volatility is approximately EUR 0.361m; its 99% VaR is approximately EUR 0.839m. Multiplying **relative risk by the initial market value** is all that is needed to move between return risk and monetary risk.

**The rate-neutral hedge increases asset-only volatility and normal VaR/ES here**, because it removes the diversifying rate exposure. This does not imply that liability-matching or mandate-driven hedges are inappropriate.

For the running EUR 100m asset allocation, a complete risk comparison would additionally require assumptions about the **joint distribution of its EUR-denominated asset returns** and hedge P&L. Without those assumptions, a precise before-and-after VaR or ES is not determined.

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
**6A.** A bond sleeve has rate MDur 6 and spread duration 4. Over one month, rate-change volatility is 50 bp and spread-change volatility is 100 bp; their correlation is **−0.5**. A hedge contributes $+h\Delta r$ to the sleeve's return. Calculate (a) the rate-neutral hedge and (b) the minimum-variance hedge. Explain the difference.

::: {.solution}
(a) $h=\mathrm{MDur}_r=6$. (b) $\operatorname{Cov}(\Delta r,\Delta s)/\operatorname{Var}(\Delta r)=\rho\sigma_s/\sigma_r=-0.5(0.01/0.005)=-1$. Thus $h^*=6+4(-1)=2$. The smaller hedge retains some rate exposure because it offsets spread-driven return fluctuations under the stated negative correlation.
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
| Simple EUR portfolio return | $R_P=\boldsymbol w^\top\boldsymbol R^{EUR}$ |
| Portfolio variance | $\sigma_P^2=\boldsymbol w^\top\Sigma_R\boldsymbol w$ |
| Foreign-asset return (exact) | $1+R^{EUR}=(1+R^{local})(1+R^{FX})$ |
| Foreign-asset return (first order) | $R^{EUR}\approx R^{local}+R^{FX}$ |
| Hedged portfolio return | $R_{P,H}=R_P+hR_H$ with agreed hedge-notional normalization |
| Minimum-variance linear hedge | $h^*=-\operatorname{Cov}(R_P,R_H)/\operatorname{Var}(R_H)$ (signed long position) |
| Modified duration (MDur) | $\mathrm{MDur}=-P^{-1}\partial P/\partial y$ |
| Bond return approximation | $R_{bond}\approx-\mathrm{MDur}\,\Delta y+\tfrac12C(\Delta y)^2$ |
| DV01 | $P\,\mathrm{MDur}\times10^{-4}$ (currency per bp) |
| Futures duration hedge | Short approximately $\mathrm{DV01}_P/\mathrm{DV01}_F$ contracts, with matched units and signs |
| Key-rate return approximation | $R_{bond}\approx-\sum_j\mathrm{KRD}_j\Delta y_j$ |
| Rate and spread return | $R_{bond}\approx-\mathrm{MDur}_r\Delta r-\mathrm{SDur}\Delta s$ |
| FX forward, EUR per foreign unit | $F=Se^{(r_{EUR}-r_{FC})T}$ |
| Linear short cross-hedge ratio | $h^*=\operatorname{Cov}(R_A,R_H)/\operatorname{Var}(R_H)$ |
| Cross-hedge variance reduction | $\rho^2$ under the unconstrained optimal linear hedge assumptions |
| Index futures beta hedge | $N_{short}=(\beta-\beta^*)V_P/V_F$ |
| Option local revaluation | $\Delta V\approx\delta\Delta S+\tfrac12\Gamma(\Delta S)^2+\nu\Delta\sigma+\Theta\Delta t$ |
| Tracking error against benchmark | $\sqrt{(\beta-1)^2\sigma_B^2+\sigma_\varepsilon^2}$ for an orthogonal single-index residual |
| Short-futures effective sale price | $F_1+b_2$, $b_2=S_2-F_2$ |

**Typical calculator-based examination tasks:** calculate portfolio risk from EUR returns; decompose simple foreign-asset returns into local and FX components; calculate MDur, DV01 and size futures/swap hedges; distinguish parallel from key-rate immunization; price a currency forward with correct quote orientation; derive a cross-hedge ratio and residual volatility; size index futures to reach a target beta; interpret protective puts and collars; estimate option P&L using Greeks; calculate futures basis, tracking error and remaining spread risk; and contrast exposure-neutral, minimum-variance and liability-oriented hedges.

# Literature

- Hull, J. C. (2022). *Options, Futures, and Other Derivatives*, 11th ed. Pearson. Selected material on futures hedging, fixed income, swaps, options, Greeks and risk management.
- Hull, J. C. (2018). *Risk Management and Financial Institutions*, 5th ed. Wiley.
- McNeil, A. J., Frey, R., and Embrechts, P. (2015). *Quantitative Risk Management: Concepts, Techniques and Tools*, revised ed. Princeton University Press.
- *Guide 1 — Quantitative Risk Measurement*, accompanying Block 1 course guide.

*Scope note:* Duration, beta, factor and Greek hedges are local approximations. Real instruments entail contract multipliers, delivery conditions, margin and collateral requirements, transaction costs and nontrivial basis risks. All numerical values are teaching assumptions, not trading recommendations.
