
library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)
library(rugarch)

##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

index.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP"),
                                          datatype = c("RI"),
                                          startDate="1987-01-31",
                                          endDate="2024-12-31",
                                          frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(timeDate(Date))) %>%
  rename(SPX=S.PCOMP) %>%
  mutate(ret=c(NA,diff(log(SPX)))) %>%
  select(Date,ret)

###########################
# EWMA vs. ARCH vs. GARCH #
###########################

df <- index.dta %>%
  filter(!is.na(ret)) %>%
  arrange(Date) %>%
  slice(-c(1:5000))

r <- df$ret
T <- length(r)

## Simple historical volatility ##
library(zoo)
sigma_simplevol <- rollapplyr(r,width=252,sd,na.rm=T,fill=NA)

## EWMA ##

lambda <- 0.94
sigma2_ewma <- rep(NA, T)
sigma2_ewma[1] <- var(r)

for (t in 2:T) {
  sigma2_ewma[t] <- lambda * sigma2_ewma[t-1] +
    (1 - lambda) * r[t-1]^2
}

sigma_ewma <- sqrt(sigma2_ewma)

## ARCH ##

spec_arch1 <- ugarchspec(
  variance.model = list(model = "sGARCH",
                        garchOrder = c(1,0)),  # ARCH(1)
  mean.model = list(armaOrder = c(0,0),
                    include.mean = FALSE),
  distribution.model = "norm"
)

fit_arch1 <- ugarchfit(spec_arch1, data = r)
sigma_arch1 <- sigma(fit_arch1)

spec_arch10 <- ugarchspec(
  variance.model = list(model = "sGARCH",
                        garchOrder = c(10,0)),  # ARCH(1)
  mean.model = list(armaOrder = c(0,0),
                    include.mean = FALSE),
  distribution.model = "norm"
)

fit_arch10 <- ugarchfit(spec_arch10, data = r)
sigma_arch10 <- sigma(fit_arch10)

## GARCH ##
spec_garch <- ugarchspec(
  variance.model = list(model = "sGARCH",
                        garchOrder = c(1,1)),
  mean.model = list(armaOrder = c(0,0),
                    include.mean = FALSE),
  distribution.model = "norm"
)

fit_garch <- ugarchfit(spec_garch, data = r)

sigma_garch <- sigma(fit_garch)

alpha <- coef(fit_garch)["alpha1"]
beta  <- coef(fit_garch)["beta1"]
alpha + beta

vol_df <- data.frame(
  Date = df$Date,
  Realized= r,
  Simple = sigma_simplevol,
  EWMA = sigma_ewma,
  ARCH1 = sigma_arch1,
  ARCH10 = sigma_arch10,
  GARCH = sigma_garch
)

vol_long <- vol_df %>%
  select(-Realized) %>%
  pivot_longer(-Date,
               names_to = "Model",
               values_to = "Volatility") %>%
  mutate(Model=case_when(Model=="Simple"~"SMA",
                         Model=="ARCH1"~"ARCH(1)",
                         Model=="ARCH10"~"ARCH(10)",
                         Model=="GARCH"~"GARCH(1,1)",.default=Model)) %>%
  mutate(Model=factor(Model,levels=c("SMA","EWMA","ARCH(1)","ARCH(10)","GARCH(1,1)"))) %>% arrange(Date,Model)

pdf("Slides//Images//Vol_Models_Comparison.pdf", width=10, height=7)

a <- ggplot(vol_long, aes(x = Date, y = Volatility, color = Model)) +
  geom_line(size = 0.8, alpha = 0.7) +                          # slightly thicker lines
  theme_minimal(base_size = 14) +                             # clean minimal theme with larger base font
  labs(
    title = "Volatility Comparison: SMA vs. EWMA vs ARCH vs GARCH",
    y = "Conditional Daily Volatility",
    x = NULL,
    color = "Model"
  ) +
  scale_color_manual(values = c("red", "black", "lightblue", "orange","grey")) +
  scale_y_continuous(labels = scales::percent_format(accuracy = 0.1)) +  # percent format with 1 decimal
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),   # centered bold title
    axis.text = element_text(color = "black"),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()                       # remove minor gridlines for clarity
  )

b <- ggplot(vol_df%>%select(Date,Realized), aes(x = Date, y = Realized)) +
  geom_line(size = 0.8, alpha = 0.7) +                          # slightly thicker lines
  theme_minimal(base_size = 14) +                             # clean minimal theme with larger base font
  labs(
    title = "Realized Return"
  ) +
  scale_y_continuous(labels = scales::percent_format(accuracy = 0.1)) +  # percent format with 1 decimal
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),   # centered bold title
    axis.text = element_text(color = "black"),
    legend.position = "top",
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()                       # remove minor gridlines for clarity
  )+xlab("")+ylab("Realized Return")

