---
title: "Introduction to Hedging"
subtitle: "Block 2 · Course guide"
course: "Quantitative Risk Management and Derivative Pricing"
author: "Dr. Simon Haller"
date: "Draft, November 2026"
lang: en
---

## How to use this guide

This guide accompanies Block 2. It applies the tools of Block 1 (risk factors, VaR/ES, risk contributions) to one EUR 100m multi-asset allocation and **removes the hedgeable risks one at a time**: interest rates, then FX, then equity market risk. Then we look at what cannot be removed: single-name risk and credit risk.

Every unit follows the same pattern as in Block 1: learning goals, key idea, concepts, one step of the running case, worked example, exercises with solutions, common pitfalls and reading. All case numbers come from `case/case.R` and use **illustrative assumptions, not market data**.

![](guides/figures/common_thread.svg)

The picture from Block 1 is the whole idea of hedging. A hedge changes the **sensitivity** of our portfolio to a risk factor: duration, FX exposure, beta, delta. It cannot change the factor itself. Whether the hedge worked is shown by the **risk measure** on the right.

### The running case

One EUR 100m multi-asset allocation runs through the whole block. All parameters (volatilities, correlations, durations) are **illustrative assumptions, not market data**. All case numbers are computed by `case/case.R`, so you can reproduce and vary them.

| Position | EUR m | Main risk factors (EUR investor) |
|---|--:|---|
| Equity Europe | 25 | Euro Stoxx (European equity market) |
| Equity USA | 20 | S&P 500 in USD, USD vs. EUR |
| Equity Emerging Markets | 10 | EM equity (local currency), EM currencies vs. EUR |
| Government bonds EUR | 20 | EUR yield curve (modified duration 7) |
| Government bonds US | 15 | USD yield curve (duration 6), USD vs. EUR |
| Corporate bonds EUR IG | 10 | EUR yield curve (duration 5), credit spread (spread duration 5) |
| **Total** | **100** | |

The full allocation in the course concept also contains Japanese equities, EM bonds and high yield. They add more risk factors (JPY, EM yield curves, high-yield spreads) but no new concepts, so the case keeps six positions.

## 1 Starting case: what can be hedged?

::: goals
- Map the allocation to its risk factors and measure its risk and risk contributions with the tools of Block 1.
- Read off which risks are hedgeable and with which instrument.
- Apply the three-step framework: identify the factor, measure the exposure, neutralise it.
- Distinguish hedging from speculation, and name the arguments *against* hedging.
:::

::: keyidea
A risk can be hedged if a **liquid instrument** exists that is driven by the same risk factor. Everything else (single stocks, individual issuers, spreads without a liquid index) can only be **measured**.
:::

### The allocation, mapped to risk factors

::: case
**Factor exposures of the allocation.** Applying the building blocks of Block 1, unit 2 (equity, bond, FX) to each position gives the P&L (EUR m) as a function of factor changes:

$$
\begin{aligned}
\text{P\&L} \approx\;& 25\,X^{EqEU} + 20\,X^{EqUS} + 10\,X^{EqEM} + 35\,X^{USD} + 10\,X^{EMFX} \\
&- 190\,\Delta y_{EUR} - 90\,\Delta y_{USD} - 50\,\Delta s .
\end{aligned}
$$

| Factor | Exposure (EUR m per unit) | Read as | Comes from |
|---|--:|---|---|
| Equity Europe | 25 | EUR 0.25m per 1% | Equity Europe |
| Equity USA (USD) | 20 | EUR 0.20m per 1% | Equity USA |
| Equity EM (local) | 10 | EUR 0.10m per 1% | Equity EM |
| USD vs. EUR | 35 | EUR 0.35m per 1% | Equity USA 20 + US Treasuries 15 |
| EM currencies vs. EUR | 10 | EUR 0.10m per 1% | Equity EM |
| EUR yield | −190 | −EUR 19,000 per +1bp | Gov. EUR $7 \times 20$ + corporates $5 \times 10$ |
| USD yield | −90 | −EUR 9,000 per +1bp | US Treasuries $6 \times 15$ |
| EUR IG credit spread | −50 | −EUR 5,000 per +1bp | Corporates, spread duration $5 \times 10$ |

Note that the USD exposure (35) is larger than the US equity position alone. FX exposure collects from every asset class held in that currency.
:::

::: {.example title="A risk-off month"}
European equities −10%, US equities −8% (in USD), EM equities −12%, USD +3% against EUR, EM currencies −5%, EUR yields −30bp, USD yields −40bp, credit spreads +50bp.

$$
\begin{aligned}
\text{P\&L} &= 25(-0.10) + 20(-0.08) + 10(-0.12) + 35(0.03) + 10(-0.05) \\
&\quad - 190(-0.003) - 90(-0.004) - 50(0.005) \\
&= -2.50 - 1.60 - 1.20 + 1.05 - 0.50 + 0.57 + 0.36 - 0.25 = -4.07 .
\end{aligned}
$$

The loss is $L = +4.07$ (EUR m). Falling yields and a stronger USD cushion the equity loss by about EUR 2m. This cushion is **diversification**, and it will matter when we hedge.
:::

### Risk and risk contributions before hedging

::: case
**Risk before hedging** (one month, normal, mean zero, EUR m): volatility **2.47** (8.54% p.a.), VaR 99% **5.74**, ES 97.5% **5.76**.

