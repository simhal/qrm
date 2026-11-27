---
title: "Hedging Strategies and Risk Immunization"
subtitle: "Block 2 · Course guide"
course: "Quantitative Risk Management and Derivative Pricing"
date: "Draft · November 2026"
author: "Dr. Simon Haller"
lang: en
---

## How to use this guide

This guide accompanies **Block 2: Hedging Strategies** and builds on **Block 1: Quantitative Risk Measurement**. Block 1 developed portfolio loss distributions, covariance-based risk, VaR, Expected Shortfall (ES), factor sensitivities and Euler risk contributions. Earlier lectures introduced arbitrage-free pricing, self-financing strategies, put–call parity and models of financial time series. Here we use those ideas to **change a portfolio's risk**, rather than merely measure it.

The running example is a **EUR 100 million multi-asset portfolio**. It is deliberately simplified: prices, correlations, volatilities and durations are **illustrative assumptions**, not live market quotes. Each unit contains learning goals, a key idea, a worked example, a calculator-friendly exercise with solution, common pitfalls and reading. Signs and units are stated explicitly.

**Conventions.** Portfolio profit and loss is $\Delta V$; loss is $L=-\Delta V$ (positive denotes a loss). Interest-rate and spread changes are decimals: $1\text{ bp}=0.0001$. A positive DV01 is the *magnitude of the price loss* for a 1 bp yield increase on a conventional long fixed-rate bond. Hedge contracts are signed when needed: positive means long, negative short. We explicitly distinguish a **factor-neutral hedge** from a **minimum-variance hedge**.

### A common mathematical framework

Let $\boldsymbol X$ collect risk-factor changes over a chosen horizon and let $\boldsymbol\delta_P$ be a vector of **signed** monetary sensitivities of the current portfolio. For small changes,

$$
\Delta V_P\approx\boldsymbol\delta_P^\top\Delta\boldsymbol X.
$$

If $H$ contains the signed factor sensitivities of one unit of each hedge instrument, and $\boldsymbol h$ their signed quantities, then

$$
\boxed{\boldsymbol\delta_{\mathrm{net}}=\boldsymbol\delta_P+H\boldsymbol h,\qquad
\Delta V_{\mathrm{hedged}}\approx\boldsymbol\delta_{\mathrm{net}}^\top\Delta\boldsymbol X.}
$$

Two objectives are possible:

- **Factor immunization:** set selected components of $\boldsymbol\delta_{\mathrm{net}}$ to zero or a specified target. This is a sensitivity constraint, *not* a guarantee of zero losses.
- **Minimum-variance hedging:** minimize $\boldsymbol\delta_{\mathrm{net}}^\top\Sigma_X\boldsymbol\delta_{\mathrm{net}}$. This may leave a targeted factor exposure because it exploits correlations among factors.

The appropriate choice depends on the institution's liabilities, mandate, constraints and risk measure. A hedge can reduce an isolated exposure while **increasing total asset-portfolio volatility or VaR** if that exposure previously diversified other risks.

## 1 Hedging objectives and the starting portfolio

::: {.goals}
- Map positions to market risk factors, including currency exposures shared across asset classes.
- Distinguish replication, factor immunization and minimum-variance hedging.
- Interpret risk contributions without treating them as automatic hedge instructions.
- Explain why a hedge can increase portfolio risk.
:::

::: {.keyidea}
**A hedge modifies an exposure, not the market factor.** The objective must be specified *before* selecting a derivative: eliminate a sensitivity, reduce a loss quantile, stabilize an asset–liability surplus, or satisfy a risk limit.
:::

### 1.1 The running EUR 100 million allocation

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

$X$ denotes a **simple return or currency appreciation in EUR terms**, rather than a log return. The expression is **first order**: it omits cross-products between local and currency returns, interim income, convexity and changes in sensitivities. The USD exposure of EUR 35m consists of US equities (20) **plus** Treasuries (15).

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

### 1.2 Objectives before instruments

