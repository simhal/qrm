
library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)
library(dplyr)
library(tidyr)

##########
## Data ##
##########

library(Refinitiv)
RefinitivJsonConnect(Eikonapplication_id = "271d70ff147b474abc8da37e1a77fe4b1ebbd109")

# Datastream
mydsws <- dsws$new()

# Bond
bond <- rd_GetHistory(
  universe = "91282CPZ8=",
  start = "2026-01-01",
  end   = "2026-03-31",
  interval = "P1D"
) %>%
  as_tibble() %>%
  transmute(
    Date = as.Date(Date),
    Price = (BID + ASK) / 2,
    Duration = MOD_DURTN
  )

# Futures
fut <- mydsws$timeSeriesListRequest(
  instrument = "CTT0326",
  datatype   = "PS",
  startDate  = "2026-01-01",
  endDate    = "2026-03-31",
  frequency  = "D"
) %>%
  as_tibble(rownames = "Date") %>%
  transmute(
    Date = as.Date(Date),
    Fut = CTT0326
  )

base_date <- as.Date("2026-02-11")

df <- bond %>%
  left_join(fut, by = "Date") %>%
  arrange(Date) %>%
  mutate(
    Price = Price / Price[Date == base_date] * 100,
    Fut   = Fut   / Fut[Date == base_date]   * 100
  )

# --- 3. Returns & hedge -------------------------------------------------------

df_ret <- df %>%
  mutate(
    r_bond = Price / lag(Price) - 1,
    r_fut  = Fut   / lag(Fut)   - 1
  )

# Simple duration hedge ratio (can extend later)
hedge_ratio <- 1  

df_ret <- df_ret %>%
  mutate(
    r_hedged = r_bond - hedge_ratio * r_fut
  )

# --- 4. Build performance index ----------------------------------------------

df_plot <- df_ret %>%
  filter(Date <= as.Date("2026-03-10")) %>%
  select(Date, r_bond, r_fut, r_hedged) %>%
  pivot_longer(-Date, names_to = "Series", values_to = "ret") %>%
  group_by(Series) %>%
  mutate(
    perf = cumprod(1 + replace_na(ret, 0))
  )

# --- 5. Plot ------------------------------------------------------------------

chart <- ggplot(df_plot, aes(Date, perf, color = Series)) +
  geom_line(size = 1.2) +
  
  # Highlight hedged portfolio
  scale_color_manual(
    values = c(
      "r_bond"   = "steelblue",
      "r_fut"    = "darkorange",
      "r_hedged" = "black"
    ),
    labels = c(
      "Bond",
      "Futures",
      "Hedged Portfolio"
    )
  ) +
  
  labs(
    title = "Interest Rate Hedging with Treasury Futures",
    subtitle = "Performance indexed to 100 on Feb 11, 2026",
    x = NULL,
    y = "Cumulative Performance",
    color = NULL
  ) +
  
  scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
  
  theme_minimal(base_size = 14) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

pdf("Slides//6_IntroductionHedging//InterestRateHedging.pdf",width=9,height=6)
chart
dev.off()