Euler contributions to the one-month volatility (Block 1, unit 7). For VaR 99% contributions, multiply by 2.326.

| Position | Weight | Stand-alone σ | Contribution | Share |
|---|--:|--:|--:|--:|
| Equity Europe | 25% | 1.16 | 0.99 | 40.3% |
| Equity USA | 20% | 0.90 | 0.79 | 31.9% |
| Equity EM | 10% | 0.76 | 0.62 | 25.3% |
| Gov. bonds EUR | 20% | 0.32 | 0.01 | 0.3% |
| Gov. bonds US | 15% | 0.38 | 0.02 | 0.8% |
| Corp. bonds EUR IG | 10% | 0.12 | 0.03 | 1.4% |
| **Total** | 100% | 3.64 | **2.47** | 100% |

**55% of the capital in equities carries 97.5% of the risk.** The bonds have sizeable stand-alone risk, but almost none of it survives in the portfolio because they are negatively correlated with equities.

![Stand-alone volatility vs. Euler contribution per position (EUR m, one month).](guides/figures/euler_positions.svg)

The same decomposition **per risk factor** (using the factor exposures above):

| Risk factor | Contribution | Share |
|---|--:|--:|
| Equity Europe | 0.99 | 40.3% |
| Equity USA | 0.75 | 30.2% |
| Equity EM | 0.43 | 17.6% |
| EM currencies | 0.19 | 7.7% |
| USD vs. EUR | 0.07 | 2.8% |
| EUR IG credit spread | 0.03 | 1.3% |
| EUR and USD yields | 0.00 | 0.0% |

This table is the starting point of the hedging programme. It already shows a surprise: **interest rate risk contributes nothing**. Hedging it away will not reduce portfolio risk. In fact, it will increase it.
:::

### What can be hedged: the framework

1. **Identify the risk factor:** rates, FX, equity market, credit spread, volatility.
2. **Measure the exposure:** duration/DV01, FX exposure, beta, delta, vega.
3. **Neutralise:** take an offsetting position in an instrument with exposure to the same factor, so that

$$
\text{exposure of portfolio} + N \times \text{exposure of one hedge instrument} = \text{target exposure (often 0)}.
$$

Every hedge ratio in this block is this equation, solved for $N$.

### Hedging, speculation, arbitrage

| | Goal | Example |
|---|---|---|
| **Hedging** | Reduce an existing risk | Fund sells Bund futures against its bond portfolio |
| **Speculation** | Take on risk to earn a return | Trader sells Bund futures because they expect rising yields |
| **Arbitrage** | Exploit price differences without risk (in theory) | Futures too expensive relative to spot plus carry |

The instrument is the same. **The purpose of the position decides.** A short futures position without an underlying portfolio is a bet, not a hedge.

### Arguments against hedging

- **Costs.** Interest rate differential on FX forwards, option premiums, bid–ask spreads, roll costs.
- **Lost upside.** A hedge removes gains as well as losses (except options, which cost a premium).
- **Lost diversification.** If a factor *offsets* other risks in the portfolio, hedging it can **increase** total risk. Our case shows exactly this.
- **Basis risk.** The hedge instrument never moves exactly like the position.
- **Liquidity.** Futures and forwards require margin or settlement in cash when the hedge loses money.

::: case
**Hedgeable or not?** The factor table again, with the instrument that could hedge each factor.

| Risk factor | Exposure | Share of risk | Hedge instrument | Hedgeable? |
|---|--:|--:|---|---|
| EUR yield | −190 | 0% | Bund futures, EUR swaps | Yes |
| USD yield | −90 | 0% | 10y Treasury note futures, USD swaps | Yes |
| USD vs. EUR | 35 | 3% | FX forwards | Yes |
| EM currencies | 10 | 8% | NDFs, proxy currencies | Partly, expensive |
| Equity Europe | 25 | 40% | Euro Stoxx 50 futures and options | Yes |
| Equity USA | 20 | 30% | E-mini S&P 500 futures and options | Yes |
| Equity EM | 10 | 18% | MSCI EM futures | Partly (proxy) |
| EUR IG credit spread | −50 | 1% | CDS index (iTraxx) | Measured, not hedged |
| Single names / issuers | – | – | none | No: basis risk |

The **investment committee** wants to roughly **halve the one-month VaR**. Units 2 to 4 test which hedge achieves this.
:::

::: exercise
For each position, name the risk factor(s) and a hedge instrument: (a) EUR 10m Japanese equities (Nikkei), seen from EUR; (b) EUR 5m EM government bonds in USD (hard currency); (c) EUR 5m US high-yield corporate bonds.

::: solution
- **(a)** Japanese equity market (Nikkei or TOPIX futures) and JPY vs. EUR (JPY forward).
- **(b)** USD yield curve (Treasury futures), USD vs. EUR (USD forward), EM sovereign spread (not hedgeable with these instruments; measured).
- **(c)** USD yield curve (smaller effect, high yield has shorter duration), USD vs. EUR, high-yield spread, which behaves like equity risk (could be proxied with a CDX HY index or partly with equity futures).
:::
:::

::: pitfalls
- Forgetting FX as a risk type. From a EUR perspective, every foreign asset carries currency risk.
- Assuming every risk can be hedged. If no liquid instrument tracks the factor, the risk remains.
:::

