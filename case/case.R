# =============================================================================
# Running case for the course guides (Block 1: QRM basics, Block 2: Hedging)
#
# EUR 100m multi-asset allocation, base currency EUR, horizon one month.
# All parameters are ILLUSTRATIVE assumptions (not market data). The script
# computes every case number quoted in Guide_2_Hedging_Strategies.md (Block 1
# uses no case) and writes the figures to guides/figures/.
#
# Base R only. Run from the project root:  Rscript case/case.R
# =============================================================================

options(width = 120)
fig_dir <- file.path("guides", "figures")
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

# -----------------------------------------------------------------------------
# 1. Risk factors (annual volatilities, correlations)
# -----------------------------------------------------------------------------
factors <- c("EqEU", "EqUS", "EqEM", "FX_USD", "FX_EM", "Y_EUR", "Y_USD", "Spread")
f_label <- c("Equity Europe", "Equity USA (USD)", "Equity EM (local)",
             "USD vs EUR", "EM FX vs EUR", "EUR yield", "USD yield",
             "EUR IG spread")
# Equity / FX in return units; yields and spreads as absolute changes (decimal)
vol_a <- c(EqEU = 0.16, EqUS = 0.16, EqEM = 0.20, FX_USD = 0.08, FX_EM = 0.10,
           Y_EUR = 0.0080, Y_USD = 0.0090, Spread = 0.0040)

R <- diag(8); dimnames(R) <- list(factors, factors)
setc <- function(a, b, r) { R[a, b] <<- r; R[b, a] <<- r }
setc("EqEU", "EqUS", 0.80);  setc("EqEU", "EqEM", 0.65); setc("EqUS", "EqEM", 0.65)
setc("EqEU", "FX_USD", -0.20); setc("EqUS", "FX_USD", -0.30); setc("EqEM", "FX_USD", -0.20)
setc("EqEU", "FX_EM", 0.40); setc("EqUS", "FX_EM", 0.40); setc("EqEM", "FX_EM", 0.50)
setc("FX_USD", "FX_EM", 0.30)
setc("EqEU", "Y_EUR", 0.20); setc("EqUS", "Y_EUR", 0.20); setc("EqEM", "Y_EUR", 0.15)
setc("EqEU", "Y_USD", 0.20); setc("EqUS", "Y_USD", 0.20); setc("EqEM", "Y_USD", 0.10)
setc("Y_EUR", "Y_USD", 0.70); setc("FX_USD", "Y_USD", 0.20); setc("FX_EM", "Y_EUR", 0.10)
setc("Spread", "EqEU", -0.60); setc("Spread", "EqUS", -0.50); setc("Spread", "EqEM", -0.50)
setc("Spread", "FX_EM", -0.40); setc("Spread", "Y_EUR", -0.20); setc("Spread", "Y_USD", -0.20)
setc("Spread", "FX_USD", 0.20)
stopifnot(min(eigen(R)$values) > 0)

h <- 1 / 12                                          # one month
Sigma_a <- diag(vol_a) %*% R %*% diag(vol_a); dimnames(Sigma_a) <- dimnames(R)
Sigma_m <- Sigma_a * h                               # sqrt(T) scaling

# -----------------------------------------------------------------------------
# 2. Positions and exposures (EUR m P&L per unit factor change)
# -----------------------------------------------------------------------------
pos <- c("EqEU", "EqUS", "EqEM", "GovEUR", "GovUS", "CorpEUR")
p_label <- c("Equity Europe", "Equity USA", "Equity EM", "Gov. bonds EUR",
             "Gov. bonds US", "Corp. bonds EUR IG")
V <- c(EqEU = 25, EqUS = 20, EqEM = 10, GovEUR = 20, GovUS = 15, CorpEUR = 10)
D <- c(GovEUR = 7, GovUS = 6, CorpEUR = 5)           # modified duration
SD <- c(CorpEUR = 5)                                 # spread duration