| Objective | Illustrative target | How success is assessed |
|---|---|---|
| Immunize one factor | $\delta_{\mathrm{EUR\ rate}}^{\mathrm{net}}=0$ | Residual DV01 or key-rate DV01 |
| Lower overall risk | Minimize $\operatorname{Var}(\Delta V)$ | Hedged portfolio volatility, VaR, ES |
| Liability matching | Reduce asset–liability surplus sensitivity | Surplus DV01 / ALM loss distribution |
| Preserve downside with upside | Buy an option-based hedge | Payoff floor, premium, tail risk |
| Control benchmark exposure | Reduce beta from 1.0 to 0.5 | Residual beta and tracking error |

**Hedging versus speculation.** Selling a bond future can be a hedge against an existing long-duration portfolio or a speculative short-duration position. A derivative's classification depends on the combined exposure and purpose, not its name. **Replication** is stronger than typical risk reduction: under ideal conditions a self-financing strategy replicates an entire contingent payoff, whereas factor immunization usually only cancels a local sensitivity.

::: {.exercise}
**Exercise 1.** A EUR investor holds EUR 8m of US equities and EUR 12m of US Treasury bonds, both unhedged. (a) What is the first-order USD/EUR sensitivity? (b) What is the approximate P&L from a 4% USD depreciation, holding local asset values fixed? (c) If USD appreciation usually cushions equity losses, will a full currency hedge necessarily lower total portfolio volatility?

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
Hull (2022), Chapter 3 (hedging with futures); McNeil, Frey and Embrechts (2015), risk-factor mapping and risk aggregation; Guide 1, Units 6–7.
:::

## 2 Interest-rate hedging and immunization

::: {.goals}
- Calculate modified duration, DV01 and convexity-based approximations.
- Size bond futures and swap hedges with consistent signs and units.
- Distinguish parallel-shift duration matching from key-rate immunization.
- Identify residual spread and convexity exposures.
:::

::: {.keyidea}
**Duration matching neutralizes a specified first-order interest-rate sensitivity.** It does not eliminate nonparallel curve movements, changes in delivery options, spread risk or nonlinear repricing.
:::

### 2.1 Duration, DV01 and convexity

For bond price $P(y)$ and yield $y$,

$$
D_{\mathrm{mod}}=-\frac1P\frac{\partial P}{\partial y},\qquad
\mathrm{DV01}=P D_{\mathrm{mod}}10^{-4}.
$$

With $C=(1/P)\partial^2P/\partial y^2$,

$$
\boxed{\Delta P\approx-PD_{\mathrm{mod}}\Delta y+\tfrac12 PC(\Delta y)^2.}
$$

For a EUR 20m government bond sleeve with modified duration 7, DV01 is $20{,}000{,}000\times7\times10^{-4}=\text{EUR }14{,}000$ per bp. The EUR 10m corporate sleeve with rate duration 5 adds EUR 5,000/bp: combined EUR *rate* DV01 is EUR 19,000/bp. The credit spread sensitivity of the corporate sleeve remains a separate EUR 5,000/bp.

![Price of a 10-year 9% coupon bond as a function of its yield (solid) and the duration estimate at 9% (dashed, $D_{mod} = 6.42$). The gap grows with the size of the yield change.](guides/figures/duration_convexity.svg)

A duration hedge has the opposite **signed** change in value to that of the underlying bonds. Thus a long fixed-rate bond portfolio (losses when yields rise) can be hedged by **shorting bond futures** or **paying fixed in a swap** (receiving floating).

### 2.2 Hedge sizing and practical bond futures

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

#### Swaps

A **payer** interest-rate swap (pay fixed, receive floating) typically gains in value as rates rise and therefore offsets long fixed-rate bond duration. Size the swap by the **DV01 of the whole swap**, not merely the duration of the fixed leg unless the floating-leg effect is negligible under the chosen risk definition. If a 10-year payer swap supplies EUR 8,048 of offsetting DV01 per EUR 10m notional, a EUR 19,000 portfolio DV01 requires roughly $19{,}000/8{,}048\times\text{EUR }10\text{m}=\text{EUR }23.6\text{m}$ payer notional.

