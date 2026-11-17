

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
                                        startDate="2026-02-15",
                                        endDate="2026-02-15",
                                        frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(Date)) %>% rename(SPX="S.PCOMP")


opt <- put.meta.dta %>%
  select(Symbol, Strike, Expiry_Date) %>%
  mutate(
    moneyness = Strike / SPX.dta%>%pull(SPX),
    TTM = as.numeric(Expiry_Date - as.Date("2026-02-15")) / 365
  ) %>%
  filter(TTM > 0) %>%
  filter(between(moneyness, 0.6, 1.3)) %>%
  filter(Expiry_Date=="2026-03-20")

opt_sparse <- opt %>%
  group_by(Expiry_Date) %>%
  arrange(moneyness, .by_group = TRUE) %>%
  group_modify(~ {
    n <- nrow(.x)
    idx <- round(seq(1, n, length.out = 9))
    .x[idx, ]
  }) %>%
  ungroup()

library(xtable)
opt_sparse %>%
  select(Symbol,Expiry_Date,Strike) %>%
  mutate(Expiry_Date=as.character(Expiry_Date)) %>%
  rename("Expiration Date"=Expiry_Date) %>%
  xtable(.,align="cccc") %>%
  print.xtable(.,file="Slides\\Project_assignment\\BonusExerciseData.tex",include.rownames = FALSE, floating=FALSE)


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
    startDate  = "2026-02-15",
    endDate    = "2026-02-15",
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

surface_dta %>%
  ggplot(aes(x=M,y=IV))+geom_line(stat="identity")