::: reading
Hull (2022), Ch. 3.1–3.2 · McNeil, Frey, Embrechts (2015), Ch. 2.2 (mapping).
:::

## 2 Interest rate risk

::: goals
- Compute duration and DV01 of positions and of a portfolio per yield curve.
- Size a hedge with bond futures or interest rate swaps, including the pay/receive direction.
- Name the limits of duration hedging: non-parallel shifts, convexity, spread (basis) risk.
:::

::: keyidea
A bond loses value when yields rise. **Duration** measures this sensitivity in percent; **DV01** measures it in euros. A duration hedge offsets the portfolio's DV01 with an instrument of opposite DV01.
:::

### Duration and DV01

$$
D_{mod} = -\frac{1}{P}\frac{\partial P}{\partial y}, \qquad
\Delta P \approx -D_{mod} \cdot P \cdot \Delta y, \qquad
\mathrm{DV01} = D_{mod} \cdot P \cdot 0.0001 .
$$

- Duration is a **percentage** sensitivity: $D_{mod} = 5$ means about −5% for +1 percentage point (100bp).
- DV01 is the **euro** change for +1bp. A bond with $P = 100$ and $D_{mod} = 4.2$ has $\mathrm{DV01} = 4.2 \cdot 100 \cdot 0.0001 = 0.042$ per 100 nominal, i.e. **EUR 420 per EUR 1m** nominal.
- DV01s **add up** across positions on the same curve. Durations add only when value-weighted.

### Convexity

The price–yield curve is convex, so the duration tangent underestimates the price for large moves in either direction:

$$
\frac{\Delta P}{P} \approx -D_{mod}\, \Delta y + \tfrac{1}{2}\, C\, (\Delta y)^2 .
$$

![Price of a 10-year 9% coupon bond as a function of its yield (solid) and the duration estimate at 9% (dashed, $D_{mod} = 6.42$). The gap grows with the size of the yield change.](guides/figures/duration_convexity.svg)

### Hedge ratio

With a hedge instrument (futures, swap) of DV01 $\mathrm{DV01}_H$:

$$
N = \frac{\mathrm{DV01}_P}{\mathrm{DV01}_H} = \frac{D_P\, V_P}{D_H\, V_H}.
$$

**Direction.** A long bond portfolio loses when yields rise. The hedge must **gain** when yields rise:

- **Sell** bond futures.
- **Pay fixed** (receive floating) in an interest rate swap. A payer swap behaves like a short fixed-rate bond plus a floating-rate note. It has **negative duration** and gains when rates rise. Bond + payer swap ≈ floating-rate note.

### Limits

- **Non-parallel shifts.** A single DV01 assumes all yields move by the same amount. If the curve steepens, a 10-year futures hedge on a 5-year bond portfolio misses. Remedy: DV01 per maturity bucket ("key rate DV01").
- **Convexity.** For large moves, duration hedges leave a second-order error (as delta does for options).
- **Spread / basis.** Bund futures hedge the **German** curve. Corporate bonds, periphery government bonds and EM hard-currency bonds also carry a spread that the future does not hedge.
- **EM local-currency bonds:** usually no liquid futures; rate risk is hard to hedge.

::: case
**Step 1: neutralise interest rate risk.**

| Curve | Positions | DV01 | Hedge instrument | DV01 per contract | Contracts |
|---|---|--:|---|--:|--:|
| EUR | Gov. EUR ($7 \times 20$m) + corporates ($5 \times 10$m) | EUR 19,000 | Bund future: price 130, nominal EUR 100,000, $D = 8$ | EUR 104 | **sell 183** |
| USD | Gov. US ($6 \times 15$m = $6 \times$ USD 16.5m) | USD 9,900 | 10y T-note future: price 110, nominal USD 100,000, $D = 6.5$ | USD 71.50 | **sell 138** |

Alternative for EUR: **pay fixed** in a 10-year EUR swap with DV01 EUR 8,048 per EUR 10m notional. Notional $= 19{,}000 / 8{,}048 \times 10\text{m} \approx$ EUR 23.6m.

**Effect on risk:** one-month VaR 99% goes **up** from 5.74 to **5.92**.

Why? In the case, yields tend to *fall* when equities fall (correlation +0.2 between yield changes and equity returns). The bonds gain in exactly those months. Their interest rate risk was a **diversifier**, with a contribution of zero to total risk (unit 1). Hedging it removes the cushion. The credit spread of the corporates remains unhedged.
:::

::: {.example title="Duration hedge with futures"}
Bond portfolio $V_P = 2{,}000{,}000$, $D_P = 6$; Treasury futures $V_F = 100{,}000$, $D_F = 8$.

$$
N = \frac{6 \cdot 2{,}000{,}000}{8 \cdot 100{,}000} = 15 \quad \Rightarrow \text{sell 15 futures.}
$$
:::

::: {.exercise title="Hedging with a swap"}
A fixed-rate bond portfolio has $V_P = 5{,}000{,}000$ and $D_P = 5$. The fixed leg of a swap with notional 1,000,000 has a duration of 4. How much swap notional do you need, and do you pay or receive fixed?

