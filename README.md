# salesTimeSeries

Package for sales time series analysis and forecasting.

## Features

- Load sales data
- Validate data quality
- Clean and aggregate time series
- Compute business metrics
- Create visualizations
- Generate management summaries
- Forecast sales using ARIMA and Prophet

## Installation

```r
install.packages("devtools")
devtools::install_local("salesTimeSeries")
```

## Example workflow

```r
library(salesTimeSeries)

sales_data <- load_sales_data(
  "train.csv",
  "stores.csv",
  "holidays_events.csv"
)

validation_results <- validate_sales_ts(sales_data)

clean_data <- clean_sales_ts(sales_data)

metrics <- compute_sales_metrics(clean_data)

plot_sales_trends(clean_data)

summary <- create_management_summary(clean_data)

forecast_results <- create_prognosis(clean_data)
```
