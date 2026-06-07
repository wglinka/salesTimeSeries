#' Clean sales time series
#'
#' Cleans and prepares sales data.
#'
#' @param data Sales dataframe
#' @param aggregation Aggregation level
#'
#' @return Clean dataframe
#' @export

clean_sales_ts <- function(data,
                           aggregation = c("daily",
                                           "weekly",
                                           "monthly")) {

  aggregation <- match.arg(aggregation)

  data <- data %>%
    distinct() %>%
    tidyr::replace_na(list(sales = 0,
                           onpromotion = 0)) %>%
    arrange(date)

  if (aggregation == "weekly") {

    data <- data %>%
      mutate(date = lubridate::floor_date(date, "week")) %>%
      group_by(date, store_nbr, family) %>%
      summarise(
        sales = sum(sales),
        onpromotion = sum(onpromotion),
        .groups = "drop"
      )
  }

  if (aggregation == "monthly") {

    data <- data %>%
      mutate(date = lubridate::floor_date(date, "month")) %>%
      group_by(date, store_nbr, family) %>%
      summarise(
        sales = sum(sales),
        onpromotion = sum(onpromotion),
        .groups = "drop"
      )
  }

  return(data)
}