gridExtra::grid.arrange(a,b)

dev.off()


library(tseries)

# Standardized residuals
z_arch1  <- residuals(fit_arch1, standardize = TRUE)
z_arch10 <- residuals(fit_arch10, standardize = TRUE)
z_garch  <- residuals(fit_garch, standardize = TRUE)

# EWMA standardized residuals
z_ewma <- r / sigma_ewma

# Log-likelihoods
ll_arch1  <- likelihood(fit_arch1)
ll_arch10 <- likelihood(fit_arch10)
ll_garch  <- likelihood(fit_garch)

# Number of parameters
k_arch1  <- length(coef(fit_arch1))
k_arch10 <- length(coef(fit_arch10))
k_garch  <- length(coef(fit_garch))

AIC_arch1  <- -2 * ll_arch1  + 2 * k_arch1
AIC_arch10 <- -2 * ll_arch10 + 2 * k_arch10
AIC_garch  <- -2 * ll_garch  + 2 * k_garch

BIC_arch1  <- -2 * ll_arch1  + log(T) * k_arch1
BIC_arch10 <- -2 * ll_arch10 + log(T) * k_arch10
BIC_garch  <- -2 * ll_garch  + log(T) * k_garch

lb_test <- function(z) {
  Box.test(z, lag = 20, type = "Ljung-Box")$p.value
}

lb_sq_test <- function(z) {
  Box.test(z^2, lag = 20, type = "Ljung-Box")$p.value
}

jb_test <- function(z) {
  jarque.bera.test(z)$p.value
}

mse <- function(sigma) {
  mean((r^2 - sigma^2)^2, na.rm = TRUE)
}

mse_ewma   <- mse(sigma_ewma)
mse_arch1  <- mse(sigma_arch1)
mse_arch10 <- mse(sigma_arch10)
mse_garch  <- mse(sigma_garch)


persistence_arch1  <- coef(fit_arch1)["alpha1"]
persistence_arch10 <- sum(coef(fit_arch10)[grep("alpha", names(coef(fit_arch10)))])
persistence_garch  <- coef(fit_garch)["alpha1"] + coef(fit_garch)["beta1"]

diagnostic_table <- data.frame(
  Model = c("EWMA",
            "ARCH(1)",
            "ARCH(10)",
            "GARCH(1,1)"),
  
  AIC = c(NA,
          AIC_arch1,
          AIC_arch10,
          AIC_garch),
  
  BIC = c(NA,
          BIC_arch1,
          BIC_arch10,
          BIC_garch),
  
  Persistence = c(lambda,
                  persistence_arch1,
                  persistence_arch10,
                  persistence_garch),
  
  LB_p = c(lb_test(z_ewma),
           lb_test(z_arch1),
           lb_test(z_arch10),
           lb_test(z_garch)),
  
  LB_sq_p = c(lb_sq_test(z_ewma),
              lb_sq_test(z_arch1),
              lb_sq_test(z_arch10),
              lb_sq_test(z_garch)),
  
  JB_p = c(jb_test(z_ewma),
           jb_test(z_arch1),
           jb_test(z_arch10),
           jb_test(z_garch)),
  
  MSE = c(mse_ewma,
          mse_arch1,
          mse_arch10,
          mse_garch)
)

diagnostic_table




# Extract conditional volatility
sigma_t <- sigma(fit_garch)

# 1-step ahead rolling VaR (in-sample conditional VaR)
alpha <- 0.01
VaR_t <- qnorm(alpha) * sigma_t

# Combine into one dataframe
plot_df <- df %>%
  mutate(
    VaR_1pct = VaR_t,
    Exceed = ret < VaR_1pct
  )

pdf("Slides//Images//GARCH_VaR99_Forecasting.pdf", width=8, height=5)

ggplot(plot_df, aes(x = Date)) +
  
  geom_line(aes(y = ret, color = "Returns"), linewidth = 0.5) +
  
  geom_line(aes(y = VaR_1pct, color = "GARCH 99% VaR"),
            linewidth = 0.9) +
  
  geom_point(
    data = plot_df %>% filter(Exceed),
    aes(y = ret),
    color = "red",
    size = 1.5
  ) +
  
  scale_color_manual(values = c(
    "Returns" = "black",
    "GARCH 99% VaR" = "blue"
  )) +
  scale_y_continuous(labels=scales::percent_format())+
  labs(
    title = "Daily Returns and GARCH(1,1) 99% Value-at-Risk",
    subtitle = "Red dots indicate VaR violations",
    y = "Return",
    x = NULL,
    color = ""
  ) +
  
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold")
  )

dev.off()