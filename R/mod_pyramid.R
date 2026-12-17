##########################################################################################
# PYRAMID TAB: UI
##########################################################################################
#' @title Build the Pyramid tab
#' @description Builds a country to pick, across the page, and its population pyramid,
#'   animated by year.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_pyramid_ui(id = "pyramid"))
mod_pyramid_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    selectizeInput(ns("country"), label = "Country", choices = generate_country_choices(average = TRUE), selected = "EL", width = "100%"),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# PYRAMID TAB: SERVER
##########################################################################################
#' @title Run the Pyramid tab
#' @description Downloads the population of the picked country by age group and sex, or takes
#'   it from the disk cache, and draws its pyramid.
#' @param id module namespace id, the same as in [mod_pyramid_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_pyramid_ui(id = "pyramid"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_pyramid_server(id = "pyramid")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_pyramid_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    data <- reactive({
      req(input$country)
      get_pyramid(country = input$country)
    })
    output$plot <- plotly::renderPlotly({
      validate(need(data(), "Eurostat cannot be reached right now"))
      validate(need(nrow(data()) > 0, "Eurostat has no population by age group for this country"))
      plot_pyramid(data = data(), country = input$country)
    })
  })
  return(result)
}
