library(ggplot2)
library(dplyr)

set.seed(123)

# True value
true_value <- exp(0.5)

# Settings
R <- 500      # number of repetitions (for variance estimation)
N <- 1000     # samples per replication

# storage
results <- data.frame(
  method = character(),
  estimate = numeric()
)

#---------------------------
# 1. Plain Monte Carlo
#---------------------------
for (r in 1:R) {
  x <- rnorm(N)
  est <- mean(exp(x))
  
  results <- rbind(results,
                   data.frame(method = "MC", estimate = est))
}

#---------------------------
# 2. Antithetic Variates
#---------------------------
for (r in 1:R) {
  z <- rnorm(N/2)
  x1 <- z
  x2 <- -z
  
  est <- mean((exp(x1) + exp(x2)) / 2)
  
  results <- rbind(results,
                   data.frame(method = "Antithetic", estimate = est))
}

#---------------------------
# 3. Control Variates
# Use X as control (E[X]=0)
#---------------------------
for (r in 1:R) {
  x <- rnorm(N)
  fx <- exp(x)
  
  # optimal beta estimated
  beta <- -cov(fx, x) / var(x)
  
  est <- mean(fx + beta * (x - 0))
  
  results <- rbind(results,
                   data.frame(method = "Control Variate", estimate = est))
}

#---------------------------
# 4. Importance Sampling
# Target: E_p[e^X], p=N(0,1)
# Proposal: N(0.1,1)
#---------------------------
for (r in 1:R) {
  x <- rnorm(N, mean = 0.1, sd = 1) # this is h(x)
  
  # log importance weights
  log_w <- dnorm(x, 0, 1, log = TRUE) - dnorm(x, 0.1, 1, log = TRUE) # f(x)/h(x), g(x)=exp(x)
  w <- exp(log_w)
  
  est <- mean(exp(x) * w)
  
  results <- rbind(results,
                   data.frame(method = "Importance Sampling", estimate = est))
}

#---------------------------
# Variance summary
#---------------------------
summary_stats <- results %>%
  group_by(method) %>%
  summarise(
    mean_est = mean(estimate),
    var_est = var(estimate)
  )

print(summary_stats)

#---------------------------
# Visualization: Variance comparison
#---------------------------
chart1 <- ggplot(summary_stats, aes(x = method, y = var_est)) +
  geom_bar(stat = "identity") +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Variance Reduction Across Monte Carlo Methods",
    y = "Variance of estimator",
    x = "Method"
  ) +
  theme_minimal()

#---------------------------
# Optional: distribution of estimates
#---------------------------
chart2 <- ggplot(results, aes(x = estimate, fill = method)) +
  geom_density(alpha = 0.4) +
  geom_vline(xintercept = true_value, linetype = "dashed") +
  labs(
    title = "Distribution of Monte Carlo Estimators",
    x = "Estimate",
    y = "Density"
  ) +
  theme_minimal()

pdf("Slides//7_MC_Simulation//VarianceRedMCMethod.pdf",width=8,height=5)
chart1
dev.off()

pdf("Slides//7_MC_Simulation//DistrMCMethodEstimate.pdf",width=8,height=5)
chart2
dev.off()
