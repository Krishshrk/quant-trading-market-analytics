# Data layer: download adjusted close prices from Yahoo Finance
suppressPackageStartupMessages({ library(quantmod); library(xts) })

get_prices <- function(symbols, from = "2018-01-01", to = Sys.Date()) {
  series <- lapply(symbols, function(s) {
    Ad(getSymbols(s, src = "yahoo", from = from, to = to, auto.assign = FALSE))
  })
  px <- do.call(merge, series)
  colnames(px) <- symbols
  na.omit(px)
}

daily_returns <- function(px) na.omit(ROC(px, type = "discrete"))