B <- matrix(0, 6, 8, dimnames = list(pos, factors))  # return sensitivities
B["EqEU", "EqEU"] <- 1
B["EqUS", c("EqUS", "FX_USD")] <- 1
B["EqEM", c("EqEM", "FX_EM")] <- 1
B["GovEUR", "Y_EUR"] <- -D["GovEUR"]
B["GovUS", "Y_USD"] <- -D["GovUS"]; B["GovUS", "FX_USD"] <- 1
B["CorpEUR", "Y_EUR"] <- -D["CorpEUR"]; B["CorpEUR", "Spread"] <- -SD["CorpEUR"]

E_pos <- B * V                                       # EUR m exposure per position x factor
e0 <- colSums(E_pos)                                 # portfolio factor exposure

z99 <- qnorm(0.99); z975 <- qnorm(0.975); z95 <- qnorm(0.95)
es_k <- function(a) dnorm(qnorm(a)) / (1 - a)        # ES multiplier under normality

risk_stats <- function(e, S = Sigma_m) {
  s <- sqrt(drop(t(e) %*% S %*% e))
  c(sigma_m = s, sigma_a = s * sqrt(12), VaR99 = z99 * s, ES975 = es_k(0.975) * s,
    VaR95 = z95 * s, ES95 = es_k(0.95) * s)
}
factor_rc <- function(e, S = Sigma_m) {              # Euler contributions to sigma
  s <- sqrt(drop(t(e) %*% S %*% e)); drop(e * (S %*% e)) / s
}

cat("\n=== Factor correlation matrix ===\n"); print(round(R, 2))
cat("\n=== Position exposures (EUR m per unit factor change) ===\n"); print(round(E_pos, 1))
cat("\n=== Portfolio factor exposures e0 ===\n"); print(round(e0, 1))

# -----------------------------------------------------------------------------
# 3. Block 1: risk of the allocation
# -----------------------------------------------------------------------------
cat("\n=== Block 1: portfolio risk (EUR m, 1 month, normal, mu = 0) ===\n")
rs0 <- risk_stats(e0); print(round(rs0, 3))
cat(sprintf("ES/VaR multipliers: VaR99 %.3f  ES97.5 %.3f  VaR95 %.3f  ES95 %.3f\n",
            z99, es_k(0.975), z95, es_k(0.95)))

# Position covariance and Euler contributions per position
Cpos <- E_pos %*% Sigma_m %*% t(E_pos)
sig_pos <- sqrt(diag(Cpos))
sig_P <- sqrt(sum(Cpos))
rc_pos <- rowSums(Cpos) / sig_P
ann_vol_pos <- sig_pos * sqrt(12) / V
tab_pos <- data.frame(position = p_label, V = V, vol_pa = round(100 * ann_vol_pos, 1),
                      sigma_m = round(sig_pos, 3), RC_sigma = round(rc_pos, 3),
                      RC_pct = round(100 * rc_pos / sig_P, 1),
                      RC_VaR99 = round(z99 * rc_pos, 3),
                      weight_pct = V)
cat("\n=== Block 1: Euler contributions per position (monthly sigma) ===\n"); print(tab_pos)
cat(sprintf("Sum of stand-alone sigmas %.3f vs portfolio sigma %.3f -> diversification %.3f (%.1f%%)\n",
            sum(sig_pos), sig_P, sum(sig_pos) - sig_P, 100 * (1 - sig_P / sum(sig_pos))))
cat("\nPosition correlation matrix:\n")
print(round(Cpos / outer(sig_pos, sig_pos), 2))

rc_f0 <- factor_rc(e0)
tab_f <- data.frame(factor = f_label, exposure = round(e0, 1),
                    RC_sigma = round(rc_f0, 3), RC_pct = round(100 * rc_f0 / sig_P, 1))
cat("\n=== Block 1: Euler contributions per risk factor ===\n"); print(tab_f)

# Hand exercises Block 1 ---------------------------------------------------------
cat("\n=== Block 1 hand exercises ===\n")
# Unit 4/7: two positions
w2 <- c(60, 40); s2 <- c(0.20, 0.10); r2 <- 0.3
S2 <- diag(s2) %*% matrix(c(1, r2, r2, 1), 2) %*% diag(s2)
sP2 <- sqrt(drop(t(w2) %*% S2 %*% w2))
rc2 <- drop(w2 * (S2 %*% w2)) / sP2
cat(sprintf("Two-asset: sigma_P = %.4f, RC = %.4f, %.4f (pct %.1f / %.1f), VaR99 = %.3f, ES97.5 = %.3f\n",
            sP2, rc2[1], rc2[2], 100 * rc2[1] / sP2, 100 * rc2[2] / sP2, z99 * sP2, es_k(0.975) * sP2))
