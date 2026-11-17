
binomial_price <- function(S0, K, r, u, d, N, type="call", american=FALSE){
  dt <- 1/N
  q <- ((1 + r*dt) - d) / (u - d)
  
  ST <- S0 * u^(0:N) * d^(N:0)
  
  if(type == "call"){
    V <- pmax(ST - K, 0)
  } else {
    V <- pmax(K - ST, 0)
  }
  
  for(i in N:1){
    V <- (q * V[-1] + (1 - q) * V[-length(V)]) / (1 + r*dt)
    
    if(american){
      S <- S0 * u^(0:(i-1)) * d^((i-1):0)
      if(type == "call"){
        V <- pmax(V, S - K)
      } else {
        V <- pmax(V, K - S)
      }
    }
  }
  return(V[1])
}


mc_bs_call <- function(S0, K, r, sigma, T, N=1e6){
  Z <- rnorm(N)
  ST <- S0 * exp((r - 0.5*sigma^2)*T + sigma * sqrt(T) * Z)
  price <- exp(-r*T) * mean(pmax(ST - K, 0))
  return(price)
}

bs_call <- function(S0, K, r, sigma, T){
  d1 <- (log(S0 / K) + (r + 0.5*sigma^2)*T) / (sigma * sqrt(T))
  d2 <- d1 - sigma * sqrt(T)
  return(S0 * pnorm(d1) - K * exp(-r*T) * pnorm(d2))
}


binomial_price(S0=100,K=100,r=0.05,u=exp(0.2*sqrt(1/10000)),d=exp(-0.2*sqrt(1/10000)),N=10000)
mc_bs_call(S0=100,K=100,r=0.05,sigma=0.2,T=1,N=1e7)
bs_call(S0=100,K=100,r=0.05,sigma=0.2,T=1)


library(ggplot2)
# Parameters
S0 <- 100; K <- 100; r <- 0.05; sigma <- 0.2; T <- 1
# BS price
bs_price <- bs_call(S0, K, r, sigma, T)
# Sequence of N
Ns <- c(10, 25, 50, 100, 250, 500, 1000, 2000, 5000)
bin_prices <- sapply(Ns, function(N){
  u <- exp(sigma * sqrt(T/N))
  d <- exp(-sigma * sqrt(T/N))
  binomial_price(S0, K, r, u, d, N)
})
df_bin <- data.frame(Ns, bin_prices)

pdf("slides//Images//Option_Pricing_Binomial_convergence.pdf",width=8, height=6)
ggplot(df_bin, aes(Ns, bin_prices)) +
  geom_line(color="blue") +
  geom_point(color="blue") +
  geom_hline(yintercept = bs_price, color="red", linetype="dashed") +
  scale_x_log10() +
  labs(title="Convergence of Binomial Price to Black–Scholes Price",
       x="Number of Steps N (log scale)",
       y="Option Price") +
  theme_minimal()
dev.off()

set.seed(1234)
Ns_mc <- c(1e3, 1e4, 1e5, 1e6)
mc_prices <- numeric(length(Ns_mc))
mc_sd <- numeric(length(Ns_mc))
for(i in 1:length(Ns_mc)){
  N <- Ns_mc[i]
  Z <- rnorm(N)
  ST <- S0 * exp((r - 0.5*sigma^2)*T + sigma * sqrt(T) * Z)
  payoff <- pmax(ST - K, 0)
  
  mc_prices[i] <- exp(-r*T) * mean(payoff)
  mc_sd[i] <- exp(-r*T) * sd(payoff) / sqrt(N)
}
df_mc <- data.frame(Ns_mc, mc_prices, mc_sd)

pdf("slides//Images//Option_Pricing_MC_convergence.pdf",width=8, height=6)
ggplot(df_mc, aes(x=Ns_mc, y=mc_prices)) +
  geom_line(color="purple") +
  geom_point(color="purple") +
  geom_errorbar(aes(ymin = mc_prices - 2*mc_sd,
                    ymax = mc_prices + 2*mc_sd),
                width=0.05*Ns_mc, color="gray") +
  geom_hline(yintercept = bs_price, color="red", linetype="dashed") +
  #scale_x_continuous(trans="log10")+
  #scale_x_log10() +
  labs(title="Monte Carlo Convergence to Black–Scholes Price",
       x="Number of simulations N (log scale)",
       y="Option Price") +
  theme_minimal()
dev.off()

set.seed(1)
N <- 200000
Z <- rnorm(N)
ST <- S0 * exp((r - 0.5*sigma^2)*T + sigma * sqrt(T) * Z)
df_ST <- data.frame(ST)
pdf("slides//Images//Option_Pricing_TerminalDistribution.pdf",width=8, height=6)
ggplot(df_ST, aes(ST)) +
  geom_histogram(aes(y=..density..),
                 bins=150, fill="lightblue", color="white") +
  stat_function(fun = dlnorm,
                args=list(meanlog = log(S0) + (r - 0.5*sigma^2)*T,
                          sdlog = sigma*sqrt(T)),
                color="red", size=1) +
  labs(title="Distribution of Terminal Stock Prices (Monte Carlo)",
       x="S(T)",
       y="Density") +
  theme_minimal()
dev.off()

set.seed(42)
# Binomial
N_bin <- 2000
u <- exp(sigma * sqrt(T/N_bin))
d <- exp(-sigma * sqrt(T/N_bin))
p_bin <- binomial_price(S0, K, r, u, d, N_bin)
# Monte Carlo
p_mc <- mc_bs_call(S0, K, r, sigma, T, 2e6)
df_compare <- data.frame(
  Method = c("Black–Scholes", "Binomial (N=2000)", "Monte Carlo (2e6)"),
  Price = c(bs_price, p_bin, p_mc)
)

library(xtable)
print.xtable(xtable(df_compare, digits=c(0,0,5)),
      include.rownames=FALSE,
      file="slides//Images//Option_Pricing_Methods.tex")
