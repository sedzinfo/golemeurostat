##########################################################################################
# USER INTERFACE
##########################################################################################
#' @title Build the user interface of the app
#' @description Builds a navbar page with one tab per module, on Bootstrap 5 as the other
#'   apps, in the layout of golemworldbank, which the two apps share (`shared_layout()`):
#'   charts that fill the window under their controls.
#' @param request internal parameter for `{shiny}`; do not remove
#' @param analytics `TRUE` to add Google Analytics, with its cookie banner (see
#'   `analytics_resources()`) and a footer with the links of the banner (see
#'   `analytics_footer()`)
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom bslib bs_theme
#' @noRd
#' @examples
#' ui <- app_ui(request = NULL)
#' class(ui)
app_ui <- function(request, analytics = FALSE) {
  result <- tagList(
    golem_add_external_resources(),
    if (analytics) tags$head(analytics_resources()),
    # a spinner on a chart while its data download
    useBusyIndicators(),
    navbarPage(
      title = "Data: Eurostat",
      collapsible = TRUE,
      fluid = TRUE,
      # Bootstrap 5, as the other apps: the cookie banner of consent.js is styled with its classes,
      # and dark_mode.js switches on its dark color mode
      theme = bslib::bs_theme(version = 5),
      windowTitle = "Eurostat",
      footer = if (analytics) analytics_footer(),
      # the tabs of golemworldbank, in its order, with two maps, of the countries and of the regions
      tabPanel(title = "Country Comparison", mod_country_comp_ui(id = "country_comp")),
      tabPanel(title = "Indicator Comparison", mod_indicator_comp_ui(id = "indicator_comp")),
      tabPanel(title = "Pyramid", mod_pyramid_ui(id = "pyramid")),
      tabPanel(title = "Barplot", mod_bar_ui(id = "bar")),
      tabPanel(title = "Scatterplot", mod_scatter_ui(id = "scatter")),
      tabPanel(title = "Map", mod_map_ui(id = "map")),
      tabPanel(title = "Regions", mod_regions_ui(id = "regions")),
      tabPanel(title = "Change (%)", mod_change_ui(id = "change")),
      tabPanel(title = "Indicators", mod_index_table_ui(id = "index_table")),
      tabPanel(title = "About", mod_about_ui(id = "about"))
    )
  )
  return(result)
}
##########################################################################################
# SHARED FILES
##########################################################################################
#' @title Address of the files shared by the Shiny apps, on sedzinfo.github.io
#' @description The scripts and stylesheets that several apps use (the dark mode, the layout)
#'   are kept once, in the shiny folder of the sedzinfo.github.io repository, and each app
#'   loads them from there: a fix reaches every app without deploying it again.
#' @noRd
#' @examples
#' shared_url
#' paste0(shared_url, "apps.css")
shared_url <- "https://sedzinfo.github.io/shiny/"
##########################################################################################
# SHARED STYLESHEET
##########################################################################################
#' @title Link the stylesheet shared by the Shiny apps
#' @description Links `https://sedzinfo.github.io/shiny/apps.css` in the head of the page,
#'   before the app's own stylesheets.
#' @details Shiny puts the head after the stylesheets of Bootstrap and of the inputs, so the
#'   page loads those, then this, then the app's own, which can override it.
#' @return `link` tag for the head of the page
#' @noRd
#' @examples
#' shared_css()
shared_css <- function() {
  result <- tags$link(rel = "stylesheet", href = paste0(shared_url, "apps.css"))
  return(result)
}
##########################################################################################
# SHARED LAYOUT
##########################################################################################
#' @title Link the layout shared with golemworldbank
#' @description Links `layout.css` and `layout.js` from sedzinfo.github.io (`shared_url`) in
#'   the head of the page, after `shared_css()`.
#' @details `layout.css` makes tabs that fill the window, with charts that stretch to its
#'   bottom; on phones, a page that scrolls, with entries big enough for a finger.
#'   `layout.js` lays out the charts for a phone.
#' @return `tagList` for the head of the page
#' @noRd
#' @examples
#' shared_layout()
#' shiny::fluidPage(shiny::tags$head(shared_css(), shared_layout()))
shared_layout <- function() {
  result <- tagList(
    tags$link(rel = "stylesheet", href = paste0(shared_url, "layout.css")),
    tags$script(src = paste0(shared_url, "layout.js"))
  )
  return(result)
}
##########################################################################################
# APP DESCRIPTION
##########################################################################################
#' @title Description of the app, for search engines and link previews
#' @description Used by `golem_add_external_resources()`, as in golemworldbank: the
#'   description that search engines show, and the Open Graph tags of the preview that other
#'   sites show for a link to the app. `title` is the window title that `app_ui()` gives the
#'   page. `url`, the address of the live app, and `image`, a screenshot of it, are left out
#'   of the page while they are `NULL`: fill them in once the app is deployed.
#' @noRd
#' @examples
#' app_meta$title
#' app_meta$description
app_meta <- list(
  url = NULL,
  title = "Eurostat",
  description = "Explore Eurostat indicators for the countries and regions of Europe with interactive country and indicator comparisons, population pyramids, bar charts, scatter plots and maps.",
  image = NULL
)
##########################################################################################
# EXTERNAL RESOURCES
##########################################################################################
#' @title Add external resources to the app
#' @description Adds the description and Open Graph tags of `app_meta`, the favicon, any CSS
#'   and JavaScript file of `inst/app/www`, and the stylesheet, the layout and the dark mode
#'   that the apps share on sedzinfo.github.io.
#' @details The shared files are `shared_css()`, `shared_layout()` and `shared_url`. The
#'   outlines of the regions of the map are downloaded once and served under `nuts/`; those
#'   of the countries are in `inst/app/www`, served under `www/`.
#' @return `head` tag for the page
#' @import shiny
#' @importFrom golem add_resource_path bundle_resources favicon
#' @noRd
#' @examples
#' options(golemeurostat.cache_dir = file.path(tempdir(), "cache"))
#' shiny::tagList(golem_add_external_resources(), shiny::fluidPage())
golem_add_external_resources <- function() {
  golem::add_resource_path(prefix = "www", directoryPath = app_sys("app/www"))
  # the maps ask the browser for the outlines: those of the countries are in www, and those of
  # the regions are downloaded the first time only
  get_nuts_file(level = 2)
  addResourcePath("nuts", get_nuts_dir())
  result <- tags$head(
    tags$meta(name = "description", content = app_meta$description),
    tags$meta(property = "og:type", content = "website"),
    tags$meta(property = "og:site_name", content = "sedzinfo"),
    tags$meta(property = "og:title", content = app_meta$title),
    tags$meta(property = "og:description", content = app_meta$description),
    if (!is.null(app_meta$url)) tags$meta(property = "og:url", content = app_meta$url),
    if (!is.null(app_meta$image)) {
      tagList(
        tags$meta(property = "og:image", content = app_meta$image),
        tags$meta(name = "twitter:card", content = "summary_large_image")
      )
    },
    golem::favicon(ext = "svg"),
    shared_css(),
    shared_layout(),
    golem::bundle_resources(path = app_sys("app/www"), app_title = "Eurostat"),
    tags$script(src = paste0(shared_url, "dark_mode.js"))
  )
  return(result)
}
