

# Volatility smile

library(tidyverse)
library(timeDate)
library(DatastreamDSWS2R)
library(readxl)

##########
## Data ##
##########

# Datastream
mydsws <- dsws$new()

put.meta.dta <- read_excel("Slides//Binomial_Tree_and_Black_Scholes_Model - Exercises//put_options_data_Dec26.xlsx") %>%
  # Calculate strike price
  mutate(Strike=as.numeric(gsub("^.* ([0-9]+) [A-Za-z]+$", "\\1",Name)))

# S&P 500 Index data
SPX.dta <- mydsws$timeSeriesListRequest(instrument = c("S&PCOMP"),
                                         datatype = c("PI"),
                                         startDate="1970-01-31",
                                         endDate="-0D",
                                         frequency="D") %>%
  as_tibble(.,rownames="Date") %>% mutate(Date=as.Date(Date)) %>% rename(SPX="S.PCOMP")


chunk_vector <- function(x, n = 20) {
  split(x, ceiling(seq_along(x) / n))
}

# Split symbols into chunks of 20
symbol_chunks <- chunk_vector(put.meta.dta$Symbol, n = 20)

# Loop over chunks, request data, combine results
SPX.put.dta <- map_df(symbol_chunks, function(sym_block) {
  
  message("Downloading block: ", paste(sym_block, collapse = ", "))
  
  out <- mydsws$timeSeriesListRequest(
    instrument = sym_block,
    datatype   = c("VL"),
    startDate  = "2025-01-31",
    endDate    = "2025-01-31",
    frequency  = "D"
  )
  
  # Convert to tibble
  as_tibble(out, rownames = "Date") %>%
    mutate(Date = as.Date(Date))
})

SPX.put.dta %>%
  pivot_longer(-Date,names_to="Symbol") %>%
  left_join(put.meta.dta%>%select(Symbol,Strike)) %>%
  left_join(SPX.dta) %>%
  mutate(M=Strike/SPX) %>%
  filter(!is.na(value)) %>%
  filter(Date==as.Date("2025-01-31")) %>%
  ggplot(aes(x=M,y=value))+geom_line(stat="identity")