### 2.3 Key-rate immunization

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
Suppose a portfolio loses EUR 8,000 for a +1 bp move at 5 years and EUR 12,000 for +1 bp at 10 years. A signed position in a 5-year hedge contract gains EUR 100 per contract for a +1 bp 5-year movement; a signed position in a 10-year contract gains EUR 150 per contract for a +1 bp 10-year movement. Assuming negligible cross-sensitivities, **long 80 of the defined rate-gain contracts and long 80 of the other** eliminate the two exposures. In practice, if those are conventional *long bond futures* (which lose when yields rise), the corresponding trade is **short 80 of each**. Always establish the instrument's P&L sign before interpreting a numerical contract ratio.
:::

::: {.exercise}
**Exercise 2.** A bond portfolio has value EUR 5m and duration 5. One conventional bond futures contract has a **positive quoted magnitude** DV01 of EUR 125, meaning a *long* contract loses EUR 125 when the relevant yield rises 1 bp. Calculate portfolio DV01, number of contracts and trade direction. What risk remains if corporate spreads rise?

::: {.solution}
Portfolio DV01 $=5{,}000{,}000\times5\times10^{-4}=\text{EUR }2{,}500$/bp. Short $2{,}500/125=20$ futures. The hedge removes the specified first-order *rate* exposure; any credit-spread duration remains, along with curve mismatch, basis and convexity risk.
:::
:::

::: {.pitfalls}
- Confusing a EUR amount per bp with a duration in years or a futures quote multiplier.
- Using the swap fixed leg's DV01 rather than the full swap's net DV01.
- Assuming short Bund futures immunize every EUR credit or sovereign spread.
- Calling a parallel-DV01 match an exact yield-curve hedge.
:::

::: {.reading}
Hull (2022), Chapters 6 (interest-rate futures), 7 (swaps) and relevant duration and convexity sections; Guide 1, Unit 6.
:::

## 3 Foreign-exchange hedging and cross-hedging

::: {.goals}
- Aggregate foreign-currency exposure across asset classes.
- Derive the appropriate FX forward rate from covered interest parity and the quote convention.
- Explain hedge notional drift and currency basis risks.
- Derive a minimum-variance cross-hedge ratio.
:::

::: {.keyidea}
**An FX forward can neutralize a currency sensitivity, but its forward points are not an additional trading fee.** Cross-hedging uses an imperfectly related instrument and therefore leaves basis risk.
:::

### 3.1 Currency exposure and forward pricing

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
F_{\mathrm{EUR/USD}}=0.90909e^{-0.02}\approx0.89109\ \text{EUR/USD},
$$

or $1/F\approx1.1222$ **USD/EUR**.

Selling USD forward locks in fewer EUR per USD than today's spot quote. The forward discount reflects the interest-rate differential (and, in real markets, possible funding/cross-currency basis effects). It is misleading to label this *automatically* as a 2% economic cost or loss: the relevant comparison depends on the return and funding benchmark, exposures and objective. Transaction costs and collateral costs are additional and distinct.
:::

### 3.2 How much to hedge?

The running portfolio has EUR 35m USD exposure: EUR 20m equities and EUR 15m Treasuries. Suppose the policy hedges all Treasury currency exposure and half of the US equity currency exposure. At today's spot, the initial FX hedge is $15+0.5\times20=\text{EUR }25$m equivalent, which at EUR/USD 1.10 corresponds to **USD 27.5m sold forward**. The remaining first-order USD sensitivity is EUR 10m.

A fixed foreign-currency forward notional does not perfectly hedge an equity position indefinitely: changes in equity value modify its currency exposure. The hedge needs periodic rebalancing, and the forward's mark-to-market generates cash, collateral or settlement flows.

### 3.3 Minimum-variance cross-hedging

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
**Exercise 3.** The EUR/USD spot quote is 1.10 USD/EUR, $r_{EUR}=2\%$, $r_{USD}=4\%$, and maturity is three months. Find the forward quoted in USD/EUR. What is the approximate contractual USD amount sold forward to hedge a EUR 5m-equivalent USD exposure at today's spot?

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
Hull (2022), Chapters 3 (futures hedging, basis and cross-hedging) and foreign-exchange forward sections; Guide 1, Units 3 and 6.
:::

