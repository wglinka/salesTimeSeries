#' Higher-order logic function
#'
#' Applies analysis functions on filtered data.
#'
#' @param data Sales dataframe
#' @param city City filter
#' @param type Store type filter
#' @param FUN Function to apply
#'
#' @return Function output
#' @export

sales_ts_logic <- function(data,
                           city = NULL,
                           type = NULL,
                           FUN) {

  filtered <- data

  if (!is.null(city)) {
    filtered <- filtered %>%
      filter(city == !!city)
  }

  if (!is.null(type)) {
    filtered <- filtered %>%
      filter(type == !!type)
  }

  result <- FUN(filtered)

  return(result)
}
