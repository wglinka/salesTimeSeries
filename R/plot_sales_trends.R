#' Plot sales trends
#'
#' Creates sales visualizations.
#'
#' @param data Sales dataframe
#'
#' @return ggplot charts
#' @export

plot_sales_trends <- function(data) {

  p1 <- ggplot2::ggplot(data,
                        aes(date, sales)) +
    ggplot2::geom_line(color = "steelblue") +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = "Sales trend",
      x = "Date",
      y = "Sales"
    )

  p2 <- ggplot2::ggplot(data,
                        aes(as.factor(onpromotion), sales)) +
    ggplot2::geom_boxplot(fill = "orange") +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = "Promotion impact",
      x = "Promotion",
      y = "Sales"
    )

  print(p1)
  print(p2)
}