## 4 Equity-market hedging: futures and options

::: {.goals}
- Estimate and target equity-market beta with index futures.
- Distinguish market risk from currency risk in an international equity hedge.
- Compare linear futures hedges with nonlinear option protection.
- Use option Greeks to interpret local hedge effectiveness and rebalancing needs.
:::

::: {.keyidea}
**Index futures provide approximately linear beta reduction; protective puts provide nonlinear downside protection at a premium.** A target beta and a downside floor are different hedging objectives.
:::

### 4.1 Beta hedging with index futures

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

### 4.2 Options versus linear hedges

| Strategy | Position | Downside | Upside | Main cost/constraint |
|---|---|---|---|---|
| Short index futures | Long equity, short futures | Linear risk reduction | Linear upside also reduced | Margin, roll, basis |
| Protective put | Long equity, long put | Floor near strike at expiry | Retained above strike | Premium and expiry |
| Put spread | Long put at $K_1$, short put at $K_2<K_1$ | Protection only over a band | Retained equity upside | Net premium; capped protection |
| Collar | Long put, short out-of-money call | Floor below put strike | Capped above call strike | Lower or possibly net-zero upfront premium |

Put–call parity connects options to forwards and helps explain synthetic positions. The floor and cap are **expiry payoff features**; the hedge's interim mark-to-market behavior also depends on implied volatility, time remaining and liquidity.

![Value change at expiry of the Euro Stoxx 50 sleeve: unhedged, with a 90% put, and with a 90%/110% collar (premiums included).](guides/figures/payoffs.svg)

For an option package,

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
**Exercise 4.** An actively managed EUR 5m equity portfolio has beta 1.3 to its hedge index. One future represents EUR 250,000 of index exposure. (a) How many futures should be sold for a beta-neutral hedge? (b) How many to reduce beta to 0.8? (c) Does the full beta hedge necessarily eliminate all stock-specific risk?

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

## 5 Basis risk, imperfect hedges and active portfolios

::: {.goals}
- Define spot–futures basis and calculate the effective price of a hedge.
- Interpret basis risk in cross-hedges, benchmark hedges and duration hedges.
- Separate systematic and idiosyncratic equity risk.
- Calculate tracking error, residual volatility and variance hedge effectiveness.
:::

::: {.keyidea}
**A hedge instrument is rarely identical to the position being protected.** Basis risk is the uncertainty in how their values evolve relative to one another; beta estimation and nonlinear changes add further hedge error.
:::

### 5.1 Futures basis and effective hedge price

Define the basis $b_t=S_t-F_t$ using **compatible spot and futures prices**. A producer who will sell an asset at time 2 sells one futures contract at time 1 and closes the hedge at time 2. With matched quantities, its effective selling price is

$$
S_2+(F_1-F_2)=\boxed{F_1+b_2}.
$$

$F_1$ is known when the hedge is initiated, but $b_2$ is generally uncertain. At contract maturity, an appropriately matched deliverable or cash-settled future normally converges toward the relevant settlement reference; for a proxy asset or mismatched delivery characteristics, the *economic* basis of the hedged exposure may remain.

::: {.example title="A short futures hedge"}
Suppose the producer sells a future at $F_1=47$. When the hedge closes, spot is $S_2=40$ and futures $F_2=42.5$. Then $b_2=40-42.5=-2.5$, futures gain $=47-42.5=4.5$, and effective sale proceeds $=40+4.5=\boxed{44.5}$ per unit. The result is not the original futures price of 47 because the basis was not zero at closing.
:::

### 5.2 Market beta versus residual risk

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

### 5.3 Sources of hedge imperfection

Basis risk can arise from differing indices, curve tenors, issuer spreads, quality, maturity, delivery options and currencies. Separate from basis are **parameter error** (estimated beta, duration or covariance), **model error** (linear approximation, unmodeled gamma or regime changes), **discrete rebalancing**, **execution and funding costs**, and **counterparty risk**. A hedge can have small expected error yet large stress losses if dependence changes in extreme scenarios.

