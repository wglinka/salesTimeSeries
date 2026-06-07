#' Compute business metrics
#'
#' Calculates key business metrics.
#'
#' @param data Sales dataframe
#'
#' @return Dataframe with metrics
#' @export

compute_sales_metrics <- function(data) {

  data <- data %>%
    arrange(date)

  total_sales <- sum(data$sales, na.rm = TRUE)

  average_sales <- mean(data$sales, na.rm = TRUE)

  sales_sd <- sd(data$sales, na.rm = TRUE)

  promotion_share <- mean(data$onpromotion > 0,
                          na.rm = TRUE)

  rolling_avg <- zoo::rollmean(
    data$sales,
    k = 7,
    fill = NA
  )

  max_sales <- max(data$sales, na.rm = TRUE)

  min_sales <- min(data$sales, na.rm = TRUE)

  trend_model <- lm(sales ~ as.numeric(date),
                    data = data)

  trend_growth <- coef(trend_model)[2]

  metrics <- list(
    total_sales = total_sales,
    average_sales = average_sales,
    sales_sd = sales_sd,
    promotion_share = promotion_share,
    rolling_avg = rolling_avg,
    max_sales = max_sales,
    min_sales = min_sales,
    trend_growth = trend_growth
  )

  return(metrics)
}
