library(ggplot2)
library(dplyr)

set.seed(123)

# Function to simulate AR(1)
simulate_ar1 <- function(phi, n = 50) {
  eps <- rnorm(n, 0, 1)
  y <- numeric(n)
  for(t in 2:n) {
    y[t] <- phi * y[t-1] + eps[t]
  }
  data.frame(
    time = 1:n,
    y = y,
    phi = factor(phi)
  )
}

# Simulate for different phi values
phis <- c(0.5, 0.9, 1, 1.1)
sim_data <- bind_rows(lapply(phis, simulate_ar1))

pdf("slides//images//AR1_process_simulation.pdf",width=8,height=5)
# Plot
ggplot(sim_data, aes(x = time, y = y, color = phi)) +
  geom_line(size = 1) +
  geom_hline(yintercept = 0, linetype="dashed") +
  labs(
    title = "AR(1) Process Simulation: Stationarity vs Non-Stationarity",
    #subtitle = "φ < 1 → stationary, φ = 1 → random walk, φ > 1 → explosive",
    x = "Time",
    y = "y_t",
    color = expression(phi)
  ) +
  theme_minimal() +
  theme(text = element_text(size = 14))
dev.off()


#### MA process ####
library(ggplot2)
library(dplyr)

set.seed(123)

# Function to simulate MA(1)
simulate_ma1 <- function(theta, n = 50) {
  eps <- rnorm(n, 0, 1)
  y <- numeric(n)
  for(t in 2:n) {
    y[t] <- eps[t] + theta * eps[t-1]
  }
  data.frame(
    time = 1:n,
    y = y,
    theta_val = theta
  )
}

# Different MA(1) coefficients to illustrate invertibility
thetas <- c(-0.9, 0.5, 1, 1.2)
sim_data <- bind_rows(lapply(thetas, simulate_ma1))

pdf("slides//images//MA1_process_simulation.pdf",width=8,height=5)
# Plot
ggplot(sim_data, aes(x = time, y = y, color = as.character(theta_val))) +
  geom_line(size = 1) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "MA(1) Process Simulation: Invertibility vs Non-Invertibility",
    #subtitle = "|θ| < 1 → invertible, |θ| ≥ 1 → non-invertible",
    x = "Time",
    y = "y_t",
    color = expression(theta)
  ) +
  theme_minimal() +
  theme(text = element_text(size = 14))
dev.off()


# ARMA Model #

library(ggplot2)
library(dplyr)
library(tidyr)

set.seed(123)

# Function to simulate ARMA(1,1)
simulate_arma11 <- function(phi, theta, n = 500) {
  eps <- rnorm(n)
  y <- numeric(n)
  y[1] <- eps[1]
  for(t in 2:n){
    y[t] <- phi * y[t-1] + eps[t] + theta * eps[t-1]
  }
  data.frame(
    time = 1:n,
    y = y,
    phi = phi,
    theta = theta,
    label = paste0("AR=", phi, ", MA=", theta)
  )
}

# Define different ARMA(1,1) parameter combinations
params <- list(
  c(0.1, 0.1),
  #c(0.8, 0.2),
  c(0.5, 0.5),
  c(0.9, 0.3)
)

# Simulate each ARMA process and combine
arma_list <- lapply(params, function(p) simulate_arma11(p[1], p[2]))
arma_data <- bind_rows(arma_list)

# Convert label to factor for ggplot legend
arma_data$label <- factor(arma_data$label)

pdf("slides//images//ARMA11_process_simulation.pdf",width=8,height=5)
# Plot the ARMA process
# Plot all ARMA processes together
ggplot(arma_data, aes(x = time, y = y, color = label)) +
  geom_line(size = 1) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Simulated ARMA(1,1) Processes with Different Parameters",
    #subtitle = "Compare effects of AR and MA coefficients",
    x = "Time",
    y = "y_t",
    color = "Parameters"
  ) +
  theme_minimal() +
  theme(text = element_text(size = 14))
dev.off()