::: solution
$D_P V_P = 25{,}000{,}000$. Per swap of notional 1m, the fixed leg carries $4 \cdot 1{,}000{,}000 = 4{,}000{,}000$.

$N = 25{,}000{,}000 / 4{,}000{,}000 = 6.25$, so a notional of **EUR 6.25m**.

**Pay fixed, receive floating.** Paying fixed is like being short a fixed-rate bond (duration −4 per unit), which offsets the long bond. Net effect: a synthetic floating-rate position with almost no duration. ("Receive fixed" would *double* the interest rate risk.)
:::
:::

::: {.exercise title="Hedge using swap DV01"}
A bond portfolio has a DV01 of EUR 40,000. A 10-year payer swap has a DV01 of EUR 8,048 per EUR 10m notional. Which notional hedges the portfolio?

::: solution
$40{,}000 / 8{,}048 = 4.97$ units of EUR 10m, so a notional of about **EUR 50m**, paying fixed.
:::
:::

::: pitfalls
- "Long fixed-rate bond → receive fixed" is wrong. Receiving fixed *adds* duration. The hedge is **pay fixed**.
- Mixing DV01 units: per 100 nominal, per EUR 1m, per contract. Always write the unit.
- Leaving out the convexity term's $P$: $\Delta P \approx -D P \Delta y + \tfrac{1}{2} C P (\Delta y)^2$ in euros, or the same formula without $P$ for $\Delta P/P$.
- Assuming a government bond future also hedges corporate or EM spreads.
:::

::: reading
Hull (2022), Ch. 4.8–4.10 (duration, convexity), 6.4 (duration-based hedging with futures), Ch. 7 (swaps), Ch. 3.3 (basis risk).
:::

## 3 FX risk

::: goals
- Measure FX exposure per currency across all asset classes.
- Price an FX forward with covered interest parity and explain hedge cost or hedge gain.
- Choose a hedge ratio for bonds and equities, and size a cross-hedge.
:::

::: keyidea
For a EUR investor, the return of a foreign asset is roughly *local return + currency return*. An FX forward fixes today the rate at which we sell the foreign currency later. Its "cost" is not a fee: it is the **interest rate differential** between the two currencies.
:::

### FX forward and covered interest parity

Let $S$ be the price of one unit of foreign currency in EUR (e.g. EUR per USD), and $r_{EUR}$, $r_{FC}$ the continuously compounded interest rates. No-arbitrage gives

$$
F = S \cdot e^{(r_{EUR} - r_{FC})\, T}.
$$

- If $r_{FC} > r_{EUR}$ (USD), then $F < S$: we sell USD forward **below** spot. The hedge **costs** about $r_{USD} - r_{EUR}$ per year.
- If $r_{FC} < r_{EUR}$ (JPY), then $F > S$: the hedge **earns** about $r_{EUR} - r_{JPY}$ per year.

Careful with quotes: the market quotes EUR/USD as **USD per EUR** (e.g. 1.10). Convert before using the formula, or use the formula with the roles of the rates reversed.

### Hedge ratio: bonds vs. equities

- **Bonds:** FX volatility (about 8–10% p.a.) is larger than bond volatility. Unhedged foreign bonds are mostly a currency bet. Usual practice: hedge close to **100%**.
- **Equities:** FX volatility is small relative to equity volatility, and some currencies (USD, JPY, CHF) tend to **rise in crises**. They act as diversifiers. Usual practice: **0–50%**.
- **Equity FX hedges are imprecise:** the hedge notional is fixed, the equity value moves. The hedge must be **rolled** (monthly/quarterly) and adjusted.

### EM currencies and cross-hedging

Many EM currencies are not freely convertible; they are hedged with **non-deliverable forwards (NDF)**, settled in USD. High EM interest rates make the hedge expensive (the rate differential). Alternative: a **cross-hedge** with a correlated, liquid currency. The minimum-variance hedge ratio and number of contracts are

$$
h^* = \rho\, \frac{\sigma_S}{\sigma_F}, \qquad N^* = h^* \frac{Q_A}{Q_F},
$$

with $\rho$ the correlation between changes in the exposure ($S$) and the hedge instrument ($F$), $Q_A$ the size of the exposure and $Q_F$ the size of one contract. The share of variance removed, the **hedge effectiveness**, is $\rho^2$.

::: case
**Market data (illustrative):** EUR/USD = 1.10 USD per EUR, $r_{EUR} = 2\%$, $r_{USD} = 4\%$.

$S = 1/1.10 = 0.90909$ EUR per USD. One-year forward: $F = 0.90909 \cdot e^{(0.02 - 0.04)} = 0.89109$ EUR per USD, or **1.1222 USD per EUR**. Hedge cost: **about 2% p.a.**

**USD exposure:** EUR 35m (equity USA 20 + Treasuries 15). **Step 2:** hedge Treasuries 100% and US equities 50%, so sell USD forward worth EUR 25m (= USD 27.5m). Remaining USD exposure: EUR 10m. Approximate cost: $25\text{m} \times 2\% =$ **EUR 0.5m p.a.** EM currencies stay unhedged.

**Effect on risk:** one-month VaR 99% from 5.92 to **5.93**, practically unchanged. On a stand-alone basis, the FX hedge cuts the volatility of the Treasury position from 8.7% to 5.4% p.a. In the portfolio, the USD tends to rise when equities fall (correlation −0.2 to −0.3), so it was diversifying equity risk.
:::

