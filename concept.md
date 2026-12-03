# Course Concept: Basic Concepts in QRM & Introduction to Hedging

Course: Quantitative Risk Management and Derivative Pricing · Blocks taught by Simon · Status: 17 Nov 2026

Two blocks, built on the existing slides (`1_BasicsQRM.tex`, `6_IntroductionHedging.tex`). Block 1 has 7 units, Block 2 has 7 units.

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

EUR 100m running case, base currency EUR, horizon one month; foreign positions unhedged. Used only in Block 2, where it is introduced in unit 1 (`Guide_2_Hedging_Strategies.md` §1.1, numbers from `case/case.R`); Block 1 uses small generic examples. Parameters are illustrative assumptions.

| Position | EUR m | Equity market | FX (EUR view) | Interest rate | Credit spread |
| --- | ---: | --- | --- | --- | --- |
| European equities | 25 | EUR equity | | | |
| US equities | 20 | US equity (local) | USD | | |
| EM equities | 10 | EM equity (local) | EM currency basket | | |
| EUR government bonds | 20 | | | EUR curve, mod. duration 7 | |
| US Treasuries | 15 | | USD | USD curve, mod. duration 6 | |
| EUR IG corporates | 10 | | | EUR curve, duration 5 | EUR IG spread, spread duration 5 |

Net factor exposures (EUR m per unit factor change): equity EUR +25, US +20, EM +10; FX USD +35 (equities 20 + Treasuries 15), EM FX +10; yields EUR −190, USD −90; EUR IG spread −50. First-order P&L: ΔV ≈ 25X_EqEU + 20X_EqUS + 10X_EqEM + 35X_USD + 10X_EMFX − 190Δy_EUR − 90Δy_USD − 50Δs_IG.

## Block 1: Quantitative risk measurement

Source: `Guide_1_Quantitative_Risk_Measurement.md` (chosen 17 Nov 2026; replaces the earlier `quantriskmanagement.md`, which is in git history). Seven units. Builds on the preceding lectures (mathematical finance, time series: GBM, EWMA/GARCH, stylized facts) and applies them rather than re-teaching them. Common thread: market outcomes → portfolio valuation → loss L → risk measure ρ(L) → decision. Arc: returns → multivariate models → dependence → VaR/ES → credit defaults and coherence → risk factors (rates, spreads) → Euler attribution, which hands over to hedging. Examples are small and generic; the EUR 100m allocation appears only in Block 2.

| # | Unit | Content | Reading |
| --- | --- | --- | --- |
| 1 | Financial risk: expected returns, surprises and losses | Expected vs. unexpected return and loss, sign convention L = −ΔV, volatility vs. harm, risk taxonomy (market with sub-factors, credit, market vs. funding liquidity, operational, model; driver, measurement, hedgeability), history as timeline 1952–FRTB with lessons (fat tails, unstable dependence, liquidity) | MFE Ch. 1–2; Hull 2018 intro |
| 2 | From return series to multivariate return models | GBM as benchmark, √h scaling and its limits, multivariate Brownian motion, Σ = BBᵀ, w′Σw, multivariate RiskMetrics | Hull 2018; MFE Ch. 2 |
| 3 | Dependence, diversification and loss distributions | Diversification as joint property, correlation vs. dependence (copula conceptually), correlation stress, conditional vs. unconditional loss distribution | MFE dependence chapters |
| 4 | Portfolio VaR and Expected Shortfall | General (integral) definitions, normal VaR/ES table, parametric/historical/Monte Carlo, historical ES with fractional tail weights (practice problem ES(0.7) = 55.5) | MFE risk-measure chapters; Hull 2018 |
| 5 | Credit defaults and coherent/convex risk measures | EAD·LGD·D, VaR not subadditive (two loans), coherence axioms, convexity, entropic risk measure | MFE; Artzner et al. 1999; Hull 2018 |
| 6 | Risk-factor models: rates and credit spreads | Factor models, ΔV ≈ δ′ΔZ, duration, convexity, DV01, key rates, spread duration, factor immunization as bridge to Block 2 | MFE risk-factor mapping; Hull 2018, 2022 |
| 7 | Risk contributions and attribution | Euler decomposition, volatility/VaR/ES contributions (incl. discrete ES), factor contributions, contribution vs. desirability of hedging | MFE aggregation and allocation |

Corrections to the old slides that still apply: the slide "Risk" defines L as profit (loss is L = −(V(t+1) − V(t))); the slides' practice problem gives ES(0.7) = 44.5, correct is 55.5; R code `1_Stock_Prices_TSLA_MSFT.R` (line 260) computes VaR/ES of the profit instead of the loss.

## Block 2: Hedging strategies and risk immunization

Source: `Guide_2_Hedging_Strategies.md` (chosen 17 Nov 2026; replaces the earlier `hedging.md`, which is in git history). Seven units on the EUR 100m running case (six positions; numbers from `case/case.R`). Framework: net exposure δ_net = δ_P + H·h; factor immunization (set selected components to zero) vs. minimum-variance hedging (minimize δ_net′Σδ_net). A hedge can raise asset-only risk if the hedged exposure was a diversifier.

| # | Unit | Content | Reading |
| --- | --- | --- | --- |
| 1 | Hedging objectives and the starting portfolio | Factor exposures of the allocation, risk-off scenario, objectives before instruments, hedging vs. speculation vs. replication | Hull 2022 Ch. 3; MFE |
| 2 | Interest-rate hedging and immunization | Duration, DV01, convexity; Bund futures (CTD, conversion factor), payer swaps; key-rate immunization | Hull 2022 Ch. 6–7 |
| 3 | FX hedging and cross-hedging | Covered interest parity and quote orientation, forward points are not a fee, hedge ratio policy, notional drift, minimum-variance cross-hedge h* = ρσ_S/σ_F | Hull 2022 Ch. 3 |
| 4 | Equity-market hedging: futures and options | Beta targeting with index futures, local vs. FX hedge, puts, put spreads, collars, Greek approximation | Hull 2022 Ch. 3, 12, 19 |
| 5 | Basis risk and active portfolios | Basis and effective hedge price F₁ + b₂, beta vs. residual risk, R², tracking error, sources of hedge imperfection | Hull 2022 Ch. 3, 19 |
| 6 | Credit-spread exposure and residual credit risk | Spread duration, spread vs. default, CDS and CDS indices as partial hedges | Hull 2018; Hull 2022 credit derivatives |
| 7 | Hedge effectiveness, costs and residual risk | Rate-neutral vs. minimum-variance hedge (h* = 20 vs. 60), case risk report after each step, costs, ALM objective | Hull 2022 Ch. 3, 6, 19, 29 |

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
