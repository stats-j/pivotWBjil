#' make_long function
#'
#' data obtained from world bank
#' @description
#' a function that converts the data set into along format
#'
#' @param data A data frame that includes an `iso` column and year columns named
#'   like `X2000`, `X2001`, … (i.e., `X` + four digits).
#' @param col_name A single string giving the name to use for the values column in the result (e.g., `"maternal_mortality"`).
#' @returns A tibble with columns: `iso`, `year` (numeric)
#' @author Jil Soni
#' @source "maternal_mortality" datset
#' @examples
#' # Using the included example data:
#' library(dplyr)
#' library(tidyr)
#'
#'matmor<- make_long(data=maternal_mortality, col_name="maternal_mortality")
#'matmor
#' @export
make_long <- function(data = NULL, col_name = NULL) {
  out <- tidyr::pivot_longer(
    data = data,
    cols = X2000:X2019,
    names_to = "year",
    names_prefix = "X",
    names_transform = list(year = as.numeric),
    values_to = col_name
  )
  out[, c("iso", "year", col_name)]
}

