# 6 Introduction to Hedging

**Contents**

1. [What is Hedging?](#1-what-is-hedging)
2. [Equity Hedging](#2-equity-hedging)
3. [Fixed Income Hedging](#3-fixed-income-hedging)
4. [Option Hedging](#4-option-hedging)
5. [Basis Risk, Cross-Hedging and the Limits of Hedging](#5-basis-risk-cross-hedging-and-the-limits-of-hedging)

---

## 1 What is Hedging?

### What is Hedging?

**Definition:**

- Hedging = reducing risk by taking offsetting positions

**Important:**

- Not about eliminating all risk
- Trade-off: risk reduction vs. cost (and foregone upside)

**Examples:**

- Equity portfolio hedged with index futures
- Bond portfolio hedged with interest rate derivatives
- Options hedged dynamically using the underlying (delta hedge)

> **Objective:** Reduce exposure to **unwanted risk factors** while retaining desired exposures.

### Hedging vs. Speculation vs. Arbitrage

**Same instruments — different objectives:**

| | Goal | Example |
|---|---|---|
| **Hedging** | Reduce or eliminate risk | Airline hedging fuel prices |
| **Speculation** | Take risk to generate profit | Directional bet on oil prices |
| **Arbitrage** | Exploit price differences (no risk in theory) | Mispricing between spot and futures |

> **Insight:** It is not the instrument that matters — it is the **purpose of the position**.

### Why Hedge?

**Firms and investors hedge to:**

- Reduce earnings and portfolio volatility
- Protect against adverse market movements
- Improve risk-adjusted returns

**Examples:**

- Airline hedging fuel prices
- Exporter hedging exchange rates
- Asset manager hedging market downturns

> **Idea:** Hedging transforms uncertain outcomes into more predictable ones. Focus on which risks to take or avoid.

### Types of Risk Exposures

**Financial assets are exposed to different risk factors:**

| Risk | Driver | Sensitivity measure |
|---|---|---|
| **Equity risk** | Equity price movements | Beta / Delta |
| **Interest rate risk** | Yield changes | Duration |
| **Volatility risk** | Changes in implied volatility | Vega |
| **Credit risk** | Default risk and spreads | — |

> **Question:** Which risk factor do we want to hedge?

### General Hedging Framework

1. **Identify the risk factor** — market, interest rates, volatility, etc.
2. **Measure exposure** — sensitivities (Beta, Duration, Delta, Vega)
3. **Hedge the exposure** — take an offsetting position in a related instrument

$$
\textbf{Goal:} \quad \text{Sensitivity w.r.t. risk factor} = 0
$$

> **Idea:** All hedging problems reduce to neutralizing sensitivities to risk factors.

### Hedging as Risk Neutralization

- **Before hedging:** portfolio value fluctuates with the risk factor
- **After hedging:** an opposing position offsets the movements

$$
\text{Gain in hedge} \approx \text{Loss in portfolio}
$$

> **Intuition:** Hedging works by creating offsetting exposures.

### Static vs. Dynamic Hedging

| | Static hedging | Dynamic hedging |
|---|---|---|
| Mechanics | Hedge is set once and held | Hedge is adjusted over time |
| Example | Beta hedge using futures | Delta hedging of options (delta changes) |
| Trade-off | Simple, but less precise | More accurate, but costly |

> **Insight:** Some assets (e.g. options) require **dynamic hedging** because their sensitivities change over time.

---

## 2 Equity Hedging

### Equity Hedging: Risk Decomposition

**Equity portfolio risks:**

- Market risk (systematic)
- Sector risk
- Idiosyncratic (stock-specific) risk

**Return decomposition:**

$$
r_P = \alpha + \beta\, r_M + \varepsilon
$$

**Interpretation:**

- $\beta\, r_M$: market-driven return (systematic risk)
- $\varepsilon$: idiosyncratic component

> **Idea:** Hedging targets **systematic risk**, not idiosyncratic risk.

### Beta as a Hedging Sensitivity

**Definition:**

$$
\beta = \frac{\operatorname{Cov}(r_P, r_M)}{\operatorname{Var}(r_M)}
$$

**Interpretation:**

- Measures sensitivity to market movements
- $\beta = 1$: moves with the market
- $\beta > 1$: amplified exposure

> **Analogy:** Beta is the **equity equivalent of delta (options)** and duration (bonds).

### Beta Hedging

**Goal:** eliminate market exposure

$$
\beta_{\text{net}} = 0
$$

**Hedge using index futures:**

$$
h = \beta \cdot \frac{V_P}{V_F}
$$

- $V_P$: portfolio value
- $V_F$: value of one futures contract

**Position:** long portfolio $\Rightarrow$ short $h$ futures

### Interpretation: Beta-Neutral Portfolio

- **Before hedging:** portfolio value depends on market movements
- **After hedging:**
  - Market exposure is neutralized
  - Returns driven by $\alpha$ and idiosyncratic risk

$$
r_P^{\text{hedged}} \approx \alpha + \varepsilon
$$

> **Insight:** Beta hedging removes **systematic risk**, not total risk.

### Exercise: Beta Hedging

**Given:**

$$
\beta = 1.3, \quad V_P = 5{,}000{,}000, \quad V_F = 250{,}000
$$

**Task:**

- Compute the hedge ratio to achieve beta neutrality.
- Determine the futures position required.

<details>
<summary><strong>Solution</strong></summary>

$$
h = 1.3 \cdot \frac{5{,}000{,}000}{250{,}000} = 26
$$

**Hedging position:** short 26 index futures.

</details>

### Limitations of Beta Hedging

**Beta hedging is not perfect:**

- Beta is estimated (measurement error)
- Beta may change over time
- Futures may not perfectly track the portfolio

Beta is an **approximation**. Residual risk remains.

### Limitations of Beta Hedging: Apple vs. S&P 500 Index

![Rolling beta hedging: Apple vs. S&P 500](course_material/6_IntroductionHedging/RollingBetaHedging.pdf)

*Figure: rolling beta of Apple vs. the S&P 500 and the resulting hedge performance (see `r_scripts/6_Hedging.R`).*

---

## 3 Fixed Income Hedging

### Fixed Income Hedging: Interest Rate Risk

**Main risk:** changes in interest rates.

Bond prices move inversely with yields:

$$
\Delta P \approx -D_{\text{mod}} \cdot P \cdot \Delta y
$$

**Interpretation:**

- Modified duration $D_{\text{mod}}$ measures sensitivity to yield changes
- Higher duration $\Rightarrow$ larger price impact

> **Key idea:** Hedging aims to eliminate exposure to changes in interest rates.

### Interest Rate Risk: Modified Duration

- Measures the **relative (percentage) change** in bond price when yields change
- Definition:

$$
D_{\text{mod}} = -\frac{1}{P}\frac{\partial P}{\partial y}
$$

- Interpretation: if $D_{\text{mod}} = 5$, a +1% increase in yields $\Rightarrow$ approx. −5% price change

### Modified Duration (Figure)

*Figure: the convex price–yield curve $P(y)$ from the present-value concept (solid) and its tangent at $y = 9\%$, $P = 100$ — the price estimated via modified duration (dashed). The shaded areas between the two curves show the estimation error, which grows with the size of the yield change on both sides.*

```
Price
  |  \
  |   \  ·  ← tangent (duration estimate) lies below the curve
100 ----●
  |       \ ·
  |         \  ·
  |            ‾‾--__   ← true price curve (convex)
  +---------+-------------- y
            9
```

### Interest Rate Risk: DV01 (Dollar Value Sensitivity)

- Measures the **absolute price change** for a 1 basis point move in yields
- Definition:

$$
\text{DV01} = -\frac{\partial P}{\partial y} \cdot 0.0001
$$

- Interpretation: if DV01 = 42, a +1 bp increase in yield $\Rightarrow$ −€0.42 per €100 notional (or −\$42 per \$10,000, depending on scaling)

**Link between $D_{\text{mod}}$ and DV01:**

$$
\text{DV01} = D_{\text{mod}} \times P \times 0.0001
$$

**Intuition:**

- Duration = *percentage sensitivity (risk per unit)*
- DV01 = *P&L sensitivity (risk in euros/dollars)*

### Fixed Income Hedging Instruments

**Common hedging instruments:**

- Treasury futures
- Bond futures
- Interest rate swaps

**Typical strategy:**

- Long bond portfolio $\Rightarrow$ short futures
- Receive fixed in swaps to hedge rising rates

**Note:**

- Futures are often used as **proxy hedges**
- Exact matching instruments may not exist

### Duration as a Hedging Tool

**Hedging principle:** choose positions such that total duration exposure $= 0$.

**Hedge ratio:**

$$
N = \frac{D_P V_P}{D_H V_H}
$$

**Interpretation:**

- Match duration-weighted exposures
- Offset bond risk with futures or swaps

### Exercise: Duration Hedging

**Given:**

- Bond portfolio: $V_P = 2{,}000{,}000$, $D_P = 6$
- Treasury futures: $V_F = 100{,}000$, $D_F = 8$

**Task:** Compute the number of futures contracts for a duration hedge.

<details>
<summary><strong>Solution</strong></summary>

$$
N = \frac{D_P V_P}{D_F V_F} = \frac{6 \cdot 2{,}000{,}000}{8 \cdot 100{,}000} = 15
$$

**Hedging position:** sell 15 futures contracts.

</details>

### Why Duration Hedging Works

- **Before hedging:** the bond loses value when yields increase
- **After hedging:**
  - The futures position gains when yields increase
  - Opposite exposures offset each other

$$
\Delta P_{\text{portfolio}} \approx 0 \quad \text{(for small parallel shifts)}
$$

> **Key insight:** Duration hedging removes **first-order interest rate risk**.

### Duration Hedging Example

**Hedged portfolio return:**

$$
r_{\text{hedged}} = r_{\text{bond}} - (\text{Hedge Ratio}) \cdot r_{\text{futures}}
$$

![Interest rate hedging](course_material/6_IntroductionHedging/InterestRateHedging.pdf)

- Black line: hedged portfolio (lower volatility)
- Hedge reduces exposure to parallel yield shifts
- Residual risk: non-parallel shifts and convexity

### Limitations of Duration Hedging (1): Parallel Shifts Only

Duration hedging is only exact for **parallel yield curve shifts**.

*Figure: an upward-sloping yield curve (maturities 1–15 years) and the same curve shifted up by +1% — all maturities shift by the same amount.*

### Limitations of Duration Hedging (2): Non-Parallel Shifts

Yield curve changes are often **non-parallel**.

*Figure: the original curve and a new curve where short rates fall and long rates rise — the curve steepens. A duration hedge calibrated to a parallel shift does not offset this move.*

### Limitations of Duration Hedging (3): Convexity

Convexity differences create residual risk.

**Duration approximation with convexity:**

$$
\Delta P \approx -D \cdot \Delta y + \tfrac{1}{2}\, C\, (\Delta y)^2
$$

**Implications:**

- Duration hedge fails for large yield changes
- Convexity differences create residual risk

> **Analogy to options:** Duration is a **first-order approximation** (like delta). Convexity plays the role of gamma.

### Interest Rate Exposure: Fixed vs. Floating

| | Fixed-rate position | Floating-rate position |
|---|---|---|
| Cash flows | Fixed | Adjust with market rates |
| Rate sensitivity | Value decreases when rates rise | Value relatively insensitive to rate changes |
| Exposure | **Negative exposure to rate increases** | **Near-zero duration** |

> **Idea:** Hedging often means transforming fixed-rate exposure into floating-rate exposure or vice versa.

### Hedging with Interest Rate Swaps

**Interest rate swap:** exchange fixed payments for floating payments.

**Typical hedge:** long fixed-rate bond $\Rightarrow$ receive fixed, pay floating

**Effect:**

- Fixed bond cash flows + swap $\approx$ floating-rate position
- Reduces sensitivity to interest rate changes

> **Intuition:** The swap cancels fixed payments and replaces them with floating ones.

### Hedging with Interest Rate Swaps (Illustration)

```mermaid
flowchart LR
    Bond[Bond] -- Fixed --> Investor((Investor))
    Swap[Swap] -- Floating --> Investor
    Investor -- Fixed --> Swap
```

**Net effect: floating-rate exposure**

- Fixed (bond) + fixed (swap) $\Rightarrow$ cancel
- Remaining exposure: floating

### Exercise: Hedging with a Swap

**Given:**

- Fixed-rate bond portfolio: $V_P = 5{,}000{,}000$, $D_P = 5$
- Interest rate swap:
  - Notional $= 1{,}000{,}000$
  - Duration of swap (fixed leg): $D_S = 4$

**Task:**

- How many swaps are needed to hedge interest rate risk?
- Should you pay or receive fixed?

<details>
<summary><strong>Solution</strong></summary>

**Step 1: Compute exposure**

$$
D_P V_P = 5 \cdot 5{,}000{,}000 = 25{,}000{,}000
$$

**Step 2: Hedge ratio**

$$
N = \frac{D_P V_P}{D_S \cdot \text{Notional}} = \frac{25{,}000{,}000}{4 \cdot 1{,}000{,}000} = 6.25
$$

**Step 3: Position**

- Enter $\approx 6$ swaps
- **Pay fixed, receive floating**

> **Interpretation:** The swap offsets the fixed-rate exposure, creating a synthetic floating-rate position.

</details>

### Interest-Rate Swaps (LSEG Workspace on 17.04.2026)

| Swap Curve | Swap Pricing |
|---|---|
| ![Swap curve](course_material/6_IntroductionHedging/IRS_Swap_Curve.png) | ![Swap pricing](course_material/6_IntroductionHedging/IRS_Swap_Pricing.png) |

### Exercise: Hedge Using Swap DV01

**From LSEG:** DV01 (10Y swap, €100M) = €8,048

**Assume you are given:** bond portfolio DV01 = €40,000

**Task:** How many swaps are needed to hedge?

<details>
<summary><strong>Solution</strong></summary>

$$
N = \frac{40{,}000}{8{,}048} \approx 5
$$

</details>

---

## 4 Option Hedging

### Option Price Approximation via Taylor Expansion

**Taylor approximation:**

$$
\Delta V \approx
\underbrace{\delta \cdot \Delta S}_{\text{Delta}}
+ \underbrace{\tfrac{1}{2}\Gamma \cdot (\Delta S)^2}_{\text{Gamma}}
+ \underbrace{\theta \cdot \Delta t}_{\text{Theta}}
+ \underbrace{\nu \cdot \Delta\sigma}_{\text{Vega}}
+ \underbrace{\rho \cdot \Delta r}_{\text{Rho}}
$$

| Greek | Driver | Sign (Call) | Sign (Put) |
|---|---|---|---|
| $\delta$ | Underlying $\Delta S$ | $(0, +1)$ | $(-1, 0)$ |
| $\Gamma$ | Curvature $(\Delta S)^2$ | $> 0$ | $> 0$ |
| $\theta$ | Time decay $\Delta t$ | $< 0$ | $< 0$ |
| $\nu$ | Volatility $\Delta\sigma$ | $> 0$ | $> 0$ |
| $\rho$ | Interest rate $\Delta r$ | $> 0$ | $< 0$ |

$\Gamma$ is identical for calls and puts with the same strike and expiry (put–call parity). The factor $\tfrac{1}{2}$ next to $\Gamma$ arises directly from the Taylor expansion.

### Greeks and Hedging

**Hedging intuition:**

- **Delta hedge:** take an offsetting position in the underlying $S$ to neutralise first-order exposure $\delta \cdot \Delta S$
- **Gamma hedge:** add a second option position to neutralise curvature; a delta-only hedge deteriorates as $S$ moves
- **Vega hedge:** match volatility exposure across positions to protect against changes in implied volatility $\Delta\sigma$
- **Theta:** not hedged directly — represents the known, deterministic cost of holding an option position over time
- **Rho:** relevant for longer-dated options; hedge via interest rate derivatives if necessary

### Exercise 1: Impact of Price Change

A dealer has **sold** 2,000 European calls with $\delta = 0.62$ and $\Gamma = 0.018$.

1. Estimate the gain/loss for a \$1 price increase using delta only.
2. Improve the estimate using delta and gamma.
3. Explain why gamma improves the estimate.

<details>
<summary><strong>Solution</strong></summary>

- Delta only: $2000 \cdot 0.62 = 1240$ loss.
- Delta–gamma:

$$
1240 + 0.5 \cdot (2000 \cdot 0.018) \cdot 1^2 = 1258 \text{ loss.}
$$

- Gamma captures curvature $\Rightarrow$ more accurate.

</details>

### Exercise 2: Delta Hedging

A trader is short 500 calls, each with $\delta = 0.58$ and $\Gamma = 0.02$.

1. How many shares are needed to delta-hedge? Does the trader need to buy (go long) or sell (go short) the shares?
2. Assume the trader has delta-hedged the calls. Estimate the P&L if the stock rises by \$2.

<details>
<summary><strong>Solution</strong></summary>

- Hedge $= 500 \cdot 0.58 = 290$ shares **long**.
- P&L (only $\Gamma$ relevant, since the position is $\delta$-hedged):

$$
-500 \cdot \tfrac{1}{2} \cdot 0.02 \cdot 2^2 = -20
$$

</details>

### Exercise 3: Delta–Gamma Hedging

**Portfolio exposures:** $\delta = -50$, $\Gamma = 4$

**Available hedging instruments:**

- Stock: $(\delta, \Gamma) = (1, 0)$
- Option: $(\delta, \Gamma) = (0.70, 1.2)$

**Goal:** Find positions $x$ (stock) and $y$ (option) such that total $\delta = 0$ and $\Gamma = 0$.

<details>
<summary><strong>Solution</strong></summary>

$$
\begin{cases}
-50 + x + 0.70\,y = 0 & \text{(Delta)} \\
\;\;\;4 + 1.2\,y = 0 & \text{(Gamma)}
\end{cases}
$$

$$
y = -\frac{4}{1.2} = -3.33, \qquad x = 50 - 0.70 \cdot y = 50 + 2.33 = 52.33
$$

**Hedging positions:**

- Long 52.33 shares
- Short 3.33 options

</details>

### Exercise 4: Theta and Rho

**Portfolio exposures:** $\Theta = -45$, $\rho = 350$

**Assume:**

- One trading day: $\Delta t = \tfrac{1}{365}$
- Interest rate change: $\Delta r = 10\text{ bps} = 0.001$

**Estimate the P&L if:**

- One day passes
- Interest rates rise by 10 bps
- Both occur (ignore cross-effects)

<details>
<summary><strong>Solution</strong></summary>

Theta effect:

$$
\Delta V_{\Theta} = -45 \cdot \tfrac{1}{365} \approx -0.123
$$

Rho effect:

$$
\Delta V_{\rho} = 350 \cdot 0.001 = 0.35
$$

Total:

$$
\Delta V \approx -0.123 + 0.35 = 0.227
$$

The small interest rate increase more than offsets daily time decay.

</details>

### Exercise 5: Delta–Vega Hedging

**Portfolio exposures:** $\delta = -120$, $\nu = -800$

**Available hedging instruments:**

- Stock: $(\delta, \nu) = (1, 0)$
- Call option: $(\delta, \nu) = (0.4, 50)$

**Goal:** Find positions $x$ (stock) and $y$ (option) such that total $\delta = 0$ and $\nu = 0$.

<details>
<summary><strong>Solution</strong></summary>

$$
\begin{cases}
-120 + x + 0.4\,y = 0 & \text{(Delta)} \\
-800 + 50\,y = 0 & \text{(Vega)}
\end{cases}
$$

$$
y = \frac{800}{50} = 16, \qquad x = 120 - 0.4 \cdot y = 120 - 6.4 = 113.6
$$

**Hedging positions:**

- Long 113.6 shares
- Long 16 call options

</details>

### Exercise 6: Greek Stress Scenario

A call has Greeks $\delta = 0.55$, $\Gamma = 0.019$, $\nu = 38$.

Estimate the value change if:

- The stock rises by 2 ($\Delta S = 2$)
- Volatility rises from 20% to 22% ($\Delta\sigma = 0.02$)
- Both occur (ignore cross-effects)

<details>
<summary><strong>Solution</strong></summary>

Stock move:

$$
\Delta V \approx 0.55 \cdot 2 + \tfrac{1}{2} \cdot 0.019 \cdot 2^2 = 1.1 + 0.038 = 1.138
$$

Volatility move:

$$
\Delta V \approx 38 \cdot 0.02 = 0.76
$$

Combined:

$$
\Delta V \approx 1.138 + 0.76 = 1.898
$$

</details>

### Greek-Based Approximations (1)

**What did we just do?** We approximated the change in option value using a Taylor expansion:

$$
\Delta V \approx
\underbrace{\delta \cdot \Delta S}_{\text{Delta}}
+ \underbrace{\tfrac{1}{2}\Gamma \cdot (\Delta S)^2}_{\text{Gamma}}
+ \underbrace{\theta \cdot \Delta t}_{\text{Theta}}
+ \underbrace{\nu \cdot \Delta\sigma}_{\text{Vega}}
+ \underbrace{\rho \cdot \Delta r}_{\text{Rho}}
$$

**Important: this is only an approximation**

- Based on a **first- and second-order Taylor expansion**
- Accurate only for **small changes** in the underlying parameters ($S$, $\sigma$, …)

### Greek-Based Approximations (2)

**What is missing?** Second-order option Greeks describe how the sensitivities themselves change when the market moves. They also capture interaction effects:

- **Vanna:** interaction between price and volatility ("How delta changes when volatility changes.")
- **Volga:** curvature with respect to volatility ("How vega changes when volatility changes.")

**Takeaway:**

- Greeks provide **local risk sensitivities**, not exact pricing.
- They work well for **small moves**, but can break down in stressed markets.

---

## 5 Basis Risk, Cross-Hedging and the Limits of Hedging

### Basis Risk

**Definition:**

$$
\text{Basis} = \text{Spot Price} - \text{Futures Price}
$$

**Basis risk:**

- Hedge and underlying do not move perfectly together
- Changes in the basis create residual P&L

**Examples:**

- Hedging a corporate bond with Treasury futures
- Hedging (spot) oil prices with oil futures

> **Implication:** Even a "correct" hedge can generate profits or losses.

### Brent Futures Curve (LSEG Workspace on 17.04.2026)

![Brent futures curve](course_material/6_IntroductionHedging/Brent_Futures_Curve.png)

### Illustration of Basis Risk

*Figure: cash price vs. futures price, January–September.*

| Month | Jan | Feb | Mar | Apr | May | Jun | Jul | Aug | Sep |
|---|---|---|---|---|---|---|---|---|---|
| Cash | 40 | 41 | 42 | 42 | 41 | 40 | 40 | 41 | 44 |
| Futures | 47 | 47 | 46.5 | 45.5 | 44 | 42.5 | 41.5 | 42.5 | 44 |
| Basis (cash − futures) | −7 | −6 | −4.5 | −3.5 | −3 | −2.5 | −1.5 | −1.5 | 0 |

- Spot and futures prices converge over time
- Short-term deviations create basis risk
- Hedge effectiveness depends on basis stability

### Cross-Hedging

**Definition:** using a related (but different) asset to hedge risk.

**Optimal (minimum-variance) hedge ratio:**

$$
h^* = \rho\, \frac{\sigma_S}{\sigma_F}
$$

**Interpretation:**

- Higher correlation $\Rightarrow$ more effective hedge
- Lower correlation $\Rightarrow$ higher residual risk

> **Key insight:** Cross-hedging introduces additional basis risk.

### Sources of Hedging Error

**Why hedges sometimes fail in practice:**

- **Discrete rebalancing** (e.g., delta hedging)
- **Parameter uncertainty** (beta, duration, volatility)
- **Model approximation** (Taylor expansion)
- **Basis risk**

> **Connection to earlier sections:**
> - Delta hedge $\Rightarrow$ gamma risk
> - Duration hedge $\Rightarrow$ convexity risk
> - Beta hedge $\Rightarrow$ estimation error

### Delta Hedging Error and Bid–Ask Spreads (1)

- With continuous hedging (idealized case): hedging error $= 0$
- With discrete hedging: hedging error $> 0$
- Hedging error increases with:
  - Higher volatility
  - Longer time between re-hedging
  - Higher gamma (convexity of payoff)

### Delta Hedging Error and Bid–Ask Spreads (2)

**Market-making implication:**

- Traders must bear residual hedging risk
- This risk requires compensation (risk premium)

> **Impact on quoted prices:** Higher expected hedging error $\Rightarrow$ higher risk premium $\Rightarrow$ wider bid–ask spread: Bid $\downarrow$ and Ask $\uparrow$.

*Intuition: dealers widen spreads when hedging becomes more uncertain or more expensive.*

### Limits of Hedging in Practice

- **So far:** we constructed hedges that eliminate risk (in theory)
- **In reality:** hedges are imperfect and residual risks remain

> **Idea:** Hedging reduces risk — it does not eliminate it.

**Main sources of imperfection:**

- Basis risk
- Model and parameter uncertainty
- Discrete trading and transaction costs

### Practical Constraints in Hedging

**Real-world frictions:**

- Transaction costs
- Liquidity constraints
- Bid–ask spreads
- Market impact

**Implications:**

- Continuous hedging is impossible
- Traders accept residual risk
- Optimal hedging balances risk and cost

> **Takeaway:** Perfect hedging is theoretical — practical hedging is about managing trade-offs.