::: {.example title="JPY hedge"}
EUR/JPY = 160, $r_{EUR} = 2\%$, $r_{JPY} = 0.5\%$. $S = 1/160$ EUR per JPY, $F = S \cdot e^{0.015} = 0.0063445$ EUR per JPY, i.e. **157.62 JPY per EUR**. We sell JPY forward at a better rate than spot: the hedge **earns** about 1.5% p.a.
:::

::: {.exercise title="Cross-hedge"}
A fund holds EUR 10m in a currency without a liquid forward market. A proxy currency future (contract size EUR 125,000) has volatility 10%, the exposure has volatility 12%, the correlation is 0.8. Compute $h^*$, the number of contracts and the hedge effectiveness.

::: solution
$h^* = 0.8 \cdot 12/10 = 0.96$. $N^* = 0.96 \cdot 10{,}000{,}000 / 125{,}000 = 76.8$, so about **77 contracts**. Effectiveness: $\rho^2 = 0.64$; 64% of the variance is removed, and the remaining volatility is $\sqrt{1 - 0.64} \cdot 12\% = 7.2\%$.
:::
:::

::: exercise
EUR/USD is 1.10 (USD per EUR), $r_{EUR} = 2\%$, $r_{USD} = 4\%$. Compute the 3-month forward in USD per EUR. Is it above or below spot, and why?

::: solution
In EUR per USD: $F = 0.90909 \cdot e^{(0.02-0.04) \cdot 0.25} = 0.90456$, so $1/0.90456 =$ **1.1055 USD per EUR**. Above spot in USD per EUR (the EUR is "more expensive" forward), because USD earns more interest; the forward offsets the rate advantage.
:::
:::

::: pitfalls
- Forgetting FX exposure from bonds. The USD exposure is equities **plus** Treasuries.
- Calling the forward discount a fee. It is the interest rate differential; for low-rate currencies it is a gain.
- Expecting a fixed-notional forward to hedge an equity position exactly.
:::

::: reading
Hull (2022), Ch. 5.10 (currency forwards and futures), Ch. 3.4 (cross-hedging).
:::

## 4 Equity market risk

::: goals
- Size an index futures hedge with beta, including a target beta.
- Compute the value of one futures contract and handle foreign-currency futures.
- Build a protective put, a put spread and a collar, read their payoff and cost, and describe them with Greeks.
:::

::: keyidea
Equity index futures are the cheapest and most liquid way to reduce market exposure: **short futures reduce beta**. Index options keep the upside, at the price of a premium.
:::

### Beta hedge with index futures

$$
\beta = \frac{\mathrm{Cov}(r_P, r_M)}{\mathrm{Var}(r_M)}, \qquad
N = (\beta - \beta^*)\, \frac{V_P}{V_F}, \qquad V_F = \text{futures price} \times \text{multiplier}.
$$

With $\beta^* = 0$ this is the full hedge $N = \beta V_P / V_F$. In practice, asset managers usually **reduce** beta to a target rather than eliminating it. Futures expire quarterly and must be **rolled**.

**Futures on foreign indices** are denominated in foreign currency. The future hedges the local equity return; the **FX exposure on the full foreign-currency value remains**, because the future needs only margin. Equity hedge (unit 4) and FX hedge (unit 3) are separate decisions.

### Index options as a supplement

| Strategy | Position | Effect | Cost |
|---|---|---|---|
| **Protective put** | Long index + long put (strike $K$) | Floor at $K$, full upside | Put premium |
| **Put spread** | Long put $K_1$, short put $K_2 < K_1$ | Protection only between $K_2$ and $K_1$ | Cheaper than a put |
| **Collar** | Long put $K_1$, short call $K_3 > S$ | Floor at $K_1$, cap at $K_3$ | Near zero if the call premium pays for the put |

![Value change at expiry of the Euro Stoxx 50 sleeve: unhedged, with a 90% put, and with a 90%/110% collar (premiums included).](guides/figures/payoffs.svg)

### Greeks of the hedge package

The value change of the option package is approximated by the Taylor expansion from the slides:

$$
\Delta V \approx \delta\, \Delta S + \tfrac{1}{2}\Gamma\, (\Delta S)^2 + \theta\, \Delta t + \nu\, \Delta\sigma .
$$

- **Delta changes with the market.** A long put has negative delta; as the market falls, the put delta moves toward −1 and the package delta toward 0. The protection increases exactly when it is needed (positive gamma).
- **Vega:** a long put gains when implied volatility rises, which typically happens in a sell-off.
- **Theta:** the put loses value every day. This is the cost of insurance.

::: case
**Step 3: reduce equity beta from 1.0 to 0.5** in each region (each sleeve tracks its index, $\beta = 1$).

| Sleeve | Value | Future | $V_F$ | Contracts |
|---|--:|---|--:|--:|
| Europe | EUR 25m | Euro Stoxx 50, $5{,}500 \times$ EUR 10 | EUR 55,000 | $0.5 \cdot 25\text{m}/55{,}000 =$ **sell 227** |
| USA | USD 22m | E-mini S&P 500, $6{,}500 \times$ USD 50 | USD 325,000 | $0.5 \cdot 22\text{m}/325{,}000 =$ **sell 34** |
| EM | USD 11m | MSCI EM, $1{,}300 \times$ USD 50 | USD 65,000 | $0.5 \cdot 11\text{m}/65{,}000 =$ **sell 85** |

