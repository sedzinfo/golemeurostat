##########################################################################################
# RUN THE APP
##########################################################################################
#' @title Run the Eurostat Indicators Explorer
#' @description Starts the app, with the tabs of golemworldbank: country and indicator
#'   comparisons, a population pyramid, a bar chart race, a scatter plot, maps of the
#'   countries and of the regions, the change of the indicators between two years, the list
#'   of the indicators and an About page.
#' @details Each indicator is downloaded from Eurostat when a tab first needs it, and kept on
#'   disk for a day (see [get_indicator()]), so the first look at an indicator takes a second
#'   or two.
#' @param analytics `TRUE` to add Google Analytics, through the cookie banner shared with the
#'   sites of sedzinfo.github.io, which loads it only after the visitor accepts; meant for
#'   the public deployment (see `app.R`), off by default, so that running the app yourself
#'   sends nothing
#' @param onStart,options,enableBookmarking,uiPattern passed to [shiny::shinyApp()]
#' @param ... options of the app, see [golem::get_golem_options()]
#' @return [shiny::shinyApp()] object, which opens the app when printed
#' @import shiny
#' @importFrom golem with_golem_options
#' @export
#' @examples
#' if (interactive()) {
#'   run_app(analytics = FALSE)
#' }
run_app <- function(analytics = FALSE, onStart = NULL, options = list(), enableBookmarking = NULL, uiPattern = "/", ...) {
  result <- golem::with_golem_options(
    app = shinyApp(
      # shiny calls the ui function with the request only, so analytics is passed in here
      ui = function(request) app_ui(request = request, analytics = analytics),
      server = app_server,
      onStart = function() {
        # small values in full rather than as 1e-05, for this app run only
        old <- base::options(scipen = 999)
        onStop(function() base::options(old))
        if (!is.null(onStart)) onStart()
      },
      options = options,
      enableBookmarking = enableBookmarking,
      uiPattern = uiPattern
    ),
    golem_opts = list(...)
  )
  return(result)
}