::: {.exercise}
**Exercise 5.** A EUR 10m equity portfolio has beta 0.9, index volatility 20% and residual volatility 10% annually, with residual uncorrelated to index returns. (a) Calculate portfolio volatility. (b) Compute variance-based hedge effectiveness. (c) Compute its residual annual P&L volatility after a full beta hedge.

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

## 6 Credit-spread exposure and residual credit risk

::: {.goals}
- Distinguish spread changes from default events.
- Calculate spread duration and spread DV01.
- Explain which risks remain after duration and currency hedges.
- Recognize what CDS and CDS indices can and cannot hedge.
:::

::: {.keyidea}
**Hedging the government yield curve does not hedge corporate or sovereign spreads.** Credit spread risk is a continuous mark-to-market exposure; default risk includes discrete jumps and recoveries.
:::

### 6.1 Spread duration

As established in Guide 1, a corporate bond's yield may be approximated as $y_c\approx y_{\mathrm{benchmark}}+s$. Its P&L can be linearized as

$$
\boxed{\Delta P\approx-DD_r\Delta y_{\mathrm{benchmark}}-DD_s\Delta s,}
$$

where $DD_r=P D_r$ and $DD_s=P D_s$ are positive **dollar-duration magnitudes**, so a rate or spread increase produces a negative bond P&L. The spread DV01 is $SDV01=P D_s\times10^{-4}$.

For the EUR 10m IG position with spread duration 5, spread DV01 is EUR 5,000/bp. If spreads widen 100 bp while the benchmark yield is unchanged, the first-order spread-related P&L is $-5{,}000\times100=\boxed{-\text{EUR }0.50\text{m}}$.

After shorting government-bond futures to hedge the benchmark-rate exposure, the EUR 0.50m *spread* loss still occurs. Nonparallel yield movements and issuer/benchmark basis can also remain.

### 6.2 Credit default versus spread risk

Default risk may be represented by

$$
L_{\mathrm{default}}=\mathrm{EAD}\times\mathrm{LGD}\times D,
\quad D\in\{0,1\}.
$$

Spread changes are not synonymous with default: they reflect changing expected credit losses, compensation for bearing credit risk, liquidity conditions and other effects. A corporate-bond position can lose value from spread widening **without** defaulting. Conversely, realized defaults can create losses much larger than a smooth duration approximation predicts. This is why the default-loss models and VaR subadditivity example in Guide 1 matter.

### 6.3 Can credit risk be hedged?

A single-name CDS can transfer certain defined credit-event risks of a reference entity, subject to contract terms, maturity, recovery and counterparty considerations. CDS indices (e.g. iTraxx or CDX) can hedge broad market credit-spread exposure but leave **issuer, sector, maturity, recovery and spread-basis risks**. Neither the absence of a perfect single-name contract nor the use of a CDS index implies that credit risk can only be measured; rather, exposure can sometimes be partially reduced with a proxy hedge.

::: {.example title="Two shocks"}
For EUR 10m of corporate bonds, suppose rate duration is 5 and spread duration is 4. Rates fall 20 bp and spreads widen 80 bp:

$$
\Delta P\approx-10m(5)(-0.002)-10m(4)(0.008)
=+\text{EUR }0.10\text{m}-\text{EUR }0.32\text{m}=\boxed{-\text{EUR }0.22\text{m}}.
$$

An exact first-order **rate** hedge would remove the +EUR 0.10m rate gain, leaving **−EUR 0.32m** from the spread shock. Thus a successful factor-neutral rate hedge can perform worse in a particular joint scenario.
:::

::: {.exercise}
**Exercise 6.** A EUR 10m high-yield bond sleeve has spread duration 4. Spreads widen 300 bp. Calculate the approximate spread loss and compare it with a 15% equity decline on EUR 10m. Which calculation includes the possibility of an actual default?