**Effect on risk:** one-month VaR 99% falls from 5.93 to **2.99**, almost exactly half. **This is the step that achieves the committee's goal.** A full beta hedge ($\beta^* = 0$) would leave a VaR of 1.06, mostly EM currencies and credit.

**Option alternative for Europe** (Black–Scholes, $S = 5{,}500$, 6 months, implied vol 18%, $r = 2\%$, dividend yield 3%; 454.5 contracts cover EUR 25m):

| Strategy | Premium (index points) | % of index | Cost for EUR 25m | Delta of package |
|---|--:|--:|--:|--:|
| Put 90% ($K = 4{,}950$) | 80.4 | 1.46% | EUR 0.37m | 0.81 |
| Put spread 90%/80% | 69.4 | 1.26% | EUR 0.32m | |
| Collar 90%/110% | −8.5 | −0.16% (net receipt) | ≈ 0 | 0.58 |

The collar finances the floor by giving up gains above +10%. The zero-cost call strike is 110.8%.
:::

::: {.example title="Beta hedge"}
$\beta = 1.3$, $V_P = 5{,}000{,}000$, $V_F = 250{,}000$. Full hedge: $N = 1.3 \cdot 5{,}000{,}000 / 250{,}000 = 26$, so **sell 26 futures**. Reduce to $\beta^* = 0.8$: $N = 0.5 \cdot 20 = 10$ futures.
:::

::: {.exercise title="Protective put with Greeks"}
You hold puts on the Euro Stoxx 50 (strike 4,950, 6 months). Per unit of index: $\delta = -0.194$, $\Gamma = 0.00039$, vega $\nu = 10.6$ per volatility point. The index falls by 500 points and implied volatility rises by 5 points. Estimate the change in the put value (a) with delta only, (b) with delta and gamma, (c) adding vega. The exact Black–Scholes change is +225.8.

::: solution
- **(a)** $\delta \Delta S = -0.194 \cdot (-500) = +97.0$
- **(b)** $+97.0 + \tfrac{1}{2} \cdot 0.00039 \cdot 500^2 = 97.0 + 48.8 = +145.8$
- **(c)** $+145.8 + 10.6 \cdot 5 = +198.8$

Each order brings the estimate closer to the exact +225.8. The rest is higher-order terms (larger gamma as the put moves toward the money, and the interaction of price and volatility, "vanna"). Greeks are local: for a 9% crash they are only a first guess.
:::
:::

::: {.exercise title="Delta of the package"}
The Europe sleeve is 4,545 index units (EUR 25m / 5,500). You buy puts on all 4,545 units with $\delta = -0.194$. What is the package delta? How many futures (multiplier 10) do you sell to bring the delta to 50% of the sleeve?

::: solution
Package delta: $4{,}545 \cdot (1 - 0.194) = 3{,}663$ index units (beta-equivalent 0.81). Target: $0.5 \cdot 4{,}545 = 2{,}273$. Sell $3{,}663 - 2{,}273 = 1{,}390$ index units, i.e. **139 futures**. Because the put delta changes with the market, this hedge must be adjusted as the index moves (dynamic hedging).
:::
:::

::: pitfalls
- Computing $V_F$ from the index level alone. Multiply by the contract multiplier.
- Using an index future in USD and forgetting that FX risk on the US sleeve remains.
- Treating option Greeks as constant. Delta changes with the market (gamma) and with time.
:::

::: reading
Hull (2022), Ch. 3.5 (stock index futures), Ch. 12 (option trading strategies), Ch. 19 (Greeks).
:::

## 5 Single-name risk: portfolio vs. benchmark

::: goals
- Decompose a portfolio return into benchmark (beta) part, alpha and residual.
- Explain why index instruments hedge only the benchmark part.
- Compute residual risk, tracking error and hedge effectiveness ($R^2$).
:::

::: keyidea
The allocation is the **benchmark**. The real portfolio holds single stocks and individual issuers. Index futures and options hedge the benchmark; the **deviation of the single names from the benchmark stays open**. For a portfolio manager this is basis risk.
:::

### Decomposition

$$
r_P = \alpha + \beta\, r_B + \varepsilon, \qquad
\sigma_P^2 = \beta^2 \sigma_B^2 + \sigma_\varepsilon^2 .
$$

- $\beta\, r_B$: **systematic** part, hedgeable with index futures.
- $\varepsilon$: **idiosyncratic** part (stock selection, sectors, issuers). Not hedgeable with index instruments.
- After a full beta hedge: $r_{hedged} \approx \alpha + \varepsilon$, residual volatility $\sigma_\varepsilon$.
- **Hedge effectiveness** = $R^2 = \beta^2 \sigma_B^2 / \sigma_P^2$, the share of variance the index explains.
- **Tracking error** (unhedged, vs. benchmark): $\mathrm{TE} = \sigma(r_P - r_B) = \sqrt{(\beta - 1)^2 \sigma_B^2 + \sigma_\varepsilon^2}$.

Betas of single stocks are estimated and **change over time**. The rolling beta of Apple against the S&P 500 on the slides shows how much (script `6_Hedging.R`). A hedge sized with last year's beta can be noticeably off.

