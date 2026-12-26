##########################################################################################
# COUNTRY COMPARISON TAB: UI
##########################################################################################
#' @title Build the Country Comparison tab
#' @description Builds countries and an indicator to pick, one under the other across the
#'   page, and a line per country over the years, with the EU-27 average.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_country_comp_ui(id = "country_comp"))
mod_country_comp_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    selectizeInput(ns("countries"), label = "Countries", choices = generate_country_choices(), selected = c("EL", "BG"), multiple = TRUE, width = "100%"),
    selectizeInput(ns("indicator"), label = "Indicator", choices = NULL, width = "100%", options = generate_indicator_options()),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# COUNTRY COMPARISON TAB: SERVER
##########################################################################################
#' @title Run the Country Comparison tab
#' @description Downloads the picked indicator, or takes it from the disk cache, offers only
#'   the countries that have values of it (see `offer_countries()`), and draws those picked.
#' @param id module namespace id, the same as in [mod_country_comp_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(
#'   golemeurostat:::mod_country_comp_ui(id = "country_comp")
#' )
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_country_comp_server(id = "country_comp")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_country_comp_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    # the unemployment rate of Eurostat's social scoreboard, with nearly every country from 2005
    # (une_rt_a, of "unemployment", has most only from 2009)
    fill_indicators(session = session, input_id = "indicator", selected = "tepsr_wc170_y15_74")
    data <- reactive({
      req(input$indicator)
      get_indicator(id = input$indicator)
    })
    countries <- offer_countries(session = session, input_id = "countries", geo = reactive(data()$geo), selected = c("EL", "BG"), multiple = TRUE)
    output$plot <- plotly::renderPlotly({
      validate(need(data(), "Eurostat cannot be reached right now"))
      validate(need(countries(), "Pick one or more countries"))
      plot_country_comp(data = data(), countries = countries(), indicator = input$indicator)
    })
  })
  return(result)
}
