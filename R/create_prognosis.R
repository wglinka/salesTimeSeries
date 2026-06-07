#' Create sales prognosis
#'
#' Generates forecasts using ARIMA and Prophet.
#'
#' @param data Sales dataframe
#'
#' @return Forecast models
#' @export

create_prognosis <- function(data) {

  daily_sales <- data %>%
    group_by(date) %>%
    summarise(sales = sum(sales),
              .groups = "drop")

  ts_data <- ts(daily_sales$sales,
                frequency = 7)

  arima_model <- forecast::auto.arima(ts_data)

  arima_forecast <- forecast::forecast(
    arima_model,
    h = 30
  )

  prophet_df <- data.frame(
    ds = daily_sales$date,
    y = daily_sales$sales
  )

  prophet_model <- prophet::prophet(prophet_df)

  future <- prophet::make_future_dataframe(
    prophet_model,
    periods = 30
  )

  prophet_forecast <- predict(
    prophet_model,
    future
  )

  return(list(
    arima_model = arima_model,
    arima_forecast = arima_forecast,
    prophet_forecast = prophet_forecast
  ))
}