cat(sprintf("  variance terms: %.1f + %.1f + 2*%.1f\n", (w2[1]*s2[1])^2, (w2[2]*s2[2])^2, w2[1]*w2[2]*r2*s2[1]*s2[2]))
# Practice problem from the slides
XA <- c(4, -2, 0, -7) / 100; XB <- c(-3, -5, 1.5, 1) / 100
Ld <- -(900 * XA + 200 * XB)
Lexact <- -1100 * (9/11 * (exp(XA) - 1) + 2/11 * (exp(XB) - 1))
cat("Practice problem linearised losses:", round(Ld, 2), " exact:", round(Lexact, 2), "\n")
hs_var_es <- function(L, a) {
  Ls <- sort(L); n <- length(L); k <- ceiling(a * n)
  VaR <- Ls[k]
  # general (integral) ES: (1/(1-a)) * int_a^1 q_u du with empirical quantile function
  u <- (1:n) / n; lo <- c(0, u[-n])
  w <- pmax(0, pmin(u, 1) - pmax(lo, a))
  c(VaR = VaR, ES = sum(w * Ls) / (1 - a))
}
print(hs_var_es(Ld, 0.7))
# historical simulation exercise for the guide (10 observations)
L10 <- c(-2.1, 0.4, 1.8, -0.9, 3.6, -1.2, 0.7, 5.1, -0.3, 2.4)
cat("HS 10 obs, alpha 0.9:"); print(hs_var_es(L10, 0.9))
cat("HS 10 obs, alpha 0.8:"); print(hs_var_es(L10, 0.8))
cat("HS 10 obs, alpha 0.75:"); print(hs_var_es(L10, 0.75))

# -----------------------------------------------------------------------------
# 4. Block 2: hedging programme, step by step
# -----------------------------------------------------------------------------
cat("\n=== Block 2: market data (illustrative) ===\n")
EURUSD <- 1.10                     # USD per EUR
S_usd <- 1 / EURUSD                # EUR per USD
r_eur <- 0.02; r_usd <- 0.04; r_jpy <- 0.005
EURJPY <- 160; S_jpy <- 1 / EURJPY
T1 <- 1
F_usd <- S_usd * exp((r_eur - r_usd) * T1)
F_jpy <- S_jpy * exp((r_eur - r_jpy) * T1)
cat(sprintf("USD: S = %.5f EUR, F(1y) = %.5f EUR, forward premium %.2f%%; in USD per EUR: %.4f -> %.4f\n",
            S_usd, F_usd, 100 * (F_usd / S_usd - 1), EURUSD, 1 / F_usd))
cat(sprintf("JPY: S = %.7f EUR, F(1y) = %.7f EUR, forward premium %.2f%%; in JPY per EUR: %.2f -> %.2f\n",
            S_jpy, F_jpy, 100 * (F_jpy / S_jpy - 1), EURJPY, 1 / F_jpy))
F3m <- S_usd * exp((r_eur - r_usd) * 0.25)
cat(sprintf("USD 3m forward: %.5f EUR per USD = %.4f USD per EUR\n", F3m, 1 / F3m))

# --- Step 1: interest rates (DV01) ---
DV01_eur <- sum(D[c("GovEUR", "CorpEUR")] * V[c("GovEUR", "CorpEUR")]) * 1e6 * 1e-4   # EUR
DV01_usd_eurterms <- D["GovUS"] * V["GovUS"] * 1e6 * 1e-4                               # EUR
DV01_usd_usd <- DV01_usd_eurterms * EURUSD                                              # USD
bund_price <- 130; bund_nom <- 100000; bund_D <- 8
bund_val <- bund_price / 100 * bund_nom; bund_DV01 <- bund_D * bund_val * 1e-4
tn_price <- 110; tn_nom <- 100000; tn_D <- 6.5
tn_val <- tn_price / 100 * tn_nom; tn_DV01 <- tn_D * tn_val * 1e-4
N_bund <- DV01_eur / bund_DV01; N_tn <- DV01_usd_usd / tn_DV01
cat(sprintf("\nStep 1 rates: DV01 EUR curve = EUR %.0f; USD curve = EUR %.0f = USD %.0f\n",
            DV01_eur, DV01_usd_eurterms, DV01_usd_usd))