::: {.solution}
Spread loss $\approx10m\times4\times0.03=\text{EUR }1.20\text{m}$. A 15% equity decline loses EUR 1.50m. Neither first-order price-sensitivity calculation separately models a default jump; that requires a default and recovery model or full scenario revaluation.
:::
:::

::: {.pitfalls}
- Assuming a Treasury or Bund future hedges the credit spread of a corporate or sovereign bond.
- Treating the spread as purely expected default loss rather than a market price with risk and liquidity premia.
- Treating a CDS index hedge as an exact hedge of individual issuer exposures.
:::

::: {.reading}
Hull (2018), relevant credit-risk material; Hull (2022), credit derivatives; Guide 1, Units 5–6.
:::

## 7 Hedge effectiveness, costs and residual portfolio risk

::: {.goals}
- Evaluate the *combined portfolio*, not the hedge's isolated P&L.
- Compare factor neutrality with minimum-variance and objective-based hedging.
- Quantify basis error and understand rebalancing, funding and model risks.
- Interpret a before-and-after risk report without assuming that less exposure always means less total risk.
:::

::: {.keyidea}
**Hedging effectiveness depends on the chosen objective.** A zero DV01 is successful interest-rate immunization, even if asset-only VaR increases; an effective minimum-variance hedge may deliberately retain nonzero DV01.
:::

### 7.1 Factor neutrality versus variance minimization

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

### 7.2 A running-case risk report

The figures below are computed by `case/case.R` from one set of **illustrative assumptions** (factor volatilities and correlations), not market estimates. Rerun the script (`build.cmd -Case`) if the case parameters change.

| Stage | Portfolio action | One-month volatility (EUR m) | 99% VaR (EUR m) | 97.5% ES (EUR m) |
|---|---|---:|---:|---:|
| 0 | Unhedged | 2.47 | 5.74 | 5.76 |
| 1 | Neutralize EUR/USD rate DV01 | 2.54 | 5.92 | 5.95 |
| 2 | Hedge USD FX (bonds 100%, US equities 50%) | 2.55 | 5.93 | 5.96 |
| 3 | Reduce each regional equity beta from 1.0 to 0.5 | 1.28 | 2.99 | 3.00 |

At zero mean under normality, $\mathrm{VaR}_{0.99}\approx2.326\sigma$ and $\mathrm{ES}_{0.975}\approx2.338\sigma$. The rounded results above follow those multipliers. Here interest-rate and FX hedges slightly increase asset-portfolio risk, while cutting equity betas produces most of the reduction. This is an example, **not a universal result**: correlations and the risk-management objective determine whether such hedges are desirable. For a pension fund, matching liability duration can be desirable even if asset-only volatility rises.

![Contributions to one-month volatility by factor group after each hedging step. Equity dominates throughout; only the equity hedge moves total risk.](guides/figures/hedge_steps.svg)

### 7.3 Risk reduction, hedge costs and implementation

Risk after hedging should be evaluated **net of the economic impact and constraints** of implementation. Relevant considerations include bid–ask spreads, commissions, market impact, collateral and margin needs, liquidity stress, counterparty exposure, forward funding differentials and cross-currency basis, futures delivery options, option premium, hedging turnover and tax/accounting rules. Price an FX hedge using covered interest parity, but do not double-count the forward points as a separate extra fee.

A transparent hedge report should include: the target exposure or risk measure; unhedged and hedged sensitivities; unhedged and hedged volatility/VaR/ES; stress-scenario outcomes; costs, liquidity and collateral requirements; and the remaining basis, credit, model and rebalancing risks.

### 7.4 Beyond variance: hedging an objective

A pension fund may prefer to minimize an **asset–liability shortfall measure** rather than asset volatility alone. For assets $A_T$ and liabilities $B_T$ (using $B$ to avoid confusing liabilities with the loss variable $L$), one objective is

$$
\min_{\boldsymbol h}\operatorname{ES}_{\alpha}
\big(B_T-A_T(\boldsymbol h)\big)
$$

