

library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)

##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

# stock data
stock.dta <- mydsws$timeSeriesListRequest(instrument = c("@TSLA","@MSFT"),
                                         datatype = c("P"),
                                         startDate="2020-01-31",
                                         endDate="2024-12-31",
                                         frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(timeDate(Date))) %>% rename(TESLA=X.TSLA,MSFT=X.MSFT)

library(dplyr)
library(tidyr)
library(ggplot2)

plot_data <- stock.dta %>%
  pivot_longer(-Date, names_to = "Stock", values_to = "Price") %>%
  group_by(Stock) %>%
  mutate(Return = log(Price) - log(lag(Price))) %>%
  ungroup()

last_points <- plot_data %>%
  group_by(Stock) %>%
  filter(Date == max(Date)) %>%
  ungroup()

price_chart <- ggplot(plot_data, aes(x = Date, y = Price)) +
  geom_line() +
  geom_text(
    data = last_points,
    aes(label = scales::number(Price)),
    hjust = -0.1,
    size = 3
  ) +
  facet_wrap(~Stock, scales = "free", nrow = 2) +
  scale_y_continuous(labels = scales::label_number()) +
  coord_cartesian(clip = "off") +
  theme_bw() +
  xlab("")

pdf("G:\\Privat\\Teaching\\Slides\\Basic concepts in quantitative risk management\\Stock_Portfolio_Price.pdf", width=9, height=6)
price_chart
dev.off()

return_chart <- ggplot(plot_data, aes(x = Date, y = Return)) +
  geom_line() +
  facet_wrap(~Stock, scales = "free", nrow = 2) +
  scale_y_continuous(labels = scales::label_number()) +
  coord_cartesian(clip = "off") +
  theme_bw() +
  xlab("")

pdf("G:\\Privat\\Teaching\\Slides\\Basic concepts in quantitative risk management\\Stock_Portfolio_Return.pdf", width=9, height=6)
return_chart
dev.off()

loss_chart <- ggplot(plot_data%>%filter(Stock=="TESLA")%>%mutate(Return=-Return), aes(x = Date, y = Return)) +
  geom_line() +
  scale_y_continuous(labels = scales::label_number()) +
  coord_cartesian(clip = "off") +
  theme_bw() +
  xlab("")+
  ylab("Percentage-Loss")

pdf("G:\\Privat\\Teaching\\Slides\\Basic concepts in quantitative risk management\\Stock_Portfolio_Loss.pdf", width=9, height=6)
loss_chart
dev.off()


set.seed(123)

# Simulated P&L distribution (skewed to resemble slide)
pnl <- c(
  rnorm(80000, mean = 2.5, sd = 1.2),
  rnorm(20000, mean = 0.5, sd = 2.5)
)

alpha <- 0.05
VaR <- quantile(pnl, alpha)
ES  <- mean(pnl[pnl < VaR])
mu  <- mean(pnl)

# Density data
dens <- density(pnl)
dens_df <- data.frame(x = dens$x, y = dens$y)

# Left tail for shading
tail_df <- dens_df %>% filter(x <= VaR)

var_plot <- ggplot(dens_df, aes(x, y)) +
  geom_line(linewidth = 0.5) +
  
  # Tail shading
  geom_area(
    data = tail_df,
    aes(x, y),
    fill = "red",
    alpha = 0.25
  ) +
  
  # Vertical lines
  geom_vline(xintercept = mu,  linewidth = 0.6) +
  geom_vline(xintercept = VaR, color = "red",  linewidth = 0.8) +
  geom_vline(xintercept = ES,  color = "blue", linewidth = 0.8) +
  
  # Boxed labels
  geom_label(
    aes(x = mu, y = max(dens_df$y) * 0.95,
        label = paste0("Mean profit = ", round(mu, 1))),
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = VaR, y = max(dens_df$y) * 0.85,
        label = paste0("95% VaR = ", round(VaR, 1))),
    color = "red",
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = ES, y = max(dens_df$y) * 0.75,
        label = paste0("95% ES = ", round(ES, 1))),
    color = "blue",
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = VaR + 1.5, y = max(dens_df$y) * 0.12,
        label = "5% probability"),
    color = "red",
    size = 3,
    label.size = 0.2
  ) +
  
  labs(
    title = "Profit & Loss Distribution (P&L)",
    x = NULL,
    y = "probability density"
  ) +
  
  theme_classic(base_size = 13) +
  theme(
    plot.title = element_text(size = 22, face = "bold", hjust = 0.5),
    plot.subtitle = element_text(size = 16, hjust = 0.5)
  ) +
  coord_cartesian(xlim = c(-10, 10))

pdf("G:\\Privat\\Teaching\\Slides\\Images\\PnL_Distribution_VaR.pdf", width=8, height=5)
var_plot
dev.off()


L <- -pnl  # loss = -P&L

alpha <- 0.05
VaR <- quantile(L, 1 - alpha)
ES  <- mean(L[L > VaR])
mu  <- mean(L)

# Density
dens <- density(L)
dens_df <- data.frame(x = dens$x, y = dens$y)

# Right tail (loss tail)
tail_df <- dens_df %>% filter(x >= VaR)

