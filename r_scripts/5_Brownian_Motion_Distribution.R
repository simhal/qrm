
setwd("Slides//5. Binomial_Tree_and_Black_Scholes_Model - Slides")

# -----------------------------
# Simulation parameters
# -----------------------------
set.seed(123)

T  <- 1          # time horizon
N  <- 250        # number of steps
dt <- T / N
time <- seq(0, T, length.out = N + 1)

# -----------------------------
# Standard Brownian Motion
# -----------------------------
dW <- rnorm(N, mean = 0, sd = sqrt(dt))
W  <- c(0, cumsum(dW))

# -----------------------------
# Geometric Brownian Motion
# -----------------------------
mu    <- 0.05    # drift
sigma <- 0.2     # volatility
S0    <- 1       # initial value

S <- S0 * exp((mu - 0.5 * sigma^2) * time + sigma * W)

# -----------------------------
# Plotting
# -----------------------------
par(mfrow = c(1, 2))

plot(time, W, type = "l", lwd = 2,
     main = "Standard Brownian Motion",
     xlab = "Time", ylab = "W(t)")

plot(time, S, type = "l", lwd = 2,
     main = "Geometric Brownian Motion",
     xlab = "Time", ylab = "S(t)")

set.seed(123)

# -----------------------------
# Parameters
# -----------------------------
T     <- 1
N     <- 1
dt    <- T / N
M     <- 10000   # number of paths

mu    <- 0.05
sigma <- 0.25
S0    <- 1

# -----------------------------
# Brownian motion at time T
# -----------------------------
dW <- matrix(rnorm(N * M, mean = 0, sd = sqrt(dt)), nrow = N)
W_T <- colSums(dW)   # W_T ~ N(0, T)

# -----------------------------
# Geometric Brownian motion at time T
# -----------------------------
logS_T <- log(S0) + (mu - 0.5 * sigma^2) * T + sigma * W_T
S_T    <- exp(logS_T)

pdf("distribution_BM.pdf",width=8,height=5)
par(mfrow=c(1,2))
hist(W_T, probability = TRUE, breaks = 50,
     main = expression(paste("Distribution of ", W[T])),
     xlab = expression(W[T]))

x <- seq(min(W_T), max(W_T), length.out = 500)
lines(x, dnorm(x, mean = 0, sd = sqrt(T)),
      lwd = 2)

hist(S_T, probability = TRUE, breaks = 50,
     main = expression(paste("Distribution of ", S[T])),
     xlab = expression(S[T]))
x <- seq(min(S_T), quantile(S_T, 0.995), length.out = 500)
lines(x, dlnorm(x,
                meanlog = log(S0) + (mu - 0.5 * sigma^2) * T,
                sdlog   = sigma * sqrt(T)),
      lwd = 2)
dev.off()

