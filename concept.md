# Course Concept: Basic Concepts in QRM & Introduction to Hedging

Course: Quantitative Risk Management and Derivative Pricing · Blocks taught by Simon · Status: 16 Nov 2026

Two blocks, built on the existing slides (`1_BasicsQRM.tex`, `6_IntroductionHedging.tex`). Block 1 has 7 units (about 200 min), Block 2 has 7 units (about 190 min). Timings are a first estimate; Block 2 will probably be trimmed later.

## Common thread: risk factor, return, risk

The three concepts are separated carefully in Block 1 and reused in every hedging unit:

```
risk factor change X(t+1)  --[sensitivity / mapping]-->  return r(t+1), loss L(t+1)  --[risk measure rho]-->  risk (volatility, VaR, ES)
```

- **Risk factor:** an observable market variable that drives values (yield curve, EUR/USD, index level, credit spread). It has no position, only a change.
- **Return / loss:** what happens to the value of one's own position = sensitivity × factor change + an unexplained residual. Example, US Treasury from a EUR perspective: return ≈ coupon − duration · Δy + change in EUR/USD.
- **Risk:** a statistic of the distribution of these returns or losses (volatility, VaR, ES), not the return itself. High expected return and high risk are different statements.
- **Hedging** acts in the middle: it changes the sensitivity (duration, FX exposure, beta, delta), not the factor. Whether it worked is shown only by the risk measure on the right. What is not driven by a factor (single names, spreads) cannot be hedged with factor instruments.

## Example allocation and its risk factors

Base currency EUR. Used only in Block 2, where it is introduced in unit 1 and serves as the benchmark; Block 1 uses small generic examples. x = main risk, (x) = secondary risk.

| Asset class | Interest rate | FX (EUR view) | Equity market | Credit |
| --- | --- | --- | --- | --- |
| Equity Europe | | (x) non-euro part | x | |
| Equity USA | | x USD | x | |
| Equity Japan | | x JPY | x | |
| Equity EM | | x EM currencies | x | |
| Government bonds US | x USD curve | x USD | | |
| Government bonds Europe | x EUR curve | | | (x) periphery spreads |
| EM government bonds, hard currency | x USD curve | x USD | | x |
| EM government bonds, local currency | x local curves | x EM currencies | | (x) |
| Corporate bonds US IG | x | x USD | | x |
| Corporate bonds US HY | (x) | x USD | (x) equity-like | x |
| Corporate bonds Europe IG | x | | | x |
| Corporate bonds Europe HY | (x) | | (x) equity-like | x |
| Corporate bonds global | x several curves | x several | | x |

## Block 1: Basic concepts in QRM

Seven units, about 200 minutes, no probability theory. The arc: risk types → risk factors → portfolio value distribution → volatility and quantiles → VaR/ES → coherent risk measures → risk contributions (Euler). Risk contributions per factor lead directly into the hedging block.

