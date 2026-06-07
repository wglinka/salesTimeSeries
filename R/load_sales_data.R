#' Load sales data
#'
#' Function loads and merges sales datasets.
#'
#' @param train_path Path to train.csv
#' @param stores_path Path to stores.csv
#' @param holidays_path Path to holidays_events.csv
#'
#' @return Joined dataframe
#' @export

load_sales_data <- function(train_path,
                            stores_path,
                            holidays_path = NULL) {

  train <- readr::read_csv(train_path)
  stores <- readr::read_csv(stores_path)

  train$date <- as.Date(train$date)

  data <- train %>%
    dplyr::left_join(stores, by = "store_nbr")

  if (!is.null(holidays_path)) {

    holidays <- readr::read_csv(holidays_path)
    holidays$date <- as.Date(holidays$date)

    data <- data %>%
      dplyr::left_join(holidays, by = "date")
  }

  return(data)
}