cat(sprintf("  Bund future: value EUR %.0f, DV01 EUR %.0f -> N = %.1f\n", bund_val, bund_DV01, N_bund))
cat(sprintf("  10y T-note future: value USD %.0f, DV01 USD %.2f -> N = %.1f\n", tn_val, tn_DV01, N_tn))
# swap alternative: 10y EUR payer swap, DV01 EUR 8,048 per EUR 10m notional (duration ~8).
# (The LSEG slide quotes 8,048 for EUR 100m; that would imply a duration of 0.8 for a 10y swap.)
N_swap <- DV01_eur / 8048
cat(sprintf("  Alternative: pay fixed in 10y EUR swaps, DV01 8,048 per 10m -> notional EUR %.1f m
", 10 * N_swap))

e1 <- e0; e1["Y_EUR"] <- 0; e1["Y_USD"] <- 0

# --- Step 2: FX (forwards). USD bonds 100%, USD equity 50%. EM FX open. ---
usd_exposure <- e0["FX_USD"]
hedge_usd <- V["GovUS"] * 1.0 + V["EqUS"] * 0.5
e2 <- e1; e2["FX_USD"] <- e1["FX_USD"] - hedge_usd
cost_usd <- hedge_usd * (1 - F_usd / S_usd)          # EUR m p.a. (approx carry)
cat(sprintf("\nStep 2 FX: USD exposure EUR %.1f m; sell forward EUR %.1f m of USD (= USD %.1f m); hedge cost approx EUR %.2f m p.a. (%.2f%%)\n",
            usd_exposure, hedge_usd, hedge_usd * EURUSD, cost_usd, 100 * (1 - F_usd / S_usd)))

# --- Step 3: equity market (index futures), reduce each sleeve's beta 1 -> 0.5 ---
beta_star <- 0.5
sx5e <- 5500; sx5e_mult <- 10;  sx5e_val <- sx5e * sx5e_mult              # EUR
spx  <- 6500; spx_mult <- 50;   spx_val <- spx * spx_mult                  # USD
mxef <- 1300; mxef_mult <- 50;  mxef_val <- mxef * mxef_mult               # USD
N_sx5e <- (1 - beta_star) * V["EqEU"] * 1e6 / sx5e_val
N_spx <- (1 - beta_star) * V["EqUS"] * 1e6 * EURUSD / spx_val
N_mxef <- (1 - beta_star) * V["EqEM"] * 1e6 * EURUSD / mxef_val
cat(sprintf("\nStep 3 equity: Euro Stoxx 50 fut EUR %.0f -> N = %.1f; E-mini S&P USD %.0f -> N = %.1f; MSCI EM fut USD %.0f -> N = %.1f\n",
            sx5e_val, N_sx5e, spx_val, N_spx, mxef_val, N_mxef))
e3 <- e2
e3["EqEU"] <- e2["EqEU"] * beta_star
e3["EqUS"] <- e2["EqUS"] * beta_star
# MSCI EM futures are USD-denominated on a USD index: proxy hedge of EM local equity + EM FX.
# Simplification: futures P&L in EUR ~ EM equity (local) + EM FX; margin only, the USD
# futures P&L itself is small. We treat the hedge as reducing EqEM and FX_EM exposure.
e3["EqEM"] <- e2["EqEM"] * beta_star
e3["FX_EM"] <- e2["FX_EM"] - (1 - beta_star) * V["EqEM"]
# the futures index is quoted in USD: short futures = short (EM local + EM FX - USD FX) -> adds USD exposure
e3["FX_USD"] <- e2["FX_USD"] + (1 - beta_star) * V["EqEM"]

# Full beta hedge for comparison
e3_full <- e2; e3_full[c("EqEU", "EqUS", "EqEM")] <- 0; e3_full["FX_EM"] <- e2["FX_EM"] - V["EqEM"]; e3_full["FX_USD"] <- e2["FX_USD"] + V["EqEM"]

steps <- list("0 Unhedged" = e0, "1 + Rate hedge" = e1, "2 + FX hedge" = e2,
              "3 + Equity beta to 0.5" = e3)
tab_steps <- t(sapply(steps, risk_stats))
cat("\n=== Block 2: risk after each step (EUR m, 1 month) ===\n"); print(round(tab_steps, 3))
cat("Full beta hedge instead of 0.5:\n"); print(round(risk_stats(e3_full), 3))
tab_rc_steps <- sapply(steps, factor_rc); rownames(tab_rc_steps) <- f_label
cat("\nFactor contributions to monthly sigma per step:\n"); print(round(tab_rc_steps, 3))
cat("\nExposures per step:\n"); print(round(sapply(steps, identity), 1))

# Variant: rate hedge alone without the others -> does it reduce risk?
cat("\nOnly rate hedge vs unhedged sigma_m: ", round(risk_stats(e1)["sigma_m"], 3), " vs ", round(rs0["sigma_m"], 3), "\n")

# --- Index options: protective put / collar on Euro Stoxx 50 sleeve ---
bs <- function(S, K, T, r, sig, q = 0, type = "call") {
  d1 <- (log(S / K) + (r - q + sig^2 / 2) * T) / (sig * sqrt(T)); d2 <- d1 - sig * sqrt(T)
  if (type == "call") S * exp(-q * T) * pnorm(d1) - K * exp(-r * T) * pnorm(d2)
  else K * exp(-r * T) * pnorm(-d2) - S * exp(-q * T) * pnorm(-d1)
}
bs_delta <- function(S, K, T, r, sig, q = 0, type = "call") {
  d1 <- (log(S / K) + (r - q + sig^2 / 2) * T) / (sig * sqrt(T))
  if (type == "call") exp(-q * T) * pnorm(d1) else -exp(-q * T) * pnorm(-d1)
}
S0 <- sx5e; Topt <- 0.5; sig_imp <- 0.18; qd <- 0.03
K_put <- 0.90 * S0; K_put2 <- 0.80 * S0; K_call <- 1.10 * S0
P90 <- bs(S0, K_put, Topt, r_eur, sig_imp, qd, "put")
P80 <- bs(S0, K_put2, Topt, r_eur, sig_imp, qd, "put")
C107 <- bs(S0, K_call, Topt, r_eur, sig_imp, qd, "call")
n_opt <- V["EqEU"] * 1e6 / (S0 * sx5e_mult)          # contracts to cover the sleeve
cat(sprintf("\nOptions on Euro Stoxx 50 (S=%.0f, T=0.5, sigma=18%%, r=2%%, q=3%%), contracts to cover EUR 25m: %.1f\n", S0, n_opt))
cat(sprintf("  Put K=%.0f (90%%): %.1f points = %.2f%% of S, cost EUR %.3f m, delta %.3f\n",
            K_put, P90, 100 * P90 / S0, n_opt * P90 * sx5e_mult / 1e6, bs_delta(S0, K_put, Topt, r_eur, sig_imp, qd, "put")))
cat(sprintf("  Put K=%.0f (80%%): %.1f points = %.2f%% of S\n", K_put2, P80, 100 * P80 / S0))
cat(sprintf("  Put spread 90/80: %.1f points = %.2f%% of S, cost EUR %.3f m\n", P90 - P80, 100 * (P90 - P80) / S0, n_opt * (P90 - P80) * sx5e_mult / 1e6))
cat(sprintf("  Call K=%.0f (110%%): %.1f points = %.2f%% -> collar 90/110 net cost %.1f points (%.2f%%)\n",
            K_call, C107, 100 * C107 / S0, P90 - C107, 100 * (P90 - C107) / S0))
# solve call strike for zero-cost collar
f0 <- function(K) bs(S0, K, Topt, r_eur, sig_imp, qd, "call") - P90
Kzc <- uniroot(f0, c(S0, 1.5 * S0))$root
cat(sprintf("  Zero-cost collar call strike: %.0f (%.1f%%)\n", Kzc, 100 * Kzc / S0))
cat(sprintf("  Package delta (per unit index) long index + put90: %.3f; + short call110: %.3f\n",
            1 + bs_delta(S0, K_put, Topt, r_eur, sig_imp, qd, "put"),
            1 + bs_delta(S0, K_put, Topt, r_eur, sig_imp, qd, "put") - bs_delta(S0, K_call, Topt, r_eur, sig_imp, qd, "call")))

# --- Single names: tracking error example ---
cat("\n=== Block 2 unit 5: single-name example ===\n")
sig_B <- 0.16; beta_p <- 1.1; sig_eps <- 0.06
sig_P_s <- sqrt(beta_p^2 * sig_B^2 + sig_eps^2)
R2 <- beta_p^2 * sig_B^2 / sig_P_s^2
cat(sprintf("sigma_P = %.4f, R2 = %.3f, residual after beta hedge = %.4f, hedge reduces vol by %.1f%%\n",
            sig_P_s, R2, sig_eps, 100 * (1 - sig_eps / sig_P_s)))
TE <- sqrt((beta_p - 1)^2 * sig_B^2 + sig_eps^2)
cat(sprintf("Tracking error vs benchmark (unhedged) = %.4f\n", TE))
# 25m sleeve, beta 1.1: N to full hedge
N_sn <- beta_p * 25e6 / sx5e_val
cat(sprintf("Contracts for full beta hedge (beta 1.1, EUR 25m): %.1f; monthly residual sigma EUR %.3f m, VaR99 EUR %.3f m\n",
            N_sn, 25 * sig_eps / sqrt(12), z99 * 25 * sig_eps / sqrt(12)))

# --- Cross hedge exercise ---
cat("\n=== Cross hedge ===\n")
rho_x <- 0.8; sS <- 0.12; sF <- 0.10
hstar <- rho_x * sS / sF
cat(sprintf("h* = %.3f, effectiveness rho^2 = %.2f\n", hstar, rho_x^2))
cat(sprintf("N* for Q_A = 10m, Q_F = 125k: %.1f\n", hstar * 10e6 / 125000))

# --- Credit: what remains in corporates after rate hedge ---
cat("\n=== Credit ===\n")
sp_m <- SD["CorpEUR"] * V["CorpEUR"] * vol_a["Spread"] / sqrt(12)
cat(sprintf("Spread risk of corp sleeve: monthly sigma EUR %.3f m; spread DV01 EUR %.0f; +100bp shock -> EUR %.2f m\n",
            sp_m, SD["CorpEUR"] * V["CorpEUR"] * 1e6 * 1e-4, -SD["CorpEUR"] * V["CorpEUR"] * 0.01))

# -----------------------------------------------------------------------------
# 5. Figures (base R, SVG). Palette: dataviz reference, light mode.
# -----------------------------------------------------------------------------
col1 <- "#2a78d6"; col2 <- "#eb6834"; col3 <- "#1baf7a"
ink <- "#0b0b0b"; ink2 <- "#52514e"; grid_c <- "#e4e3df"
fig <- function(name, w = 7, h = 3.6, expr) {
  svg(file.path(fig_dir, name), width = w, height = h, family = "sans", bg = "white")
  par(mar = c(4, 4.2, 1.2, 1), col.axis = ink2, col.lab = ink, fg = ink2, las = 1,
      cex.axis = 0.85, cex.lab = 0.9, tcl = -0.25, mgp = c(2.6, 0.6, 0))
  expr
  dev.off()
}
hgrid <- function(at) abline(h = at, col = grid_c, lwd = 1)

# (a) Loss distribution with VaR and ES (simulated, fat tails, scaled to the case)
set.seed(42)
nu <- 4
Lsim <- rs0["sigma_m"] * rt(250000, nu) / sqrt(nu / (nu - 2))
VaR_s <- quantile(Lsim, 0.99); ES_s <- mean(Lsim[Lsim >= VaR_s])
cat(sprintf("\nSimulated t4 losses: VaR99 %.3f, ES99 %.3f; normal VaR99 %.3f\n", VaR_s, ES_s, z99 * rs0["sigma_m"]))
fig("loss_distribution.svg", 7, 3.6, {
  br <- seq(-12, 14, by = 0.25)
  hh <- hist(pmin(pmax(Lsim, -11.99), 13.99), breaks = br, plot = FALSE)
  ymax <- max(hh$density)
  plot(NA, xlim = c(-8, 12), ylim = c(0, ymax * 1.12), xlab = "Loss over one month (EUR m)  -  losses positive, gains negative",
       ylab = "Density", axes = FALSE)
  rect(VaR_s, 0, 12, ymax * 1.12, col = "#fdece4", border = NA)
  hgrid(pretty(c(0, ymax))); axis(1, at = seq(-8, 12, 2)); axis(2)
  tail_idx <- hh$mids >= VaR_s
  rect(hh$breaks[-length(hh$breaks)] + 0.02, 0, hh$breaks[-1] - 0.02, hh$density,
       col = ifelse(tail_idx, col2, "#86b6ef"), border = NA)
  abline(v = VaR_s, col = ink, lwd = 2); abline(v = ES_s, col = ink, lwd = 2, lty = 2)
  text(VaR_s, ymax * 1.0, sprintf("VaR 99%% = %.1f", VaR_s), pos = 2, col = ink, cex = 0.8)
  text(ES_s, ymax * 0.80, sprintf("ES 99%% = %.1f", ES_s), pos = 4, col = ink, cex = 0.8)
  text(ES_s, ymax * 0.62, "average of the
worst 1%", pos = 4, col = ink2, cex = 0.75)
  text(-7.8, ymax * 1.0, "Gains", col = ink2, adj = 0, cex = 0.85)
  text((VaR_s + ES_s) / 2, ymax * 0.35, "Worst 1%
of months", col = col2, cex = 0.75)
})

# (b) Diversification: sigma_P vs correlation for the two-asset exercise
fig("diversification.svg", 7, 3.4, {
  rr <- seq(-1, 1, by = 0.01)
  sp <- sapply(rr, function(r) sqrt((60 * 0.2)^2 + (40 * 0.1)^2 + 2 * r * 60 * 40 * 0.2 * 0.1))
  plot(NA, xlim = c(-1, 1), ylim = c(0, 17), xlab = expression("Correlation " * rho),
       ylab = "Volatility (EUR m p.a.)", axes = FALSE)
  hgrid(seq(0, 16, 4)); axis(1); axis(2, at = seq(0, 16, 4))
  abline(h = 16, col = ink2, lty = 2, lwd = 1.5)
  lines(rr, sp, col = col1, lwd = 2.5)
  points(0.3, sP2, pch = 21, bg = col1, col = "white", cex = 1.6, lwd = 2)
  text(0.3, sP2, sprintf("rho = 0.3: %.2f", sP2), pos = 1, col = ink, cex = 0.8, offset = 0.8)
  text(-1, 16.6, "Sum of stand-alone volatilities = 16", col = ink2, cex = 0.8, adj = c(0, 0.5))
})

# (c) Euler contributions per position: stand-alone sigma vs contribution
fig("euler_positions.svg", 7, 3.6, {
  par(mar = c(4, 9.5, 1.2, 1))
  ord <- rev(seq_along(pos))
  m <- rbind(sig_pos[ord], rc_pos[ord])
  bp <- barplot(m, beside = TRUE, horiz = TRUE, names.arg = p_label[ord], col = c("#b7d3f6", col1),
                border = NA, xlim = c(min(0, min(rc_pos)) - 0.05, max(sig_pos) * 1.15),
                xlab = "EUR m (one-month volatility)", space = c(0.15, 0.6), axes = FALSE, cex.names = 0.85)
  abline(v = 0, col = ink2); axis(1)
  text(m[2, ] , bp[2, ], sprintf("%.2f", m[2, ]), pos = 4, cex = 0.7, col = ink)
  legend("bottomright", c("Stand-alone volatility", "Euler contribution"), fill = c("#b7d3f6", col1),
         border = NA, bty = "n", cex = 0.8, text.col = ink)
})

# (d) Factor-group contributions to sigma, stacked, per hedging step
grp <- c(EqEU = "Equity", EqUS = "Equity", EqEM = "Equity", FX_USD = "FX", FX_EM = "FX",
         Y_EUR = "Rates", Y_USD = "Rates", Spread = "Credit")
grp_lv <- c("Equity", "FX", "Rates", "Credit")
G <- sapply(steps, function(e) tapply(factor_rc(e), factor(grp[names(e)], levels = grp_lv), sum))
cat("
Group contributions (monthly sigma):
"); print(round(G, 3))
fig("hedge_steps.svg", 7, 3.8, {
  par(mar = c(4.6, 4.2, 1.2, 8.5), xpd = NA)
  Gp <- pmax(G, 0)
  cols <- c(col1, col2, col3, "#eda100")
  bp <- barplot(Gp, col = cols, border = "white", lwd = 2, names.arg = c("Unhedged", "+ rates", "+ FX", "+ equity
beta 0.5"),
                ylim = c(0, 3), ylab = "Volatility contribution (EUR m, 1 month)", axes = FALSE, cex.names = 0.85, width = 0.7, space = 0.5)
  axis(2, at = seq(0, 3, 0.5))
  tot <- colSums(G)
  text(bp, tot, sprintf("sigma %.2f
VaR99 %.2f", tot, z99 * tot), pos = 3, cex = 0.72, col = ink)
  legend(par("usr")[2] + 0.1, 2.6, rev(grp_lv), fill = rev(cols), border = NA, bty = "n", cex = 0.8, text.col = ink)
})

# (e) Price-yield curve and duration tangent
fig("duration_convexity.svg", 7, 3.6, {
  price <- function(y, c = 0.09, n = 10) sum(c * 100 / (1 + y)^(1:n)) + 100 / (1 + y)^n
  yy <- seq(0.03, 0.15, by = 0.001); pp <- sapply(yy, price)
  y0 <- 0.09; P0 <- price(y0)
  dP <- (price(y0 + 1e-5) - price(y0 - 1e-5)) / 2e-5
  Dmod <- -dP / P0
  plot(NA, xlim = range(100 * yy), ylim = c(60, 160), xlab = "Yield (%)", ylab = "Bond price", axes = FALSE)
  hgrid(seq(60, 160, 20)); axis(1); axis(2, at = seq(60, 160, 20))
  lines(100 * yy, pp, col = col1, lwd = 2.5)
  lines(100 * yy, P0 + dP * (yy - y0), col = col2, lwd = 2, lty = 2)
  points(9, P0, pch = 21, bg = ink, col = "white", cex = 1.4)
  text(3.3, 152, "True price (convex)", col = ink, adj = 0, cex = 0.8)
  text(11.5, 66, "Duration estimate (tangent)", col = ink, adj = 0, cex = 0.8)
  cat(sprintf("Figure bond: 10y 9%% coupon at 9%%: P=%.2f, Dmod=%.2f\n", P0, Dmod))
})

# (f) Payoff diagrams at expiry: unhedged, protective put, collar (per unit index, % of S0)
fig("payoffs.svg", 7, 3.6, {
  ST <- seq(0.6, 1.4, by = 0.005) * S0
  un <- ST / S0 - 1
  pp_ <- (ST + pmax(K_put - ST, 0) - P90 * exp(r_eur * Topt)) / S0 - 1
  cl <- (ST + pmax(K_put - ST, 0) - pmax(ST - K_call, 0) - (P90 - C107) * exp(r_eur * Topt)) / S0 - 1
  plot(NA, xlim = c(-40, 40), ylim = c(-40, 40), xlab = "Index change until expiry (%)",
       ylab = "Value change of position (%)", axes = FALSE)
  hgrid(seq(-40, 40, 20)); axis(1); axis(2, at = seq(-40, 40, 20))
  abline(v = 0, col = grid_c)
  lines(100 * (ST / S0 - 1), 100 * un, col = ink2, lwd = 2, lty = 3)
  lines(100 * (ST / S0 - 1), 100 * pp_, col = col1, lwd = 2.5)
  lines(100 * (ST / S0 - 1), 100 * cl, col = col2, lwd = 2.5)
  legend("topleft", c("Unhedged index", "Index + put 90%", "Collar 90% / 110%"),
         col = c(ink2, col1, col2), lwd = c(2, 2.5, 2.5), lty = c(3, 1, 1), bty = "n", cex = 0.8, text.col = ink)
})

cat("\nFigures written to", fig_dir, "\n")