| # | Unit | Content | Reading | Notes on existing slides |
| --- | --- | --- | --- | --- |
| 1 | Risk and risk types (~25 min) | Randomness vs. risk (exposure + uncertainty + loss); market, credit and operational risk, each with a simple example, plus liquidity and model risk; short history (Markowitz → 1987/LTCM → RiskMetrics → Basel → financial crisis → FRTB) as motivation for risk measures | MFE Ch. 1, 2.1; Hull 2018 Ch. 1 | Slide "Risk" writes L = future value − current value; that is the profit, the loss is L = −(V(t+1) − V(t)). The risk category slide is only a list; the history stops before FRTB (switch from VaR 99% to ES 97.5%) |
| 2 | Risk factors, returns, risk (~30 min) | Common thread (see above): map typical positions (equities, bonds, foreign-currency assets) to their risk factors (rates, FX, equity market, credit spread); mapping V(t) = f(t, Z(t)); return as sum of factor contributions; linear approximation for an equity portfolio (L ≈ −V(t) Σ wᵢ Xᵢ) | MFE Ch. 2.2 | Slides introduce risk factors only after five Kolmogorov slides; drop the probability slides. The call option example with Black-Scholes and Greeks requires topic 5; drop it or move it to the hedging block (Taylor expansion). Numerical example 422/404 has no stated origin |
| 3 | Portfolio value distribution (~25 min) | V(t+1) is uncertain, V(t) known; P&L and loss distribution as a picture (histogram from Tesla/Microsoft data); sign convention (loss positive); horizon (day, month) and √T scaling with its limits; conditional vs. unconditional only as one sentence (volatility clustering, topics 2/3) | MFE Ch. 2.2 | Slides show the P&L and loss distribution only as two pictures without text; expand, this is the central object of the block |
| 4 | Classical risk measures: volatility and quantiles (~25 min) | Volatility as standard deviation of returns; portfolio volatility σ_P = √(w′Σw) with covariance matrix and correlation; diversification; quantile as "value not exceeded with probability α"; limits of volatility (symmetric, blind to fat tails); correlation measures only linear dependence (one example is enough) | MFE Ch. 2.3, 8.3 | Volatility as a risk measure does not appear in the slides; σ_P only appears hidden in the variance-covariance part. Fold the three slides on correlation vs. dependence in here briefly |
| 5 | Value-at-Risk and Expected Shortfall (~35 min) | VaR as quantile of the loss distribution, "not a maximum loss"; ES as average beyond VaR; VaR/ES under normality (μ + σ·Φ⁻¹(α) and μ + σ·φ(Φ⁻¹(α))/(1−α)); estimation: parametric vs. historical simulation, Monte Carlo only mentioned (topic 7); practice problem with four observations | MFE Ch. 2.3, 9.2 | **Practice problem:** ES(0.7) = 44.5 matches no definition; correct is 55.5. ES is defined once with L > VaR and once with L ≥ VaR; choose one convention. **R code** (`1_Stock_Prices_TSLA_MSFT.R`, line 260): double negation, so it computes VaR/ES of the profit instead of the loss. The integral definition of ES is hard without probability theory; "mean of the worst (1−α)·100% of losses" is enough for the lecture |
| 6 | Coherent risk measures (~25 min) | Four axioms with intuition; volatility is neither monotone nor translation invariant (σ(L + c) = σ(L)); VaR is not subadditive (counterexample with two loans, fits credit risk); ES is coherent; convex risk measures only as an outlook | MFE Ch. 8.1 | VaR counterexample is correct and good. Slide "Examples" calls ES with L ≥ VaR coherent; that only holds for the general definition. The entropic risk measure and the practice problem with a piecewise distribution function require integration; drop or keep as bonus |
| 7 | Risk contributions and Euler decomposition (~35 min) | Question: who in the portfolio carries how much risk? Euler's theorem for positively homogeneous measures: ρ(w) = Σ wᵢ·∂ρ/∂wᵢ; volatility contribution RCᵢ = wᵢ(Σw)ᵢ/σ_P, summing to σ_P; VaR contribution under normality analogous with Φ⁻¹(α); ES contribution E[Lᵢ \| L ≥ VaR] under historical simulation; marginal vs. component contribution; diversification effect; contributions per risk factor instead of per position as transition to hedging | MFE Ch. 8.5 | **Entirely new**; the slides contain nothing on risk contributions or Euler. Well suited to a numerical example with two or three asset classes that can be solved by hand in A1 |

## Block 2: Introduction to hedging

The starting case is the multi-asset allocation above, introduced at the start of this block. The hedgeable risks are peeled out one at a time: first interest rates, then FX, then equity market risk (mainly with index futures, index options as a supplement). Then single-name risk: the allocation is the benchmark, only its risk can be hedged, and the deviation of single names remains as basis risk. Credit risk is measured, not hedged. Seven units, about 190 minutes.

