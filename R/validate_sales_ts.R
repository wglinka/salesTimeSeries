#' Validate sales time series
#'
#' Function checks data quality.
#'
#' @param data Sales dataframe
#'
#' @return List with validation results
#' @export

validate_sales_ts <- function(data) {

  missing_sales <- sum(is.na(data$sales))

  duplicates <- sum(
    duplicated(
      data[, c("date", "store_nbr", "family")]
    )
  )

  negative_sales <- sum(data$sales < 0, na.rm = TRUE)

  invalid_dates <- sum(is.na(data$date))

  frequency_check <- diff(sort(unique(data$date)))

  inconsistent_frequency <- any(frequency_check > 1)

  validation_results <- list(
    missing_sales = missing_sales,
    duplicates = duplicates,
    negative_sales = negative_sales,
    invalid_dates = invalid_dates,
    inconsistent_frequency = inconsistent_frequency
  )

  return(validation_results)
}
