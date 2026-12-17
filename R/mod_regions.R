##########################################################################################
# REGIONS TAB: UI
##########################################################################################
#' @title Build the Regions tab
#' @description Builds a regional indicator to pick, across the page, and a map of the
#'   regions of Europe colored by it, animated by year, as the map of the countries.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_regions_ui(id = "regions"))
mod_regions_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    selectizeInput(ns("indicator"), label = "Indicator", choices = NULL, width = "100%", options = generate_indicator_options()),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# REGIONS TAB: SERVER
##########################################################################################
#' @title Run the Regions tab
#' @description Downloads the picked regional indicator, or takes it from the disk cache, and
#'   draws the map.
#' @param id module namespace id, the same as in [mod_regions_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_regions_ui(id = "regions"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_regions_server(id = "regions")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_regions_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    fill_indicators(session = session, input_id = "indicator", selected = "r_unemployment", level = "region")
    data <- reactive({
      req(input$indicator)
      get_regional(id = input$indicator)
    })
    output$plot <- plotly::renderPlotly({
      validate(need(data(), "Eurostat or the outlines of the regions cannot be reached right now"))
      plot_regions(data = data(), indicator = input$indicator)
    })
  })
  return(result)
}
