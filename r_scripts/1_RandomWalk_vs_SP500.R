
library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)

##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

# S&P 500 Index data
SPX.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP"),
                                        datatype = c("PI"),
                                        startDate="1970-01-31",
                                        endDate="-0D",
                                        frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(Date)) %>% rename(SPX="S.PCOMP")

SPX.rets <- SPX.dta %>%
  mutate(SPX=log(SPX/lag(SPX))) %>%
  filter(!is.na(SPX),SPX!=0) %>%
  slice(101:200) %>% pull(SPX)

set.seed(123)

T <- 100          # number of time steps
n_paths <- 10     # number of sample paths

# simulate random shocks
epsilon <- matrix(rnorm(T * n_paths,mean=mean(SPX.rets),sd=sd(SPX.rets)), nrow = T)

# initialize matrix for paths
X <- matrix(0, nrow = T, ncol = n_paths)

# generate random walk
for (i in 2:T) {
  X[i, ] <- X[i - 1, ] + epsilon[i, ]
}


library(tidyverse)

# Convert simulated paths to tidy format
X_df <- as_tibble(X) %>%
  mutate(time = 1:n()) %>%
  pivot_longer(-time, names_to = "path", values_to = "value")

# SPX data frame
spx_df <- tibble(
  time = 1:length(SPX.rets),
  value = cumsum(SPX.rets)
)

# Plot
chart <- ggplot() +
  # simulated paths (background)
  geom_line(data = X_df,
            aes(x = time, y = value, group = path),
            color = "grey70", alpha = 0.6) +
  
  # SPX returns (highlight)
  geom_line(data = spx_df,
            aes(x = time, y = value),
            color = "black", linewidth = 1.2) +
  
  labs(title = "Stochastic Process: Simulated Random Walk vs. S&P 500 Returns",
       subtitle = "Grey lines: simulated paths | Black line: SPX path",
       x = "Time",
       y = expression(X[t])) +
  
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )+
  scale_y_continuous(labels=scales::percent_format())

pdf("Slides//5_BinomialTree//stochastic_process.pdf",width=9,height=6)
chart
dev.off()


## GBM Simulations ##

library(tidyverse)

set.seed(123)

# Parameters
S0 <- 100
mu <- 0.05
sigma <- 0.2
T <- 1       # 1 year
N <- 252     # daily steps
dt <- T / N
time <- seq(0, T, length.out = N+1)
n_paths <- 5

# 1. Euler-Maruyama
S_em <- matrix(0, nrow = N+1, ncol = n_paths)
S_em[1,] <- S0
for (j in 1:n_paths) {
  for (i in 2:(N+1)) {
    Z <- rnorm(1)
    S_em[i,j] <- S_em[i-1,j] + mu*S_em[i-1,j]*dt + sigma*S_em[i-1,j]*sqrt(dt)*Z
  }
}
set.seed(123)
# 2. Log-update (guaranteed positive)
S_log <- matrix(0, nrow = N+1, ncol = n_paths)
S_log[1,] <- S0
for (j in 1:n_paths) {
  for (i in 2:(N+1)) {
    Z <- rnorm(1)
    S_log[i,j] <- S_log[i-1,j] * exp((mu - 0.5*sigma^2)*dt + sigma*sqrt(dt)*Z)
  }
}

# Convert to tidy format for ggplot
em_df <- as_tibble(S_em) %>% mutate(time = time) %>% pivot_longer(-time, names_to = "path", values_to = "S") %>% mutate(type="Euler-Maruyama")
log_df <- as_tibble(S_log) %>% mutate(time = time) %>% pivot_longer(-time, names_to = "path", values_to = "S") %>% mutate(type="Log-update")
df <- bind_rows(em_df,log_df)

# Plot
ggplot(df, aes(x=time, y=S, group=path, color=type)) +
  geom_line(alpha=0.8) +
  scale_color_manual(values=c("Euler-Maruyama"="red", "Log-update"="blue")) +
  labs(title="Geometric Brownian Motion: Euler-Maruyama vs Log-update",
       x="Time", y="S_t",
       color="Simulation Method") +
  theme_minimal(base_size = 14)+facet_wrap(~type)