subject to cost, liquidity and hedge-instrument constraints. This need not produce the same portfolio as the minimum-variance or rate-neutral hedge. Risk measurement and hedging remain coherent only when they refer to the same *economic objective*.

::: {.exercise}
**Exercise 7.** A portfolio has rate and spread dollar-duration magnitudes of 60 and 40, respectively. Over one month, rate-change volatility is 50 bp and spread-change volatility is 100 bp; their correlation is **−0.5**. A hedge provides $+h\Delta r$ P&L. Calculate (a) the factor-neutral rate hedge and (b) the minimum-variance hedge. Explain the difference.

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
Hull (2022), Chapters 3, 6, 19 and 29 (selected relevant sections); Hull (2018), relevant risk-management chapters; Guide 1, Units 4–7.
:::

## Summary and formula sheet

| Concept | Formula / interpretation |
|---|---|
| Factor-based P&L | $\Delta V\approx\boldsymbol\delta^\top\Delta\boldsymbol X$ |
| Net exposure | $\boldsymbol\delta_{net}=\boldsymbol\delta_P+H\boldsymbol h$ (signed hedges) |
| Factor immunization | $A\boldsymbol\delta_{net}=0$ for targeted factors |
| Minimum-variance factor hedge | $\min_h\boldsymbol\delta_{net}^\top\Sigma_X\boldsymbol\delta_{net}$ |
| Bond DV01 | $PD_{mod}10^{-4}$, long-bond loss magnitude per +1 bp |
| Duration futures hedge | Short contracts $\approx\mathrm{DV01}_P/\mathrm{DV01}_F$ |
| Bond price change | $\Delta P\approx-PD_{mod}\Delta y+\tfrac12 PC(\Delta y)^2$ |
| Credit spread loss | $\Delta P\approx-DD_s\Delta s$ |
| FX gross-return identity | $1+R_{EUR}=(1+R_{local})(1+R_{FX})$ |
| FX forward, EUR per FC | $F=Se^{(r_{EUR}-r_{FC})T}$ |
| Minimum-variance cross-hedge | $h^*=\operatorname{Cov}(\Delta S,\Delta F)/\operatorname{Var}(\Delta F)$ |
| Cross-hedge effectiveness | $\rho^2$ (variance fraction; optimal linear hedge) |
| Index futures beta hedge | Short $N=(\beta-\beta^*)V_P/V_F$ |
| Option Greek approximation | $\Delta V\approx\delta\Delta S+\frac12\Gamma(\Delta S)^2+\nu\Delta\sigma+\Theta\Delta t$ |
| Benchmark tracking error | $\sqrt{(\beta-1)^2\sigma_B^2+\sigma_\varepsilon^2}$ under orthogonal residuals |
| Short-futures effective sale price | $F_1+b_2$, where $b_2=S_2-F_2$ |

**Typical calculator-based exam tasks:** identify factors and hedgeable exposures; calculate DV01 and futures or swap sizing; identify the pay-fixed/receive-fixed direction; compute a currency forward respecting the quote; derive a cross-hedge ratio and residual risk; calculate index-futures contracts for a target beta; evaluate a protective put or collar; use option Greeks for local P&L; compute residual volatility and tracking error; calculate a futures basis and effective selling price; distinguish factor immunization from minimum-variance hedging.

### References

- Hull, J. C. (2022). *Options, Futures, and Other Derivatives*, 11th ed. Pearson. In particular Chapters 3, 6, 19 and 29, with supporting option and swap sections.
- Hull, J. C. (2018). *Risk Management and Financial Institutions*, 5th ed. Wiley.
- McNeil, A. J., Frey, R., and Embrechts, P. (2015). *Quantitative Risk Management: Concepts, Techniques and Tools*, revised ed. Princeton University Press.
- *Guide 1: Quantitative Risk Measurement*, accompanying Block 1 course guide.

*Scope note:* Factor, duration, beta and Greek hedges are local approximations. Real instruments have multipliers, settlement terms, margin/collateral requirements and nontrivial basis or delivery effects. The numerical examples are intentionally stylized for teaching rather than trade recommendations.