| # | Unit | Content | Reading | Notes on existing slides |
| --- | --- | --- | --- | --- |
| 1 | Starting case: the allocation and its risk factors (~15 min) | Present the allocation, map it to its risk factors and compute its risk contributions per factor with the tools of Block 1; read off which factors are hedgeable; framework "identify factor, measure exposure, neutralise"; hedging vs. speculation; what is hedgeable (liquid instrument exists) and what is only measured; risk before hedging as VaR/ES from Block 1 | Hull 2022 Ch. 3.1–3.2; MFE Ch. 2.2 (mapping) | Slides start with generic examples (airline, exporter) and a single stock; a portfolio starting case is missing. Slide "Types of Risk Exposures" lists equity, rates, vol, credit, but **no FX**. Arguments against hedging are missing |
| 2 | Interest rate risk (~40 min) | Duration and DV01 per bond building block, portfolio DV01 per curve (EUR, USD); hedge with Bund/Treasury futures and swaps; N = D_P·V_P/(D_F·V_F) or DV01 ratio; basis risk: hedging corporate and EM hard-currency bonds with government bond futures leaves the spread open; limits (non-parallel shifts, convexity); EM local currency usually not sensibly hedgeable | Hull 2022 Ch. 4.8–4.10, 6.4, Ch. 7 (swaps); Ch. 3.3 (basis) | Existing material fits well (duration, DV01, LSEG swap). **Contradiction:** two slides say "long fixed bond → receive fixed", the diagram and solution correctly say "pay fixed". DV01 example (42 → €0.42 per €100) is inconsistent. Convexity formula lacks P (or ΔP/P). A payer swap has negative duration; explain "D_S = 4" accordingly |
| 3 | FX risk (~35 min) | FX exposure per currency from the table (USD, JPY, EM); FX forward as hedge; forward rate from covered interest parity F = S·e^((r_EUR − r_FC)T), so hedge cost = interest rate differential (USD hedge costs, JPY hedge earns); hedge ratio (0%, 50%, 100%); bonds almost fully hedged, equities often not (FX as diversifier); equity FX hedge imprecise because the value changes (rolling); EM currencies expensive or only via NDF or proxy currency, cross-hedge with h* = ρ·σ_S/σ_F | Hull 2022 Ch. 5.10 (currency forwards), Ch. 3.4 (cross-hedging) | **Entirely new**; the slides contain nothing on FX. The cross-hedging slide (only h*) can be reused here; add N* = h*·Q_A/Q_F and hedge effectiveness ρ² |
| 4 | Equity market risk (~40 min) | Focus on index futures: beta per region, futures per index (Euro Stoxx 50, S&P 500, Nikkei/TOPIX, MSCI EM), N = β·V_P/V_F, reduce beta to a target β* rather than hedging fully, rolling contracts; after the futures hedge the FX risk on the foreign-currency value remains (link to unit 3); index options as a supplement when upside should be kept: protective put, put spread, collar, cost of protection; Greeks of the hedge package (delta, gamma, vega), delta changes with the market; EM equity via proxy index (cross-hedge, basis risk); payoff diagrams before/after | Hull 2022 Ch. 3.5 (index futures), Ch. 12 (option strategies), Ch. 19 (Greeks) | Beta slides and exercise (26 contracts) usable as is; add V_F = futures price × multiplier. The six Greek exercises are correct but from a dealer's perspective ("dealer sold calls"); for the case, switch to "portfolio + bought index puts". Option strategies (put, collar) are missing. Check Δt = 1/365 labelled as "trading day", rho units and "theta < 0 always" |
| 5 | Single-name risk: portfolio vs. benchmark (~30 min) | The allocation is the benchmark, the actual portfolio holds single names (stocks, individual issuers). Decomposition r_P = β·r_B + α + ε. Index and rate futures or index options only hedge the benchmark part; the deviation of single names (active risk, tracking error σ(r_P − r_B)) remains open as basis risk. Hedge effectiveness = R² of the regression on the index; single-name betas vary. Bonds analogously: issuer spread and curve position vs. the index | Hull 2022 Ch. 3.4–3.5; Hull 2018 Ch. 1 (systematic vs. unsystematic risk) | Beta slides already state "Hedging targets systematic risk, not idiosyncratic risk" and show the rolling beta Apple vs. S&P 500; both fit better here than in unit 4. The basis risk slide defines basis only as S − F; the extension to portfolio vs. index is missing |
| 6 | Credit risk: measure rather than hedge (~15 min) | What remains in IG, HY and EM hard currency after rate and FX hedges is spread and default risk; spread duration as a measure; HY behaves like equity (correlation with equities in stress); measurement via VaR/ES from Block 1; CDS indices (iTraxx, CDX) only mentioned as a possible hedge | Hull 2018 (credit risk chapters); refer to topic 8 (Stefan) | Slides contain nothing beyond the keyword "credit risk"; coordinate with Stefan's credit risk slides |
| 7 | What remains: residual risks and costs (~15 min) | Risk decomposition of the portfolio before/after each step (e.g. VaR after rate, FX and equity hedge); basis risk, parameter uncertainty, discrete rebalancing, transaction costs, hedge costs (interest rate differential, option premium) | Hull 2022 Ch. 19.11 | Slides "Sources of Hedging Error" and "Limits" fit; phrase "hedging error > 0" as "variance of hedging error > 0". Restore the commented-out slide "Futures Hedging" (effective price F₁ + b₂), otherwise the basis calculation is missing |

Suggestion: one running numerical example (e.g. EUR 100m with fixed weights) through all seven units. Each A2 task is then one step of the case, and the R script `6_Hedging.R` could compute the before/after decomposition.

## Exam relevance (A1/A2)

40 minutes with a non-programmable calculator; best suited are tasks already practised on the slides.

- **A1 (Block 1):** assign risk types; set up the loss and linearised loss of a portfolio; portfolio volatility from a covariance matrix; VaR/ES under normality with given Φ⁻¹(α); VaR/ES by historical simulation from a few observations; check axioms or give the subadditivity counterexample; volatility or VaR contributions by Euler for two or three positions.
- **A2 (Block 2):** assign risk factors to a given allocation; number of futures/swaps for the rate hedge (with pay/receive direction); forward rate and hedge cost for the FX hedge; h* and N* for a cross-hedge; number of index futures for a beta hedge; remaining risk of a single-name portfolio after an index hedge (tracking error, R²); payoff and cost of a protective put or collar; P&L estimate with Greeks.

## Open questions

- [ ] Which syllabus version applies (old or new)? This decides whether the blocks run in Python instead of R.
- [ ] How many minutes per session, and does each block get exactly one session?
- [ ] Which ES convention applies in slides and exams (integral definition recommended)?
- [ ] Which chapter is meant by Hull 2022 Ch. 29, and does Hull 2018 Ch. 2 fit? The slide content matches Hull 2018 Ch. 1 and Hull 2022 Ch. 4 and 7 more closely. Please check chapter numbers against the tables of contents.

## Literature

- McNeil, Frey, Embrechts (2015): Quantitative Risk Management (MFE)
- Hull (2018): Risk Management and Financial Institutions
- Hull (2022): Options, Futures and Other Derivatives, 11th ed.
