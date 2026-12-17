##########################################################################################
# CHANGE (%) TAB: UI
##########################################################################################
#' @title Build the Change (%) tab
#' @description Builds a country, the two years to compare and the two checkboxes of
#'   [compute_indicator_change()] (rates of change, changes of sign), a note that the comparison is
#'   automatic and needs interpretation, a one-line summary, and the indicators that
#'   increased and decreased in four tabs.
#' @param id module namespace id, a string
#' @return `tagList` of Shiny UI elements
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemeurostat:::mod_change_ui(id = "change"))
mod_change_ui <- function(id) {
  ns <- NS(id)
  years <- compute_change_years()
  built <- attr(get_all_values(), "built")
  result <- tagList(
    fluidRow(
      column(4, selectizeInput(ns("country"), label = "Country", choices = generate_country_choices(average = TRUE), selected = "EL", width = "100%")),
      column(2, selectInput(ns("year1"), label = "From", choices = years$years, selected = years$from, width = "100%")),
      column(2, selectInput(ns("year2"), label = "To", choices = years$years, selected = years$to, width = "100%")),
      column(
        4,
        checkboxInput(ns("rates"), "Include rates of change (% change, growth)", value = FALSE),
        checkboxInput(ns("sign"), "Include indicators that changed sign", value = FALSE)
      )
    ),
    # these tables are a mechanical comparison of two years, not an analysis
    tags$p(
      class = "text-muted small", style = "margin-bottom:6px;",
      tags$b("Note:"),
      "these tables are produced automatically by comparing the two selected years,",
      "and need interpretation. Change % is (To - From) / |From| x 100, the change",
      "relative to the starting value. The indicators that are already percentages",
      "(e.g. % of the population) are in the Percentages tabs, by their Change, the",
      "difference in percentage points, as a percent change of a percentage misleads",
      "(0.2% to 1% would be +400%). A change can come from a data revision, a missing or",
      "estimated value, a break in the series or a change of method rather than a real",
      "change, and a large percent change from a small starting value can matter little.",
      "Check the indicator's definition (Indicators tab) and its full time series",
      "(Country Comparison tab) before drawing conclusions.",
      if (!is.null(built)) paste0("The values are those of Eurostat on ", format(built, "%Y-%m-%d"), ", when the app was built; the other tabs download the latest.")
    ),
    textOutput(ns("summary")),
    tabsetPanel(
      tabPanel("Increased", DT::dataTableOutput(ns("increased"))),
      tabPanel("Decreased", DT::dataTableOutput(ns("decreased"))),
      tabPanel("Percentages increased", DT::dataTableOutput(ns("percentages_increased"))),
      tabPanel("Percentages decreased", DT::dataTableOutput(ns("percentages_decreased")))
    )
  )
  return(result)
}
##########################################################################################
# CHANGE (%) TAB: SERVER
##########################################################################################
#' @title Run the Change (%) tab
#' @description Runs [compute_indicator_change()] for the picked country, years and checkboxes, and
#'   shows how many indicators increased and decreased, how many of them percentages, and its
#'   four tables with [render_change_table()].
#' @param id module namespace id, the same as in [mod_change_ui()]
#' @return none; called for its side effect of registering the module server
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(golemeurostat:::mod_change_ui(id = "change"))
#' server <- function(input, output, session) {
#'   golemeurostat:::mod_change_server(id = "change")
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_change_server <- function(id) {
  result <- moduleServer(id, function(input, output, session) {
    res <- reactive({
      req(input$country, input$year1, input$year2)
      validate(need(input$year1 != input$year2, "Choose two different years."))
      tryCatch(
        compute_indicator_change(country = input$country, year1 = input$year1, year2 = input$year2, include_rates = isTRUE(input$rates), include_sign_change = isTRUE(input$sign)),
        error = function(e) validate(need(FALSE, conditionMessage(e)))
      )
    })
    output$summary <- renderText({
      r <- res()
      paste0(
        nrow(r$increased) + nrow(r$percentages_increased), " indicators increased and ",
        nrow(r$decreased) + nrow(r$percentages_decreased), " decreased from ", input$year1, " to ",
        input$year2, " (only indicators with a value in both years), ", nrow(r$percentages_increased),
        " and ", nrow(r$percentages_decreased), " of them percentages."
      )
    })
    output$increased <- DT::renderDataTable(render_change_table(tab = res()$increased))
    output$decreased <- DT::renderDataTable(render_change_table(tab = res()$decreased))
    output$percentages_increased <- DT::renderDataTable(render_change_table(tab = res()$percentages_increased))
    output$percentages_decreased <- DT::renderDataTable(render_change_table(tab = res()$percentages_decreased))
  })
  return(result)
}
