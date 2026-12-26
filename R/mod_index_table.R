##########################################################################################
# INDICATORS TAB: UI
##########################################################################################
#' @title Build the Indicators tab
#' @description Builds the table of the indicators of the app, with their definitions and
#'   links to their datasets at Eurostat.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_index_table_ui(id = "index_table"))
mod_index_table_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(DT::dataTableOutput(ns("table")))
  return(result)
}
##########################################################################################
# INDICATORS TAB: SERVER
##########################################################################################
#' @title Run the Indicators tab
#' @description Renders the table of the indicators.
#' @param id module namespace id, the same as in [mod_index_table_ui()]
#' @return none; called for its side effect of registering the module server
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(
#'   golemeurostat:::mod_index_table_ui(id = "index_table")
#' )
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_index_table_server(id = "index_table")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_index_table_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    output$table <- DT::renderDataTable(render_index_table())
  })
  return(result)
}
