

# Volatility smile

library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)
library(dplyr)
library(tidyr)


##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

put.meta.dta <- read_excel("Slides//Binomial_Tree_and_Black_Scholes_Model - Exercises//put_options_data_request.xlsx") %>%
  # Calculate strike price
  mutate(Strike=as.numeric(gsub("^.* ([0-9]+) [A-Za-z]+$", "\\1",Name))) %>%
  mutate(
    Expiry_Full = str_extract(Name, "\\d{1,2}-[A-Za-z]{3}-\\d{2,4}"),
    Expiry_Date = dmy(Expiry_Full)  # %y for 2-digit year
  )

# S&P 500 Index data
SPX.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP"),
                                        datatype = c("PI"),
                                        startDate="2026-01-15",
                                        endDate="2026-01-15",
                                        frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(Date)) %>% rename(SPX="S.PCOMP")


opt <- put.meta.dta %>%
  select(Symbol, Strike, Expiry_Date) %>%
  mutate(
    moneyness = Strike / SPX.dta%>%pull(SPX),
    TTM = as.numeric(Expiry_Date - as.Date("2026-01-15")) / 365
  ) %>%
  filter(TTM > 0) %>%
  filter(between(moneyness, 0.6, 1.1))

target_TTM <- c(0.08, 0.25, 0.5, 1, 2)

opt_sparse <- opt %>%
  group_by(Expiry_Date) %>%
  arrange(moneyness, .by_group = TRUE) %>%
  group_modify(~ {
    n <- nrow(.x)
    idx <- round(seq(1, n, length.out = 9))
    .x[idx, ]
  }) %>%
  ungroup()


chunk_vector <- function(x, n = 20) {
  split(x, ceiling(seq_along(x) / n))
}

# Split symbols into chunks of 20
symbol_chunks <- chunk_vector(opt_sparse$Symbol, n = 20)

# Loop over chunks, request data, combine results
SPX.put.dta <- map_df(symbol_chunks, function(sym_block) {
  
  sym_block <- unique(sym_block)
  
  message("Downloading block: ", paste(sym_block, collapse = ", "))
  
  out <- mydsws$timeSeriesListRequest(
    instrument = sym_block,
    datatype   = "VL",
    startDate  = "2026-01-15",
    endDate    = "2026-01-15",
    frequency  = "D"
  )
  
  as_tibble(out, rownames = "Date") %>%
    mutate(Date = as.Date(Date))
})

surface_dta <- SPX.put.dta %>%
  pivot_longer(-Date, names_to = "Symbol", values_to = "IV") %>%
  left_join(put.meta.dta %>% select(Symbol, Strike, Expiry_Date),
            by = "Symbol") %>%
  left_join(SPX.dta, by = "Date") %>%
  mutate(
    M = Strike / SPX,
    TTM = as.numeric(Expiry_Date - Date) / 365
  ) %>%
  filter(!is.na(IV), TTM > 0, TTM < 2)

library(plotly)
library(akima)

interp_dta <- with(surface_dta,
                   interp(x = M, y = TTM, z = IV, duplicate = "mean")
)

z <- interp_dta$z

keep_x <- apply(z, 1, function(r) any(!is.na(r)))
keep_y <- apply(z, 2, function(c) any(!is.na(c)))

interp_clean <- list(
  x = interp_dta$x[keep_x],
  y = interp_dta$y[keep_y],
  z = z[keep_x, keep_y]
)

p <- plot_ly(
  x = interp_clean$x,
  y = interp_clean$y,
  z = interp_clean$z,
  type = "surface",
  colorbar = list(
    title = list(text = "Implied Volatility")
  )
) %>%
  layout(
    scene = list(
      xaxis = list(title = "Moneyness"),
      yaxis = list(title = "Time to Maturity (Years)"),
      zaxis = list(title = "Implied Volatility")
    )
  )
p

plotly::save_image(
  p,
  file = "..//Images//vol_surface.png",
  width = 1600,
  height = 1200,
  scale = 2
)

htmlwidgets::saveWidget(
  p,
  file = "Slides//Images//vol_surface.png",
  selfcontained = TRUE
)

pdf("Slides/Images/vol_surface.pdf", width = 12, height = 10)
persp(
  interp_clean$x,
  interp_clean$y,
  interp_clean$z,
  xlab = "Moneyness",
  ylab = "Time to Maturity (Years)",
  zlab = "Implied Volatility",
  theta = 120,
  phi = 25,
  ticktype = "detailed",
  col = "grey"
)
dev.off()

