##########################################################################################
# APP FILES
##########################################################################################
#' @title Find a file of the app
#' @description Returns the path of a file or folder inside the installed package.
#' @details If you change the package name in DESCRIPTION, change it here too, and in the
#'   config file; `golem::set_golem_name()` does it safely.
#' @param ... character vectors, the subdirectory and the file within the package; none
#'   returns the root of the app
#' @return path, an empty string when it does not exist
#' @noRd
#' @examples
#' app_sys()
#' app_sys("extdata", "indicators.csv")
app_sys <- function(...) {
  result <- system.file(..., package = "golemeurostat")
  return(result)
}
##########################################################################################
# APP CONFIG
##########################################################################################
#' @title Read a value of the app config
#' @description Reads a value of the config file of the app, `inst/golem-config.yml` by
#'   default.
#' @param value value to retrieve from the config file
#' @param config `GOLEM_CONFIG_ACTIVE` value; if unset, `R_CONFIG_ACTIVE`; if unset,
#'   "default"
#' @param use_parent `TRUE` to scan the parent directory for the config file
#' @param file location of the config file
#' @return the value
#' @noRd
#' @examples
#' get_golem_config(value = "app_prod")
get_golem_config <- function(
  value,
  config = Sys.getenv("GOLEM_CONFIG_ACTIVE", Sys.getenv("R_CONFIG_ACTIVE", "default")),
  use_parent = TRUE,
  file = app_sys("golem-config.yml")
) {
  result <- config::get(value = value, config = config, file = file, use_parent = use_parent)
  return(result)
}
