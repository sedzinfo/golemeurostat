##########################################################################################
# FONT STYLE
##########################################################################################
#' @title Font of the charts
#' @description Large and bold, as in golemworldbank.
#' @noRd
#' @examples
#' font_style$size
font_style <- list(size = 20, color = "gray25", weight = "bold")
##########################################################################################
# FORMAT VALUE
##########################################################################################
#' @title Format numbers as short labels
#' @description Formats numbers with three significant digits, and k, M, B or T for
#'   thousands, millions, billions and trillions.
#' @param n numbers
#' @return text, such as "10.4M" for 10,366,586
#' @noRd
#' @examples
#' format_value(n = c(10366586, 1234, 0.0752, 4.2e9))
format_value <- function(n) {
  a <- abs(n)
  div <- ifelse(a >= 1e12, 1e12, ifelse(a >= 1e9, 1e9, ifelse(a >= 1e6, 1e6, ifelse(a >= 1e3, 1e3, 1))))
  suf <- ifelse(a >= 1e12, "T", ifelse(a >= 1e9, "B", ifelse(a >= 1e6, "M", ifelse(a >= 1e3, "k", ""))))
  result <- paste0(trimws(formatC(signif(n / div, 3), format = "fg", digits = 3)), suf)
  return(result)
}
##########################################################################################
# ANIMATION BUTTONS
##########################################################################################
#' @title Generate the Pause and Stop buttons of the animated charts
#' @description Generates the buttons that stop an animation at the year shown or take it back
#'   to the first.
#' @details Plotly adds the Play button and the slider of the years itself.
#' @param first_frame name of the first frame, the first year
#' @return list for `updatemenus` of a plotly layout
#' @noRd
#' @examples
#' generate_animation_buttons(first_frame = "2000")
generate_animation_buttons <- function(first_frame) {
  # duration 0 makes plotly drop the queued frames instead of finishing them
  halt <- list(mode = "immediate", frame = list(duration = 0, redraw = TRUE), transition = list(duration = 0))
  result <- list(
    list(
      type = "buttons",
      direction = "right",
      x = 0,
      y = 0,
      showactive = FALSE,
      buttons = list(
        list(label = "Pause", method = "animate", args = list(list(NULL), halt)),
        list(label = "Stop", method = "animate", args = list(list(first_frame), halt))
      )
    )
  )
  return(result)
}
##########################################################################################
# INDICATOR CHOICES
##########################################################################################
#' @title Generate the indicators to choose from
#' @description Generates the indicators of a level grouped by topic, in the order of the
#'   catalog: the topics of the hand-written indicators first, then those of Eurostat's main
#'   tables.
#' @param level "country" or "region"
#' @return data frame with `label`, `value` (the id), `optgroup` (the topic) and `dataset`,
#'   as a select box filled by the server takes it
#' @noRd
#' @examples
#' head(generate_indicator_choices(level = "country"))
#' head(generate_indicator_choices(level = "region"))
generate_indicator_choices <- function(level = "country") {
  table <- get_indicator_catalog()
  table <- table[table$level == level, ]
  # selectize shows the groups in the order of their first option
  table <- table[order(match(table$topic, unique(table$topic))), ]
  result <- data.frame(label = table$name, value = table$id, optgroup = table$topic, dataset = table$dataset)
  return(result)
}
##########################################################################################
# INDICATOR OPTIONS
##########################################################################################
#' @title Generate the options of a select box of indicators
#' @description Generates the options that search the names and the dataset codes, such as
#'   "une_rt_a", and show every indicator when nothing is typed.
#' @return list of options for `shiny::selectizeInput()`
#' @noRd
#' @examples
#' generate_indicator_options()
generate_indicator_options <- function() {
  result <- list(searchField = c("label", "dataset"), maxOptions = nrow(get_indicator_catalog()), placeholder = "Type to search")
  return(result)
}
##########################################################################################
# FILL INDICATORS
##########################################################################################
#' @title Fill a select box of indicators
#' @description Sends the browser the indicators that match what is typed, rather than the
#'   page carrying every one of them in each select box.
#' @param session session of the module
#' @param input_id id of the select box in the module, such as "indicator"
#' @param selected id of the indicator picked at first
#' @param level "country" or "region"
#' @return none; called for its side effect of updating the select box
#' @noRd
#' @examples
#' ui <- shiny::fluidPage(shiny::selectizeInput(inputId = "indicator", label = "Indicator", choices = NULL))
#' server <- function(input, output, session) {
#'   fill_indicators(session = session, input_id = "indicator", selected = "unemployment")
#' }
#' if (interactive()) {
#'   shiny::shinyApp(ui = ui, server = server)
#' }
fill_indicators <- function(session, input_id, selected, level = "country") {
  result <- updateSelectizeInput(session = session, inputId = input_id, choices = generate_indicator_choices(level = level), selected = selected, server = TRUE)
  return(result)
}
##########################################################################################
# COUNTRY CHOICES
##########################################################################################
#' @title Generate the countries to choose from
#' @description Generates the countries in alphabetical order, and the EU-27 first when `average`
#'   is `TRUE`.
#' @param average `TRUE` to offer the EU-27 too, for the tabs of one country
#' @return named vector of Eurostat codes
#' @importFrom stats setNames
#' @noRd
#' @examples
#' head(generate_country_choices())
#' head(generate_country_choices(average = TRUE), n = 3)
generate_country_choices <- function(average = FALSE) {
  known <- get_countries()
  known <- known[known$group != "EU-27", ]
  known <- known[order(known$name), ]
  choices <- stats::setNames(known$code, known$name)
  result <- if (average) c(`EU-27` = eu_average, choices) else choices
  return(result)
}
##########################################################################################
# OFFER COUNTRIES
##########################################################################################
#' @title Offer only the countries that have values
#' @description Fills a select box of countries with those that have values of the indicator
#'   of its tab, or of one of its indicators, so that it is not cluttered with countries that
#'   give an empty chart.
#' @details As golemworldbank offers only the indicators that have values for the countries
#'   picked, most indicators have no values for Ukraine, Georgia, Moldova or Liechtenstein. A
#'   country picked that has no values is set aside, not forgotten, and is picked again with
#'   the next indicator that has values for it; meanwhile, a select box of one country shows
#'   `selected`, or, without values for it either, the first country with values. The select
#'   box follows the downloads of the tab, which wait, as its chart does, until the tab is
#'   shown, so that a tab nobody opens downloads nothing.
#' @param session session of the module
#' @param input_id id of the select box, such as "countries"
#' @param geo reactive of the Eurostat codes that have values, such as `data()$geo`; `NULL`
#'   when Eurostat cannot be reached, which leaves the select box as it is
#' @param selected countries the select box opens with, as in its UI
#' @param multiple `TRUE` if the select box takes several countries
#' @param average `TRUE` if it offers the EU-27 too, as `generate_country_choices()`
#' @param output_id id of the chart of the tab
#' @return reactive of the countries to draw: those picked that have values
#' @noRd
#' @examples
#' ui <- shiny::fluidPage(
#'   shiny::selectizeInput(inputId = "countries", label = "Countries", choices = NULL, multiple = TRUE)
#' )
#' server <- function(input, output, session) {
#'   # the countries that have values: here made up
#'   shown <- offer_countries(
#'     session = session,
#'     input_id = "countries",
#'     geo = shiny::reactive(c("EL", "BG", "FR")),
#'     selected = c("EL", "BG"),
#'     multiple = TRUE
#'   )
#' }
#' if (interactive()) {
#'   shiny::shinyApp(ui = ui, server = server)
#' }
offer_countries <- function(session, input_id, geo, selected, multiple = FALSE, average = FALSE, output_id = "plot") {
  input <- session$input
  choices <- generate_country_choices(average = average)
  hidden <- paste0("output_", session$ns(output_id), "_hidden")
  # the countries picked, those set aside too, and those in the select box
  wanted <- selected
  offered <- choices
  shown <- reactiveVal(selected)
  # a pick first, then the select box that follows from it, then the chart, which draws once
  observeEvent(input[[input_id]],
    {
      value <- as.character(input[[input_id]])
      # the select box showing what it was sent
      if (setequal(value, shown())) {
        return()
      }
      wanted <<- if (multiple) {
        kept <- wanted[wanted %in% value | !wanted %in% offered]
        c(kept, setdiff(value, kept))
      } else {
        value
      }
      shown(value)
    },
    ignoreNULL = FALSE,
    ignoreInit = TRUE,
    priority = 2
  )
  observe(
    {
      req(!isTRUE(session$clientData[[hidden]]))
      # an error here would end the session
      have <- tryCatch(geo(), error = function(e) NULL)
      have <- choices[choices %in% have]
      req(length(have) > 0)
      show <- if (multiple) {
        wanted[wanted %in% have]
      } else if (isTRUE(wanted %in% have)) {
        wanted
      } else if (selected %in% have) {
        selected
      } else {
        unname(have[1])
      }
      changed <- !setequal(show, isolate(shown()))
      if (changed || !identical(have, offered)) {
        updateSelectizeInput(session, input_id, choices = have, selected = show)
      }
      offered <<- have
      if (changed) shown(show)
    },
    priority = 1
  )
  return(shown)
}
##########################################################################################
# KEEP LEGEND CLICKS
##########################################################################################
#' @title Keep the legend clicks of an animated chart
#' @description Removes `visible` from the frames of a plotly chart, so that a trace hidden
#'   with a click on the legend stays hidden while the animation plays.
#' @details As in golemworldbank: plotly writes `visible` into every trace of every frame, so
#'   a hidden trace comes back on the next frame. plotly also hides a trace, with `visible =
#'   FALSE`, in a frame where it has no data, as a copy of its previous frame; that copy is
#'   emptied instead, so nothing is drawn there.
#' @param p plotly object with frames
#' @return plotly object, built
#' @importFrom plotly plotly_build
#' @noRd
#' @examples
#' p <- plotly::plot_ly(
#'   data = data.frame(x = 1:2, y = 1:2, year = c(2023, 2024)),
#'   x = ~x, y = ~y, frame = ~year, type = "scatter", mode = "markers"
#' )
#' keep_legend_clicks(p = p)
keep_legend_clicks <- function(p) {
  p <- plotly::plotly_build(p)
  without_visible <- function(trace) {
    if (isFALSE(trace$visible)) trace$x <- trace$y <- rep(NA, length(trace$x))
    trace$visible <- NULL
    trace
  }
  p$x$data <- lapply(p$x$data, without_visible)
  for (k in seq_along(p$x$frames)) {
    p$x$frames[[k]]$data <- lapply(p$x$frames[[k]]$data, without_visible)
  }
  return(p)
}
