library(rugarch)   # for GARCH simulation
library(ggplot2)
library(dplyr)
library(tidyr)

set.seed(123)

# Simulation function for GARCH(1,1)
simulate_garch <- function(omega, alpha, beta, n = 200) {
  
  spec <- ugarchspec(
    variance.model = list(model = "sGARCH", garchOrder = c(1,1)),
    mean.model = list(armaOrder = c(0,0), include.mean = FALSE),
    fixed.pars = list(omega = omega, alpha1 = alpha, beta1 = beta)
  )
  
  sim <- ugarchpath(spec, n.sim = n)
  
  data.frame(
    time = 1:n,
    y = as.numeric(fitted(sim)),
    sigma = as.numeric(sigma(sim)),
    label = paste0("ω=", omega, ", α=", alpha, ", β=", beta)
  )
}

# Define different GARCH(1,1) parameter sets
params <- list(
  #c(0.0001, 0.1, 0.8),
  c(0.0001, 0.2, 0.5),
  c(0.0001, 0.05, 0.9),
  c(0.0001, 0.3, 0.1)
)

# Simulate all parameter sets and combine
garch_list <- lapply(params, function(p) simulate_garch(p[1], p[2], p[3]))
garch_data <- bind_rows(garch_list)

# Convert label to factor for ggplot legend
garch_data$label <- factor(garch_data$label)

cairo_pdf("Slides//Images//GARCH11_process_simulation.pdf", width=10, height=7)

# Plot simulated GARCH processes
ggplot(garch_data, aes(x = time, y = y, color = label)) +
  geom_line(size = 1) +
  labs(
    title = "Simulated GARCH(1,1) Processes with Different Parameters",
    #subtitle = "Visualizing effect of ω (constant), α (shock) and β (persistence)",
    x = "Time",
    y = "y_t",
    color = "Parameters"
  ) +
  theme_minimal() +
  theme(text = element_text(size = 14))
dev.off()
