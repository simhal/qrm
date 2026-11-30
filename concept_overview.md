---
title: "Basic Concepts in QRM & Introduction to Hedging"
subtitle: "Course overview"
course: "Quantitative Risk Management and Derivative Pricing"
date: "November 2026"
author: "Dr. Simon Haller"
lang: en
---

This overview covers two blocks of the course, each with seven units. Block 1 develops how the risk of a portfolio is measured: from returns and their joint distribution to Value-at-Risk, Expected Shortfall and the attribution of risk to positions and risk factors. It builds on the preceding lectures on mathematical finance and time-series models and applies them rather than re-teaching them. Block 2 uses these tools to reduce risk: it hedges interest-rate, FX, equity-market and credit-spread exposures with futures, forwards, swaps and options, and asks what risk remains and what the hedge costs.

Each block is accompanied by a course guide. Readings refer to McNeil, Frey and Embrechts (2015), *Quantitative Risk Management* (MFE); Hull (2018), *Risk Management and Financial Institutions*; and Hull (2022), *Options, Futures and Other Derivatives*, 11th ed.

## Block 1: Quantitative risk measurement

| # | Unit | Content | Reading |
| --- | --- | --- | --- |
| 1 | Financial risk: expected returns, surprises and losses | Expected vs. unexpected return and loss, sign convention L = −ΔV, volatility vs. harm, taxonomy of financial risk, history of risk management | MFE Ch. 1–2; Hull 2018 intro |
| 2 | From return series to multivariate return models | Geometric Brownian motion as benchmark, √h scaling and its limits, multivariate Brownian motion, portfolio variance w′Σw, multivariate RiskMetrics | Hull 2018; MFE Ch. 2 |
| 3 | Dependence, diversification and loss distributions | Diversification as a joint property, correlation vs. dependence, correlation stress, conditional vs. unconditional loss distributions | MFE dependence chapters |
| 4 | Portfolio VaR and Expected Shortfall | Definitions, VaR and ES under normality, parametric, historical and Monte Carlo estimation, historical ES | MFE risk-measure chapters; Hull 2018 |
| 5 | Credit defaults and coherent/convex risk measures | Default-loss model, VaR is not subadditive, coherence axioms, convex risk measures, entropic risk measure | MFE; Artzner et al. 1999; Hull 2018 |
| 6 | Risk-factor models: rates and credit spreads | Factor models, linearised P&L, duration, convexity, DV01, key rates, spread duration, factor immunization | MFE risk-factor mapping; Hull 2018, 2022 |
| 7 | Risk contributions and attribution | Euler decomposition, volatility, VaR and ES contributions, contributions per risk factor, handover to hedging | MFE aggregation and allocation |

## Block 2: Hedging strategies and risk immunization {.newpage}

| # | Unit | Content | Reading |
| --- | --- | --- | --- |
| 1 | Hedging objectives and the starting portfolio | Factor exposures, stress scenario, objectives before instruments, hedging vs. speculation vs. replication | Hull 2022 Ch. 3; MFE |
| 2 | Interest-rate hedging and immunization | Duration, DV01, convexity, bond futures (cheapest-to-deliver, conversion factor), payer swaps, key-rate immunization | Hull 2022 Ch. 6–7 |
| 3 | FX hedging and cross-hedging | Covered interest parity, forward points, hedge ratio policy, notional drift, minimum-variance cross-hedge | Hull 2022 Ch. 3 |
| 4 | Equity-market hedging: futures and options | Beta targeting with index futures, local vs. FX hedge, protective puts, put spreads, collars, Greek approximation | Hull 2022 Ch. 3, 12, 19 |
| 5 | Basis risk and active portfolios | Basis and effective hedge price, market beta vs. residual risk, R², tracking error, sources of hedge imperfection | Hull 2022 Ch. 3, 19 |
| 6 | Credit-spread exposure and residual credit risk | Spread duration, spread vs. default risk, CDS and CDS indices as partial hedges | Hull 2018; Hull 2022 credit derivatives |
| 7 | Hedge effectiveness, costs and residual risk | Factor neutrality vs. variance minimization, risk report before and after hedging, hedge costs, hedging an objective | Hull 2022 Ch. 3, 6, 19, 29 |
