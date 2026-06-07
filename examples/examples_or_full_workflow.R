source("R/load_sales_data.R")
source("R/validate_sales_ts.R")
source("R/clean_sales_ts.R")
source("R/compute_sales_metrics.R")
source("R/plot_sales_trends.R")
source("R/sales_ts_logic.R")
source("R/create_management_summary.R")
source("R/create_prognosis.R")
library(dplyr)

sales_data <- load_sales_data(
  "train.csv",
  "stores.csv",
  "holidays_events.csv"
)

validation_results <- validate_sales_ts(
  sales_data
)

print(validation_results)

clean_data <- clean_sales_ts(
  sales_data,
  aggregation = "weekly"
)

metrics <- compute_sales_metrics(
  clean_data
)

print(metrics)

plot_sales_trends(clean_data)

management_summary <- create_management_summary(
  clean_data
)

print(management_summary)

forecast_results <- create_prognosis(
  clean_data
)

print(forecast_results$arima_forecast)
