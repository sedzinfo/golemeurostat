##########################################################################################
# SERVER
##########################################################################################
#' @title Run the server of the app
#' @description Wires up the module of each tab, which downloads the indicators it shows when
#'   they are first picked, or takes them from the disk cache.
#' @param input,output,session internal parameters for `{shiny}`; do not remove
#' @return none; called for its side effect of registering the modules
#' @import shiny
#' @noRd
#' @examples
#' shiny::testServer(app = app_server, expr = {
#'   # the modules register without error
#'   session$flushReact()
#' })
app_server <- function(input, output, session) {
  mod_country_comp_server(id = "country_comp")
  mod_indicator_comp_server(id = "indicator_comp")
  mod_pyramid_server(id = "pyramid")
  mod_bar_server(id = "bar")
  mod_scatter_server(id = "scatter")
  mod_map_server(id = "map")
  mod_regions_server(id = "regions")
  mod_change_server(id = "change")
  result <- mod_index_table_server(id = "index_table")
  return(result)
}
