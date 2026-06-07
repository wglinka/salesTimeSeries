# salesTimeSeries

R package for sales time series analysis, business reporting and forecasting based on retail sales data.

Developed as a university project for automated sales analytics and decision support.

## Features

- Load sales data
- Validate data quality
- Clean and aggregate time series
- Compute business metrics
- Create visualizations
- Generate management summaries
- Compare stores and product categories
- Forecast sales using ARIMA and Prophet

## Dataset

The package was developed using the Kaggle Store Sales Forecasting dataset:

https://www.kaggle.com/competitions/store-sales-time-series-forecasting

Required files:

- train.csv
- stores.csv
- holidays_events.csv

## Installation

```r
install.packages("devtools")

devtools::install_github("wglinka/salesTimeSeries")
```

## Main Functions

| Function | Description |
|-----------|------------|
| load_sales_data() | Load and merge sales datasets |
| validate_sales_ts() | Validate data quality and detect missing values, duplicates and inconsistencies |
| clean_sales_ts() | Clean and prepare sales time series data |
| compute_sales_metrics() | Calculate key business metrics and KPIs |
| plot_sales_trends() | Visualize sales trends over time |
| sales_ts_logic() | Apply analysis functions to selected stores, categories and time periods |
| create_management_summary() | Generate management insights and summaries |
| create_prognosis() | Forecast future sales using ARIMA and Prophet models |

## Example Workflow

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

management_summary <- create_management_summary(clean_data)

forecast_results <- create_prognosis(clean_data)
```

## Report

The repository includes:

- sales_report.Rmd
- sales_report.html

The report presents:

- Sales trends analysis
- Business metrics and KPIs
- Promotion effectiveness analysis
- Store comparison
- Product category comparison
- Sales forecasting
- Management summary and business insights
