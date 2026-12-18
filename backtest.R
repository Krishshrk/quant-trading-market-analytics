# Vectorised backtester with one-bar execution lag and transaction costs
suppressPackageStartupMessages({ library(xts); library(quantmod) })

run_backtest <- function(px, signal, cost_bps = 5) {
  ret      <- ROC(px, type = "discrete")
  pos      <- xts::lag.xts(signal, 1)               # trade on next bar
  turnover <- abs(diff(pos))
  strat    <- pos * ret - turnover * cost_bps / 1e4
  strat    <- na.omit(strat)
  colnames(strat) <- "strategy"
  strat
}

equity_curve <- function(rets) cumprod(1 + rets)
