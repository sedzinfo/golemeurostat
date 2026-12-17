##########################################################################################
# BARPLOT TAB: UI
##########################################################################################
#' @title Build the Barplot tab
#' @description Builds an indicator, how many countries to show and a country to pick, and
#'   the countries ranked by the indicator, animated by year, with the picked country in red.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_bar_ui(id = "bar"))
mod_bar_ui <- function(id) {
  ns <- NS(id)
  result <- tagList(
    fluidRow(
      column(5, selectizeInput(ns("indicator"), label = "Indicator", choices = NULL, width = "100%", options = generate_indicator_options())),
      # as in golemworldbank: the largest countries only, which leaves the bars thick enough for their labels
      column(2, selectInput(ns("top_n"), label = "Countries", choices = c("Top 10" = 10, "Top 20" = 20, "Top 30" = 30, "All" = Inf), selected = 30, width = "100%")),
      column(3, selectizeInput(ns("country"), label = "Country in red", choices = generate_country_choices(), selected = "EL", width = "100%"))
    ),
    plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
  )
  return(result)
}
##########################################################################################
# BARPLOT TAB: SERVER
##########################################################################################
#' @title Run the Barplot tab
#' @description Downloads the picked indicator, or takes it from the disk cache, offers as
#'   the country in red only those that have values of it (see `offer_countries()`), and
#'   draws the race of the countries.
#' @param id module namespace id, the same as in [mod_bar_ui()]
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_bar_ui(id = "bar"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_bar_server(id = "bar")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_bar_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    # the unemployment rate of Eurostat's social scoreboard, with nearly every country from 2005
    # (une_rt_a, of "unemployment", has most only from 2009)
    fill_indicators(session = session, input_id = "indicator", selected = "tepsr_wc170_y15_74")
    data <- reactive({
      req(input$indicator)
      get_indicator(id = input$indicator)
    })
    country <- offer_countries(session = session, input_id = "country", geo = reactive(data()$geo), selected = "EL")
    output$plot <- plotly::renderPlotly({
      validate(need(data(), "Eurostat cannot be reached right now"))
      req(input$top_n)
      plot_bar(data = data(), indicator = input$indicator, country = country(), top_n = as.numeric(input$top_n))
    })
  })
  return(result)
}