**Bonds work the same way:** Bund futures hedge the curve; the issuer spread and the curve position of the individual bonds relative to the index remain.

::: case
The European equity sleeve (EUR 25m) is run actively: $\beta = 1.1$ against the Euro Stoxx, $\sigma_B = 16\%$, residual $\sigma_\varepsilon = 6\%$ p.a.

- $\sigma_P = \sqrt{1.1^2 \cdot 0.16^2 + 0.06^2} = 18.6\%$; $R^2 = 0.90$.
- Full beta hedge: $N = 1.1 \cdot 25\text{m} / 55{,}000 = 500$ futures. Remaining volatility 6% p.a., about EUR 0.43m per month, a **one-month VaR 99% of EUR 1.0m that no index hedge can remove**.
- Unhedged tracking error vs. the benchmark: $\sqrt{0.1^2 \cdot 0.16^2 + 0.06^2} = 6.2\%$.
:::

::: exercise
A concentrated portfolio of EUR 10m has $\beta = 0.9$ against the Euro Stoxx 50, $\sigma_B = 20\%$ and $\sigma_\varepsilon = 10\%$. Compute $\sigma_P$, the hedge effectiveness, the number of futures for a full hedge ($V_F = 55{,}000$) and the remaining volatility in EUR.

::: solution
$\sigma_P = \sqrt{0.81 \cdot 0.04 + 0.01} = \sqrt{0.0424} = 20.6\%$. $R^2 = 0.0324 / 0.0424 = 0.76$. $N = 0.9 \cdot 10{,}000{,}000 / 55{,}000 = 163.6$, so sell **164 futures**. Remaining volatility: 10% p.a. = **EUR 1m p.a.** Almost half of the original volatility (20.6%) remains, because a quarter of the variance is stock-specific.
:::
:::

::: pitfalls
- Expecting a beta hedge to make a stock portfolio riskless. It removes the market part only.
- Using a beta from a different index or period than the hedge instrument.
:::

::: reading
Hull (2022), Ch. 3.4–3.5 · Hull (2018), Ch. 1 (systematic vs. unsystematic risk).
:::

## 6 Credit risk: measure rather than hedge

::: goals
- Identify the credit risk that remains in corporate and EM bonds after rate and FX hedges.
- Measure it with spread duration and with VaR/ES.
:::

::: keyidea
After hedging rates and FX, a corporate bond still carries **spread risk** (the spread widens) and **default risk**. In this course we **measure** it; hedging with CDS is only mentioned.
:::

### Spread duration

The price sensitivity to the credit spread $s$ works like duration:

$$
\Delta P \approx -SD \cdot P \cdot \Delta s, \qquad \text{spread DV01} = SD \cdot P \cdot 0.0001 .
$$

- **Investment grade:** spreads are moderately volatile; spread risk is small compared with equity.
- **High yield** behaves partly like equity: spreads widen sharply when equities fall, and correlation rises in stress. HY spread risk is close to equity risk.
- **EM hard-currency bonds:** the USD curve can be hedged with Treasury futures; the sovereign spread remains.
- **Hedge instruments** (outlook): CDS indices such as iTraxx Europe, iTraxx Crossover, CDX IG/HY. They hedge the spread *level*, not single issuers. Topic 8 (credit risk) covers them in detail.

::: case
Corporates EUR IG: EUR 10m, spread duration 5. Spread DV01 **EUR 5,000 per bp**. A widening of +100bp costs **EUR 0.5m**. With an assumed spread volatility of 40bp p.a., the one-month volatility of the spread position is EUR 0.06m, small compared with equity. It remains unchanged by all hedges above and shows up as a separate line in the risk report.
:::

::: exercise
A EUR 10m high-yield sleeve has a spread duration of 4. In a crisis, spreads widen by 300bp. Estimate the loss and compare it with a 15% equity crash on the same amount.

::: solution
$\Delta P \approx -4 \cdot 10\text{m} \cdot 0.03 = -$ **EUR 1.2m**. The equity crash costs EUR 1.5m. High yield is close to equity risk in a crisis, which is why it is classified as "equity-like" in the factor table.
:::
:::

::: pitfalls
- Assuming a rate hedge also covers credit. Government bond futures hedge the curve, not the spread.
:::

::: reading
Hull (2018), credit risk chapters · topic 8 of this course (credit risk and credit derivatives).
:::

## 7 What remains: residual risks and costs

::: goals
- Read a risk decomposition before and after each hedging step.
- List the sources of hedging error and the costs of hedging.
- Compute the effective price of a futures hedge with basis.
:::

::: keyidea
Hedging **reduces** risk; it never eliminates it. What remains is basis risk, parameter and model error, discrete rebalancing, and costs. The decision is always a trade-off between risk reduction and cost.
:::

::: case
**The hedging programme, step by step** (one month, EUR m, normal):

| Step | Volatility | VaR 99% | ES 97.5% |
|---|--:|--:|--:|
| 0 Unhedged | 2.47 | 5.74 | 5.76 |
| 1 + rate hedge (DV01 → 0) | 2.54 | 5.92 | 5.95 |
| 2 + FX hedge (bonds 100%, US equity 50%) | 2.55 | 5.93 | 5.96 |
| 3 + equity beta 1.0 → 0.5 | 1.28 | 2.99 | 3.00 |

