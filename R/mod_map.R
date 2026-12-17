##########################################################################################
# MAP TAB: UI
##########################################################################################
#' @title Build the Map tab
#' @description Builds an indicator to pick, across the page, and a map of the countries
#'   colored by it, animated by year.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_map_ui(id = "map"))
mod_map_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    selectizeInput(ns("indicator"), label = "Indicator", choices = NULL, width = "100%", options = generate_indicator_options()),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# MAP TAB: SERVER
##########################################################################################
#' @title Run the Map tab
#' @description Downloads the picked indicator, or takes it from the disk cache, and draws
#'   the map.
#' @param id module namespace id, the same as in [mod_map_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_map_ui(id = "map"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_map_server(id = "map")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_map_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    # the unemployment rate of Eurostat's social scoreboard, with nearly every country from 2005
    # (une_rt_a, of "unemployment", has most only from 2009)
    fill_indicators(session = session, input_id = "indicator", selected = "tepsr_wc170_y15_74")
    data <- reactive({
      req(input$indicator)
      get_indicator(id = input$indicator)
    })
    output$plot <- plotly::renderPlotly({
      validate(need(data(), "Eurostat cannot be reached right now"))
      plot_map(data = data(), indicator = input$indicator)
    })
  })
  return(result)
}