loss_distr <- ggplot(dens_df, aes(x, y)) +
  geom_line(linewidth = 0.5) +
  
  # Tail shading
  geom_area(
    data = tail_df,
    aes(x, y),
    fill = "red",
    alpha = 0.25
  ) +
  
  # Vertical lines
  geom_vline(xintercept = mu,  linewidth = 0.6) +
  geom_vline(xintercept = VaR, color = "red",  linewidth = 0.8) +
  geom_vline(xintercept = ES,  color = "blue", linewidth = 0.8) +
  
  # Boxed labels
  geom_label(
    aes(x = mu, y = max(dens_df$y) * 0.95,
        label = paste0("Mean loss = ", round(mu, 1))),
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = VaR, y = max(dens_df$y) * 0.85,
        label = paste0("95% VaR = ", round(VaR, 1))),
    color = "red",
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = ES, y = max(dens_df$y) * 0.75,
        label = paste0("95% ES = ", round(ES, 1))),
    color = "blue",
    hjust = -0.1,
    size = 3,
    label.size = 0.2
  ) +
  geom_label(
    aes(x = VaR + 1.5, y = max(dens_df$y) * 0.12,
        label = "5% probability"),
    color = "red",
    size = 3,
    label.size = 0.2
  ) +
  
  labs(
    title = "Loss Distribution",
    x = NULL,
    y = "probability density"
  ) +
  
  theme_classic(base_size = 13) +
  theme(
    plot.title = element_text(size = 22, face = "bold", hjust = 0.5),
    plot.subtitle = element_text(size = 16, hjust = 0.5)
  ) +
  coord_cartesian(xlim = c(-10, 10))


pdf("G:\\Privat\\Teaching\\Slides\\Basic concepts in quantitative risk management\\Loss_Distribution_VaR.pdf", width=8, height=5)
loss_distr
dev.off()

#####################
# VaR Methodologies #
#####################
library(mvtnorm)
library(fitHeavyTail)
dta <- data.frame(stock.dta)[,-1]
rownames(dta) <- data.frame(stock.dta)[,1]

#-----------------------
# 0. Prepare data
#-----------------------

# Compute log returns
X <- -(log(dta) - lag(log(dta)))[-1,]

# Portfolio: number of shares per stock
alpha  <- c(1, 2)
Sprice <- tail(dta, 1)  # last stock prices

# Portfolio weights in monetary units
weights <- t(as.numeric(alpha * Sprice))

#-----------------------
# 1. Variance-Covariance (Parametric) VaR
#-----------------------
muhat    <- colMeans(X)   # log-return mean
Sigmahat <- var(X)        # log-return covariance

meanloss <- -sum(weights * muhat)
varloss  <- weights %*% Sigmahat %*% t(weights)

VaR99 <- meanloss + sqrt(varloss) * qnorm(0.99)
ES99  <- meanloss + sqrt(varloss) * dnorm(qnorm(0.99)) / 0.01

#-----------------------
# 2. Historical Simulation VaR
#-----------------------
loss.operator <- function(x, weights) {
  -rowSums((exp(x) - 1) * matrix(weights, nrow = nrow(x), ncol = length(weights), byrow = TRUE))
}

hsdata   <- loss.operator(X, weights)
VaR99.hs <- quantile(hsdata, 0.99)
ES99.hs  <- mean(hsdata[hsdata > VaR99.hs])

#-----------------------
# 3a. Monte Carlo Simulation (Gaussian)
#-----------------------
set.seed(123)
X.new    <- mvtnorm::rmvnorm(1e6, mean = muhat, sigma = Sigmahat)
mcdata   <- loss.operator(X.new, weights)

VaR99.mc <- quantile(mcdata, 0.99)
ES99.mc  <- mean(mcdata[mcdata > VaR99.mc])

#-----------------------
# 3b. Monte Carlo Simulation (t-distribution)
#-----------------------
model    <- fit_mvt(X)  # estimates mean, covariance, nu
X.new    <- mvtnorm::rmvt(
  n = 10000, 
  df = model$nu, 
  sigma = model$scatter, 
  delta = model$mu, 
  type = "shifted"
)
mcdatat  <- loss.operator(X.new, weights)

VaR99.mct <- quantile(mcdatat, 0.99)
ES99.mct  <- mean(mcdatat[mcdatat > VaR99.mct])

#-----------------------
# 4. Visualization
#-----------------------

pdf("G:\\Privat\\Teaching\\Slides\\Images\\Histogram_VaR.pdf", width=8, height=5)
hist(hsdata, nclass = 20, prob = TRUE, 
     main = "Loss Distribution with VaR/ES", xlab = "Loss")

# Add vertical lines for VaR and ES
abline(v = c(VaR99, ES99), col = 1, lwd = 2)        # parametric
abline(v = c(VaR99.hs, ES99.hs), col = 2, lwd = 2)  # historical
abline(v = c(VaR99.mc, ES99.mc), col = 3, lwd = 2)  # MC Gaussian
abline(v = c(VaR99.mct, ES99.mct), col = 4, lwd = 2) # MC t

# Add legend
legend(
  "topleft", 
  legend = c("VaR/ES (Parametric)", "VaR/ES (HS)", "VaR/ES (MC Normal)", "VaR/ES (MC t)"),
  col = 1:4, lty = 1, lwd = 2
)
dev.off()