![Contributions to one-month volatility by factor group after each hedging step. Equity dominates throughout; only the equity hedge moves total risk.](guides/figures/hedge_steps.svg)

**Lessons from the case:**

1. **Hedge what carries the risk.** Risk contributions (unit 1) tell you where. Rates and USD contributed nothing, and hedging them slightly *increased* risk.
2. Rate and FX hedges can still make sense, but for **other reasons**: liability matching, a view on rates, or the stand-alone risk of a bond mandate.
3. **What remains after step 3:** half of the equity market risk (by design), EM currencies, credit spreads and, not shown in the factor model, single-name risk (unit 5) and basis risk.
4. **Costs:** FX hedge about EUR 0.5m p.a. (rate differential), futures roll and transaction costs, and with options the premium (EUR 0.37m per half year for the 90% put on Europe).
:::

### Sources of hedging error

- **Basis risk:** the hedge instrument does not move exactly with the position (corporate vs. Bund, single stocks vs. index, cross-currency).
- **Parameter uncertainty:** beta, duration, correlation and volatility are estimates.
- **Model approximation:** duration and delta are first-order (Taylor) approximations; convexity and gamma remain.
- **Discrete rebalancing:** dynamic hedges (options, equity FX hedges) are adjusted only from time to time. With discrete hedging the hedging error is random, and the **variance of the hedging error is positive**. It grows with volatility, gamma and the time between rebalancing.
- **Transaction costs** and bid–ask spreads, which is also why dealers quote wider spreads when hedging is harder.

### Basis and the effective price of a futures hedge

The **basis** is $b = S - F$ (spot minus futures). A hedge is set up at time 1 at futures price $F_1$ and closed at time 2. The hedger sells the asset at $S_2$ and gains $F_1 - F_2$ on the short futures position:

$$
\text{effective price} = S_2 + (F_1 - F_2) = F_1 + b_2 .
$$

$F_1$ is known when the hedge is set up; only the **basis at closing**, $b_2$, is uncertain. That is basis risk. At the futures expiry, spot and futures converge and $b_2 = 0$.

::: {.exercise title="Effective price with basis"}
An oil producer sells futures in January at $F_1 = 47$ and closes the hedge in June, when spot is 40 and futures are 42.5. Compute the basis in June, the gain on the futures and the effective selling price.

::: solution
$b_2 = 40 - 42.5 = -2.5$. Futures gain: $47 - 42.5 = 4.5$. Effective price: $40 + 4.5 = 44.5 = F_1 + b_2 = 47 - 2.5$. If the hedge had been held to expiry (basis 0), the effective price would have been 47.
:::
:::

::: pitfalls
- "Hedging error > 0" is not the right statement; the error can have either sign. Its **variance** is positive.
- Judging a hedge by the P&L of the hedge alone. The right test is the risk measure of the hedged portfolio.
:::

::: reading
Hull (2022), Ch. 3.3 (basis risk), Ch. 19.11 (hedging in practice).
:::

## Summary and formula sheet

| Hedge | Exposure measure | Hedge ratio | Direction for a long position |
|---|---|---|---|
| Interest rates | DV01 $= D_{mod} \cdot P \cdot 0.0001$ | $N = \mathrm{DV01}_P / \mathrm{DV01}_H$ | Sell futures / pay fixed |
| FX | Foreign-currency value in EUR | Notional = hedge ratio × exposure | Sell foreign currency forward |
| FX forward | | $F = S\, e^{(r_{EUR} - r_{FC})T}$ | Cost ≈ $r_{FC} - r_{EUR}$ |
| Cross-hedge | $\rho$, $\sigma_S$, $\sigma_F$ | $h^* = \rho\, \sigma_S/\sigma_F$, $N^* = h^* Q_A/Q_F$ | Effectiveness $\rho^2$ |
| Equity | Beta | $N = (\beta - \beta^*) V_P / V_F$ | Sell index futures |
| Options | Greeks | $\Delta V \approx \delta \Delta S + \tfrac12 \Gamma (\Delta S)^2 + \theta \Delta t + \nu \Delta \sigma$ | Buy puts / collar |
| Single names | $\sigma_\varepsilon$, $R^2$ | Not hedgeable with index | Residual = $\sigma_\varepsilon$ |
| Credit | Spread duration | Measured (CDS index as outlook) | |
| Futures hedge | Basis $b = S - F$ | Effective price $= F_1 + b_2$ | |

**Typical exam tasks (A2):** assign risk factors to a given allocation; number of futures or swap notional for a rate hedge (with pay/receive direction); forward rate and hedge cost for an FX hedge; $h^*$ and $N^*$ for a cross-hedge; number of index futures for a beta hedge; remaining risk of a single-name portfolio after an index hedge (tracking error, $R^2$); payoff and cost of a protective put or collar; P&L estimate with Greeks.

### Literature

- Hull, J. (2022): *Options, Futures and Other Derivatives*, 11th ed., Pearson.
- Hull, J. (2018): *Risk Management and Financial Institutions*, 5th ed., Wiley.
- McNeil, A., Frey, R., Embrechts, P. (2015): *Quantitative Risk Management*, revised ed., Princeton University Press.
