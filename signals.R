# Signal layer: each function takes a single price series (xts) and returns
# a target position series (1 = long, 0 = flat). No lagging here; the
# backtester shifts positions by one bar to avoid look-ahead bias.
suppressPackageStartupMessages({ library(TTR); library(xts); library(zoo) })

sma_crossover <- function(px, fast = 20, slow = 50) {
  sig <- (SMA(px, fast) > SMA(px, slow)) * 1
  sig[is.na(sig)] <- 0
  sig
}

rsi_mean_reversion <- function(px, n = 14, entry = 30, exit = 55) {
  r <- RSI(px, n)
  sig <- r
  sig[] <- NA_real_
  sig[r < entry] <- 1
  sig[r > exit]  <- 0
  sig <- zoo::na.locf(sig, na.rm = FALSE)   # hold position between triggers
  sig[is.na(sig)] <- 0
  sig
}

time_series_momentum <- function(px, lookback = 126) {
  sig <- (ROC(px, lookback, type = "discrete") > 0) * 1
  sig[is.na(sig)] <- 0
  sig
}
