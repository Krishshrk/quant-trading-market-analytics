# Quant Trading & Market Analytics: end-to-end pipeline
# Run from the project root:  Rscript main.R
source("R/data.R"); source("R/signals.R"); source("R/backtest.R"); source("R/risk.R")
suppressPackageStartupMessages(library(PerformanceAnalytics))

symbols <- c("RELIANCE.NS", "TCS.NS", "INFY.NS", "HDFCBANK.NS")
px   <- get_prices(symbols, from = "2018-01-01")
rets <- daily_returns(px)

dir.create("outputs", showWarnings = FALSE)

# --- Market analytics -------------------------------------------------------
png("outputs/correlation.png", width = 900, height = 900)
chart.Correlation(rets, histogram = TRUE)
dev.off()

roll_vol <- rollapply(rets, 60, sd, align = "right") * sqrt(252)
png("outputs/rolling_volatility.png", width = 1000, height = 500)
plot.zoo(roll_vol, main = "60-day rolling annualised volatility", xlab = "", ylab = "")
dev.off()

# --- Strategy backtests -----------------------------------------------------
strategies <- list(
  sma_crossover       = sma_crossover,
  rsi_mean_reversion  = rsi_mean_reversion,
  time_series_momentum = time_series_momentum
)

results <- list()
for (sym in symbols) {
  p <- px[, sym]
  results[[length(results) + 1]] <- performance_summary(daily_returns(p), paste(sym, "buy_hold", sep = "|"))
  for (nm in names(strategies)) {
    r <- run_backtest(p, strategies[[nm]](p))
    results[[length(results) + 1]] <- performance_summary(r, paste(sym, nm, sep = "|"))
    if (sym == symbols[1]) {
      png(sprintf("outputs/equity_%s.png", nm), width = 1000, height = 500)
      chart.CumReturns(merge(daily_returns(p), r), wealth.index = TRUE,
                       legend.loc = "topleft", main = paste(sym, nm, "vs buy & hold"))
      dev.off()
    }
  }
}

summary_tbl <- do.call(rbind, results)
write.csv(summary_tbl, "outputs/performance_summary.csv", row.names = FALSE)
print(summary_tbl, digits = 3)
