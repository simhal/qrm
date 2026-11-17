
library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)
library(MASS)

##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

index.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP","DJES50I"),
                                          datatype = c("RI"),
                                          startDate="1987-01-31",
                                          endDate="2024-12-31",
                                          frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(timeDate(Date))) %>% rename(SPX=S.PCOMP,ESX=DJES50I)

dta <- index.dta %>%
  pivot_longer(-Date,names_to="index",values_to="price") %>%
  group_by(index) %>%
  mutate(ret=log(price)-lag(log(price)))

# Normality of daily, weekly, monthly, annual returns + jarque bera test
# Daily log returns
index <- index.dta %>% filter(!is.na(SPX)) %>% select(Date,SPX) %>% arrange(Date)

# Daily log returns
daily <- index %>%
  mutate(ret = log(SPX) - log(lag(SPX))) %>%
  filter(!is.na(ret)) %>%
  mutate(freq = "Daily")

# Weekly log returns (last obs of each ISO week)
weekly <- index %>%
  group_by(year = isoyear(Date), week = isoweek(Date)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  mutate(ret = log(SPX) - log(lag(SPX))) %>%
  filter(!is.na(ret)) %>%
  mutate(freq = "Weekly")

# Monthly log returns (month end)
monthly <- index %>%
  group_by(year = year(Date), month = month(Date)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  mutate(ret = log(SPX) - log(lag(SPX))) %>%
  filter(!is.na(ret)) %>%
  mutate(freq = "Monthly")

# Annual log returns (year end)
annual <- index %>%
  group_by(year = year(Date)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  mutate(ret = log(SPX) - log(lag(SPX))) %>%
  filter(!is.na(ret)) %>%
  mutate(freq = "Annual")

# 2-Year log returns
two_year <- index %>%
  group_by(year = year(Date)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  mutate(ret = log(SPX) - log(lag(SPX, 2))) %>%  # lag by 2 years
  filter(!is.na(ret)) %>%
  mutate(freq = "2-Year")

# 5-Year log returns
five_year <- index %>%
  group_by(year = year(Date)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  mutate(ret = log(SPX) - log(lag(SPX, 5))) %>%  # lag by 5 years
  filter(!is.na(ret)) %>%
  mutate(freq = "5-Year")

# Combine all
rets <- bind_rows(daily, weekly, monthly, annual, two_year, five_year) %>%
  select(Date, freq, ret)

# Combine all returns into one data frame
all_returns <- bind_rows(daily, weekly, monthly, annual)

# Function to compute QQ data
qq_data <- function(x) {
  n <- length(x)
  x_sorted <- sort(x)
  p <- ppoints(n)
  data.frame(theoretical=qnorm(p, mean=mean(x), sd=sd(x)),
             sample=x_sorted)
}

# Apply to each horizon
qq_all <- all_returns %>%
  group_by(freq) %>%
  summarise(data=list(qq_data(ret)), .groups="drop") %>%
  unnest(cols=c(data)) %>%
  mutate(freq=factor(freq,levels=c("Daily","Weekly","Monthly","Annual")))

# Plot using ggplot
chart_freq_norm <- ggplot(qq_all, aes(x=theoretical, y=sample)) +
  geom_point(color="black") +
  geom_abline(intercept=0, slope=1, linetype="dashed", color="black") +
  facet_wrap(~freq, scales="free") +
  theme_minimal() +
  labs(title="QQ-Plots of Returns by Horizon for SPX Index",
       x="Theoretical Quantiles (Normal)",
       y="Sample Quantiles")

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\SPX_Return_Normality_Frequency.pdf", width=9, height=7)
chart_freq_norm
dev.off()

chart_dailyqq_norm <- ggplot(qq_all%>%mutate(freq=as.character(freq))%>%filter(freq=="Daily"), aes(x=theoretical, y=sample)) +
  geom_point(color="black") +
  geom_abline(intercept=0, slope=1, linetype="dashed", color="black") +
  theme_minimal() +
  labs(title="QQ-Plot of Returns for SPX Index",
       x="Theoretical Quantiles (Normal)",
       y="Sample Quantiles")

pdf("G:\\Privat\\Teaching\\Slides\\Images\\SPX_Return_Normality_Exam.pdf", width=6, height=4)
chart_dailyqq_norm
dev.off()

# --- Chart 1 ---
chart1 <- dta %>%
  filter(index=="SPX", !is.na(ret)) %>%
  ggplot(aes(x = Date, y = ret)) +
  geom_line() +
  labs(
    title = "S&P 500 Daily Returns",
    x = "Date",
    y = "Return"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face="bold", hjust = 0.5)
  ) +
  scale_y_continuous(labels=scales::percent_format(), limits=c(-0.2,0.2))

# --- Fit distributions ---
fitt <- fitdistr(dta %>% filter(index=="SPX", !is.na(ret)) %>% pull(ret),"t")
fitn <- fitdistr(dta %>% filter(index=="SPX", !is.na(ret)) %>% pull(ret),"normal")

N <- dta %>% filter(index=="SPX", !is.na(ret)) %>% pull(ret) %>% length()

t_sample <- rt(N, df = fitt$estimate["df"]) * fitt$estimate["s"] + fitt$estimate["m"]
n_sample <- rnorm(N, mean = fitn$estimate["mean"], sd = fitn$estimate["sd"])

# --- Chart 2 ---
chart2 <- tibble(
  idx = 1:N,
  `Normal Distribution` = n_sample,
  `Student-t Distribution` = t_sample
) %>%
  pivot_longer(-idx) %>%
  ggplot(aes(x = idx, y = value)) +
  geom_line() +
  facet_wrap(~name, nrow = 2) +
  labs(
    title = "Simulated Returns from Fitted Distributions",
    x = "Index",
    y = "Simulated Return"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    strip.text = element_text(face="bold"),
    plot.title = element_text(face="bold", hjust = 0.5)
  ) +
  scale_y_continuous(labels=scales::percent_format(), limits=c(-0.2,0.2))

# --- Combine ---
agg_chart <- ggpubr::ggarrange(chart1, chart2, ncol = 1, nrow = 2, heights = c(1,2))

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\SPX_Daily_Return_Realized_Simulated.pdf", width=9, height=6)
agg_chart
dev.off()

# Correlograms

tbl <- tibble(
  SPX = dta %>% filter(index=="SPX", !is.na(ret)) %>% pull(ret),
  `Normal Distribution` = n_sample,
  `Student-t Distribution` = t_sample
)

dat_long <- tbl %>%
  pivot_longer(everything(), names_to="series", values_to="value")

# Funktion zur ACF Berechnung als Tibble
acf_to_tibble <- function(x, series, type){
  a <- acf(x, plot = FALSE)
  tibble(
    lag = as.numeric(a$lag),
    acf = as.numeric(a$acf),
    series = series,
    type = type
  )
}

# --- ACF für Originalwerte ---
acf_raw <- dat_long %>%
  group_by(series) %>%
  group_map(~ acf_to_tibble(.x$value, .y$series, "Returns")) %>%
  bind_rows()

# --- ACF für absolute Werte ---
acf_abs <- dat_long %>%
  group_by(series) %>%
  group_map(~ acf_to_tibble(abs(.x$value), .y$series, "Absolute Returns")) %>%
  bind_rows()

acf_data <- bind_rows(acf_raw, acf_abs) %>%
  mutate(type=factor(type,levels=c("Returns","Absolute Returns"))) %>%
  mutate(series=factor(series,levels=c("SPX","Normal Distribution","Student-t Distribution"))) %>%
  filter(lag<=30)

N <- nrow(tbl)
ci <- 1.96 / sqrt(N)   # 95% Konfidenzband

# ---- Plot ----
cor_chart <- ggplot(acf_data, aes(x = lag, y = acf)) +
  geom_col(width=0.5,fill = "black") +
  geom_hline(yintercept = 0) +
  geom_hline(yintercept = ci, linetype="dashed", color="red") +
  geom_hline(yintercept = -ci, linetype="dashed", color="red") +
  facet_grid(series ~ type) +     # <-- 3 Reihen × 2 Spalten
  labs(
    title = "Correlogram: Returns vs Absolute Returns",
    x = "Lag",
    y = "Autocorrelation"
  ) +
  theme_minimal(base_size = 13) +
  theme(strip.text = element_text(face="bold"))

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\SPX_Autocorrelation_Realized_Simulated.pdf", width=9, height=6)
cor_chart
dev.off()

## QQ PLOT ##

spx <- dta %>%
  filter(index == "SPX", !is.na(ret)) %>%
  pull(ret)

spx_tbl <- tibble(ret = spx)

# --- Fit Normal ---
mu_hat <- mean(spx)
sd_hat <- sd(spx)

# --- Fit Student-t ---
fit_t <- fitdistr(spx, "t")
df_hat <- fit_t$estimate["df"]
mu_t  <- fit_t$estimate["m"]
sd_t  <- fit_t$estimate["s"]

# --- QQ Normal ---
p_norm <- ggplot(spx_tbl, aes(sample = (ret - mu_t) / sd_t)) +
  stat_qq(distribution = qnorm) +
  stat_qq_line(distribution = qnorm, color = "red", linewidth = 1) +
  labs(
    title = "QQ Plot vs Normal",
    x = "Theoretical Quantiles (Normal)",
    y = "Sample Quantiles"
  ) +
  theme_minimal(base_size = 13)

# --- QQ Student-t ---
p_t <- ggplot(spx_tbl, aes(sample = (ret - mu_t) / sd_t)) +
  stat_qq(distribution = qt, dparams = list(df = df_hat)) +
  stat_qq_line(distribution = qt, dparams = list(df = df_hat),
               color = "red", linewidth = 1) +
  labs(
    title = "QQ Plot vs Fitted Student-t",
    x = "Theoretical Quantiles (t)",
    y = "Sample Quantiles"
  ) +
  theme_minimal(base_size = 13)

# --- Side-by-side ---
library(cowplot)

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\SPX_NonNormality_HeavyTails.pdf", width=9, height=6)
plot_grid(p_norm, p_t,
          labels = c("A", "B"),
          ncol = 2,
          align = "hv")
dev.off()

## Skewness and Kurtosis of Stock Indizes ##
dta_clean <- dta %>% filter(!is.na(ret))

# Compute skewness and kurtosis by index
stats <- dta_clean %>%
  group_by(index) %>%
  summarise(
    skew = skewness(ret),
    kurt = kurtosis(ret),   # excess kurtosis = kurtosis - 3 if you prefer
    .groups = "drop"
  )

# Pivot for plotting
stats_long <- stats %>%
  pivot_longer(cols = c(skew, kurt), names_to = "stat", values_to = "value")

# Compute mean and sd per index
norm_params <- dta_clean %>%
  group_by(index) %>%
  summarise(
    mu = mean(ret),
    sigma = sd(ret),
    .groups = "drop"
  )

# Merge parameters back for plotting
dta_plot <- dta_clean %>%
  left_join(norm_params, by = "index") %>% filter(index=="SPX")

# Compute normal overlay as before
norm_overlay <- dta_clean %>%
  group_by(index) %>%
  summarise(
    mu = mean(ret),
    sigma = sd(ret),
    x_vals = list(seq(min(ret), max(ret), length.out = 500)),
    .groups = "drop"
  ) %>%
  unnest(cols = c(x_vals)) %>%
  mutate(y_vals = dnorm(x_vals, mean = mu, sd = sigma))

# Compute skewness and kurtosis per index
stats <- dta_clean %>%
  group_by(index) %>%
  summarise(
    skew = skewness(ret),
    kurt = kurtosis(ret),
    .groups = "drop"
  )

# Position for labels (top-left corner for each index)
stats <- stats %>%
  mutate(
    x_pos = min(dta_clean$ret),
    y_pos = max(norm_overlay$y_vals) * 0.9
  )

# Plot
chart_norm <- ggplot(dta_clean%>%filter(index=="SPX"), aes(x = ret, fill = index)) +
  #geom_histogram(aes(y = after_stat(density)), bins = 80, alpha = 0.3, position = "identity", show.legend = FALSE) +
  geom_density(alpha = 0.4, show.legend = FALSE) +
  geom_line(data = norm_overlay%>%filter(index=="SPX"), aes(x = x_vals, y = y_vals), color = "red", linewidth = 1, show.legend = FALSE) +
  # Add skew/kurt box
  geom_label(
    data = stats,
    aes(x = x_pos+0.05, y = y_pos, label = paste0("Skewness: ", round(skew, 3), "\nKurtosis: ", round(kurt, 3))),
    inherit.aes = FALSE,
    fill = "white",
    label.size = 0.5
  ) +
  labs(
    title = "SPX Index Log Returns vs Fitted Normal Distribution",
    x = "Return",
    y = "Density"
  ) +
  theme_minimal(base_size = 13) +
  theme(legend.position = "none")

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\SPX_Skewness_Kurtosis.pdf", width=9, height=6)
chart_norm
dev.off()

## Multivariate Stylised Facts ##
stock.dta <- mydsws$timeSeriesListRequest(instrument = c("D:SIE","D:BMW"),
                                          datatype = c("RI"),
                                          startDate="1987-01-31",
                                          endDate="2024-12-31",
                                          frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(timeDate(Date))) %>% rename(Siemens=D.SIE,BMW=D.BMW)


library(dplyr)
library(tidyr)
library(ggplot2)

df_lowest <-
  stock.dta %>%
  pivot_longer(-Date) %>%
  group_by(name) %>%
  mutate(ret = log(value) - lag(log(value))) %>%
  pivot_wider(id_cols = Date, names_from = name, values_from = ret) %>%
  mutate(avg_ret = rowMeans(across(c(Siemens, BMW)), na.rm = TRUE)) %>%
  slice_min(avg_ret, n = 5, with_ties = FALSE)

chart_taildependence <- stock.dta %>%
  pivot_longer(-Date) %>%
  group_by(name) %>%
  mutate(ret = log(value) - lag(log(value))) %>%
  filter(ret!=0) %>%
  pivot_wider(id_cols = Date, names_from = name, values_from = ret) %>%
  ggplot(aes(x = Siemens, y = BMW)) +
  geom_point(alpha = 0.6) +
  geom_point(data = df_lowest, color = "red", size = 1) +
  geom_text(
    data = df_lowest,
    aes(label = format(Date, "%Y-%m-%d")),
    vjust = -1,
    size = 2,
    color = "red"
  ) +
  theme_minimal()+
  scale_y_continuous(labels=scales::percent_format(),limits = c(-0.25,0.25))+
  scale_x_continuous(labels=scales::percent_format(),limits = c(-0.25,0.25))+ggtitle("Realized Data")

set.seed(1234)
ret_wide <-
  stock.dta %>%
  pivot_longer(-Date) %>%
  group_by(name) %>%
  mutate(ret = log(value) - lag(log(value))) %>%
  pivot_wider(id_cols = Date, names_from = name, values_from = ret) %>%
  drop_na() %>% filter(Siemens!=0)


# estimate df
library(fitHeavyTail)
set.seed(123456)
model    <- fit_mvt(ret_wide[,c("Siemens","BMW")])  # estimates mean, covariance, nu
sim_data    <- mvtnorm::rmvt(
  n = nrow(ret_wide), 
  df = model$nu, 
  sigma = model$scatter, 
  delta = model$mu, 
  type = "shifted"
)

colnames(sim_data) <- c("Siemens", "BMW")

# --- plot simulated data ---
chart_taildependence_simulated <- ggplot(as_tibble(sim_data), aes(x = Siemens, y = BMW)) +
  geom_point(alpha = 0.6, color = "black") +
  theme_minimal()+
  scale_y_continuous(labels=scales::percent_format(),limits = c(-0.25,0.25))+
  scale_x_continuous(labels=scales::percent_format(),limits = c(-0.25,0.25))+ggtitle("Simulated Data")

pdf("G:\\Privat\\Teaching\\Slides\\Images\\Siemens_BMW_taildependence.pdf", width=9, height=6)
gridExtra::grid.arrange(chart_taildependence,chart_taildependence_simulated)
dev.off()

library(zoo)
# Rolling correlation
# Event dates
events <- data.frame(
  date = as.Date(c("2008-09-15",
                   "2012-07-26",
                   "2015-08-11",
                   "2020-03-16",
                   "2022-02-24")),
  label = c("Lehman Collapse",
            "Draghi 'Whatever it takes'",
            "China Devaluation",
            "COVID Crash",
            "Ukraine Invasion")
)

roll_cor_chart <- stock.dta %>%
  pivot_longer(-Date) %>%
  group_by(name) %>%
  mutate(ret = log(value) - lag(log(value))) %>%
  filter(ret != 0, !is.na(ret)) %>%
  pivot_wider(id_cols = Date, names_from = name, values_from = ret) %>%
  mutate(cor = rollapplyr(
    dplyr::select(., Siemens, BMW),
    width = 250,
    function(x) cor(x[,1], x[,2], use = "pairwise.complete.obs"),
    by.column = FALSE,
    fill = NA
  )) %>%
  filter(Date >= as.Date("2007-01-01"),
         Date <= as.Date("2024-01-01")) %>%
  ggplot(aes(x = Date, y = cor)) +
  geom_line() +
  geom_vline(data = events,
             aes(xintercept = date),
             linetype = "dashed",
             color = "red",
             alpha = 0.7) +
  geom_label(data = events,
             aes(x = date, y = 0.52, label = label),
             angle = 90,
             vjust = -0.4,
             size = 4,
             fill = "white") +
  theme_minimal() +
  xlab("") +
  ylab("Correlation Coefficient")

pdf("G:\\Privat\\Teaching\\Slides\\Images\\Siemens_BMW_roll_correlation.pdf", width=9, height=6)
roll_cor_chart
dev.off()

# Cross-correlation function between return series
ccf_res     <- ccf(ret_wide$Siemens,   ret_wide$BMW,   lag.max = 5, plot = FALSE)
ccf_res_vol <- ccf(ret_wide$Siemens^2, ret_wide$BMW^2, lag.max = 5, plot = FALSE)
library(ggplot2)

ccf_df <- data.frame(
  lag = ccf_res$lag,
  ccf = ccf_res$acf
)

ccf_df_vol <- data.frame(
  lag = ccf_res_vol$lag,
  ccf = ccf_res_vol$acf
)

n <- nrow(ret_wide)
conf <- 1.96 / sqrt(n)

ccf_chart1 <- ggplot(ccf_df, aes(x = lag, y = ccf)) +
  geom_bar(stat = "identity", fill = "black") +
  geom_hline(yintercept = 0, color = "black") +
  labs(
    title = "Cross-Correlation Function of Returns: Siemens vs BMW",
    x = "Lag",
    y = "CCF (Returns)"
  ) +
  theme_minimal() +
  geom_hline(yintercept = c(-conf, conf), linetype = "dashed", color = "red")+
  ylim(c(-0.05,0.6))

ccf_chart2 <- ggplot(ccf_df_vol, aes(x = lag, y = ccf)) +
  geom_bar(stat = "identity", fill = "black") +
  geom_hline(yintercept = 0, color = "black") +
  labs(
    title = "Cross-Correlation Function of Variance: Siemens vs BMW",
    x = "Lag",
    y = "CCF (Variance)"
  ) +
  theme_minimal() +
  geom_hline(yintercept = c(-conf, conf), linetype = "dashed", color = "red")+
  ylim(c(-0.05,0.6))

pdf("G:\\Privat\\Teaching\\Slides\\2. Empirical_Properties_of_Financial_Data\\Siemens_BMW_CCF.pdf", width=11, height=6)
gridExtra::grid.arrange(ccf_chart1,ccf_chart2,nrow=1)
dev.off()




