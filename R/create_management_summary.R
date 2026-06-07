#' Create management summary
#'
#' Generates business summary.
#'
#' @param data Sales dataframe
#'
#' @return Summary list
#' @export

create_management_summary <- function(data) {

  best_store <- data %>%
    group_by(store_nbr) %>%
    summarise(total_sales = sum(sales)) %>%
    slice_max(total_sales, n = 1)

  worst_store <- data %>%
    group_by(store_nbr) %>%
    summarise(total_sales = sum(sales)) %>%
    slice_min(total_sales, n = 1)

  fastest_growing_category <- data %>%
    group_by(family) %>%
    summarise(growth = last(sales) - first(sales)) %>%
    slice_max(growth, n = 1)

  biggest_drop <- data %>%
    group_by(family) %>%
    summarise(drop = min(sales) - max(sales)) %>%
    slice_min(drop, n = 1)

  recent_avg <- data %>%
    filter(date >= max(date) - 30) %>%
    summarise(avg_sales = mean(sales))

  summary <- list(
    best_store = best_store,
    worst_store = worst_store,
    fastest_growing_category = fastest_growing_category,
    biggest_drop = biggest_drop,
    recent_avg = recent_avg
  )

  return(summary)
}
