# Performance and risk analytics
suppressPackageStartupMessages(library(PerformanceAnalytics))

performance_summary <- function(rets, name = "series") {
  data.frame(
    name       = name,
    ann_return = as.numeric(Return.annualized(rets)),
    ann_vol    = as.numeric(StdDev.annualized(rets)),
    sharpe     = as.numeric(SharpeRatio.annualized(rets, Rf = 0)),
    max_dd     = as.numeric(maxDrawdown(rets)),
    var_95     = as.numeric(VaR(rets, p = 0.95, method = "historical")),
    es_95      = as.numeric(ES(rets, p = 0.95, method = "historical")),
    stringsAsFactors = FALSE
  )
}
