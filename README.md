# Quant Trading & Market Analytics (R)

End-to-end R pipeline for market data analysis and systematic strategy research on NSE equities.

## What it does
- Pulls adjusted close prices from Yahoo Finance (`quantmod`)
- Market analytics: return correlations, 60-day rolling volatility
- Signals: SMA crossover, RSI mean reversion, time-series momentum (`TTR`)
- Vectorised backtester with one-bar execution lag (no look-ahead) and transaction costs
- Risk and performance: annualised return/volatility, Sharpe, max drawdown, historical VaR and Expected Shortfall (`PerformanceAnalytics`)

## Structure
```
R/data.R       data download and returns
R/signals.R    trading signals
R/backtest.R   backtester and equity curves
R/risk.R       performance and risk metrics
main.R         runs everything, writes outputs/
```

## Run
```bash
Rscript install_packages.R
Rscript main.R
```
Outputs (charts and `performance_summary.csv`) are written to `outputs/`.

## Notes
Research code for educational use, not investment advice. Past performance does not predict future results.
