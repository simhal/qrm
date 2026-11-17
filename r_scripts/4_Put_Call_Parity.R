
library(ggplot2)

# Parameters
K  <- 100      # strike
r  <- 0.05     # interest rate
T  <- 1        # maturity (1 year)
sigma <- 0.2   # volatility

# Black-Scholes functions
d1 <- function(S) {
  (log(S/K) + (r + 0.5*sigma^2)*T) / (sigma*sqrt(T))
}

d2 <- function(S) {
  d1(S) - sigma*sqrt(T)
}

call_price <- function(S) {
  S * pnorm(d1(S)) - K * exp(-r*T) * pnorm(d2(S))
}

put_price <- function(S) {
  K * exp(-r*T) * pnorm(-d2(S)) - S * pnorm(-d1(S))
}

# Underlying price range
S <- seq(50, 150, length.out = 200)

# Data
df <- data.frame(
  S = S,
  C = call_price(S),
  P = put_price(S),
  C_minus_P = call_price(S) - put_price(S),
  RHS = S - K * exp(-r*T)
)

pdf("Slides//Images//Put_Call_Parity.pdf", width=8, height=5)
# Plot
ggplot(df, aes(x = S)) +
  geom_line(aes(y = C, linetype = "Long Call"), size = 1, col="green") +
  geom_line(aes(y = -P, linetype = "Short Put"), size = 1, col="red") +
  #geom_line(aes(y = C_minus_P, linetype = "C - P"), size = 1) +
  geom_line(aes(y = RHS, linetype = "S - K e^{-rT}"), size = 1) +
  labs(
    title = "Put–Call Parity (K=100)",
    x = "Underlying Price (S)",
    y = "Value"
  ) +
  scale_linetype_manual(values = c("dashed", "solid", "dashed")) +
  theme_minimal() +
  theme(legend.title = element_blank())
dev.off()