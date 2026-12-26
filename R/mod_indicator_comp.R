##########################################################################################
# INDICATOR COMPARISON TAB: UI
##########################################################################################
#' @title Build the Indicator Comparison tab
#' @description Builds indicators and a country to pick, one under the other across the page,
#'   and a line per indicator over the years.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(
#'   golemeurostat:::mod_indicator_comp_ui(id = "indicator_comp")
#' )
mod_indicator_comp_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    selectizeInput(ns("indicators"), label = "Indicators", choices = NULL, multiple = TRUE, width = "100%", options = generate_indicator_options()),
    selectizeInput(ns("country"), label = "Country", choices = generate_country_choices(average = TRUE), selected = "EL", width = "100%"),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# INDICATOR COMPARISON TAB: SERVER
##########################################################################################
#' @title Run the Indicator Comparison tab
#' @description Downloads the picked indicators, or takes them from the disk cache, offers
#'   only the countries that have values of at least one of them (see `offer_countries()`),
#'   and draws them for the picked country.
#' @param id module namespace id, the same as in [mod_indicator_comp_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @importFrom stats setNames
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(
#'   golemeurostat:::mod_indicator_comp_ui(id = "indicator_comp")
#' )
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_indicator_comp_server(id = "indicator_comp")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_indicator_comp_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    # the unemployment and youth unemployment rates of Eurostat's social scoreboard, from 2005
    # (une_rt_a, of "unemployment" and "youth_unemployment", has most countries only from 2009)
    fill_indicators(session = session, input_id = "indicators", selected = c("tepsr_wc170_y15_74", "tepsr_wc170_y15_24"))
    data <- reactive({
      req(input$indicators)
      stats::setNames(lapply(input$indicators, function(id) get_indicator(id = id)), input$indicators)
    })
    geo <- reactive({
      if (!any(vapply(data(), is.null, TRUE))) unlist(lapply(data(), `[[`, "geo"))
    })
    country <- offer_countries(session = session, input_id = "country", geo = geo, selected = "EL", average = TRUE)
    output$plot <- plotly::renderPlotly({
      req(country())
      validate(need(!any(vapply(data(), is.null, TRUE)), "Eurostat cannot be reached right now"))
      p <- plot_indicator_comp(data = data(), country = country(), indicators = input$indicators)
      validate(need(p, "No values of these indicators for this country"))
      p
    })
  })
  return(result)
}
