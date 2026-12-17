##########################################################################################
# SCATTERPLOT TAB: UI
##########################################################################################
#' @title Build the Scatterplot tab
#' @description Builds two indicators to pick, side by side, and the countries plotted by the
#'   two as bubbles as large as their population, animated by year.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_scatter_ui(id = "scatter"))
mod_scatter_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    fluidRow(
      column(5, selectizeInput(ns("x"), label = "Horizontal axis", choices = NULL, width = "100%", options = generate_indicator_options())),
      column(5, selectizeInput(ns("y"), label = "Vertical axis", choices = NULL, width = "100%", options = generate_indicator_options()))
    ),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# SCATTERPLOT TAB: SERVER
##########################################################################################
#' @title Run the Scatterplot tab
#' @description Downloads the two picked indicators and the population, or takes them from
#'   the disk cache, and draws the countries by the two, as bubbles as large as their
#'   population; all of one size when the population cannot be downloaded.
#' @param id module namespace id, the same as in [mod_scatter_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_scatter_ui(id = "scatter"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_scatter_server(id = "scatter")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_scatter_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    fill_indicators(session = session, input_id = "x", selected = "gdp_pps")
    fill_indicators(session = session, input_id = "y", selected = "life_expectancy")
    x_data <- reactive({
      req(input$x)
      get_indicator(id = input$x)
    })
    # the size of the bubbles, as in golemworldbank
    population <- reactive(get_indicator(id = "population"))
    y_data <- reactive({
      req(input$y)
      get_indicator(id = input$y)
    })
    output$plot <- plotly::renderPlotly({
      validate(need(x_data(), "Eurostat cannot be reached right now"), need(y_data(), "Eurostat cannot be reached right now"))
      p <- plot_scatter(x_data = x_data(), y_data = y_data(), x_indicator = input$x, y_indicator = input$y, population = population())
      validate(need(p, "The two indicators have no year in common"))
      p
    })
  })
  return(result)
}
