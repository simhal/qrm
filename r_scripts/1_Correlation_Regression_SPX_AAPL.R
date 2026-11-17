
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
stock.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP","@AAPL"),
                                        datatype = c("RI"),
                                        startDate="1970-01-31",
                                        endDate="-0D",
                                        frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(Date)) %>% rename(SPX="S.PCOMP",AAPL="X.AAPL")

stock.rets <- stock.dta %>%
  pivot_longer(-Date,names_to="Stock",values_to="RI") %>% group_by(Stock) %>% mutate(ret=RI/lag(RI)-1) %>%
  pivot_wider(id_cols=Date,names_from=Stock,values_from=ret)

library(dplyr)
library(ggplot2)
library(zoo)
library(scales)

reg.res <- stock.rets %>% 
  filter(!is.na(SPX)) %>%
  mutate(
    beta = rollapplyr(
      cbind(SPX, AAPL),
      width = 252,
      by.column = FALSE,
      FUN = function(x) coef(lm(x[,2] ~ x[,1]))[2],
      fill = NA
    )
  )

ann_date <- reg.res$Date[round(0.75 * nrow(reg.res))]
mean_beta <- mean(reg.res$beta, na.rm = TRUE)

library(dplyr)
library(ggplot2)
library(zoo)

reg.res <- stock.rets %>% 
  filter(!is.na(SPX)) %>%
  mutate(
    beta = rollapplyr(
      cbind(SPX,AAPL),
      width = 252,
      by.column = FALSE,
      FUN = function(x) coef(lm(x[,2] ~ x[,1]))[2],
      fill = NA
    )
  )

mean_beta <- mean(reg.res$beta, na.rm = TRUE)
ann_date  <- reg.res$Date[round(.75*nrow(reg.res))]

chart <- ggplot(reg.res, aes(Date,beta)) +
  
  geom_ribbon(
    aes(
      ymin = pmin(beta, mean_beta),
      ymax = pmax(beta, mean_beta)
    ),
    alpha=.15
  ) +
  
  geom_line(linewidth=1.1) +
  
  geom_hline(
    yintercept = mean_beta,
    linetype="dashed",
    linewidth=.9
  ) +
  
  labs(
    title="Rolling Market Beta (252-Day Estimate)",
    subtitle="Beta instability implies imperfect hedging",
    x=NULL,
    y=expression(hat(beta))
  ) +
  
  theme_minimal(base_size=16) +
  theme(
    plot.title = element_text(face="bold"),
    panel.grid.minor = element_blank()
  )

pdf("Slides//6_IntroductionHedging//RollingBetaHedging.pdf",width=9,height=6)
chart
dev.off()