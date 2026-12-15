##########################################################################################
#
##########################################################################################
#' @title Address of the cookie banner shared by the sites of sedzinfo.github.io
#' @noRd
#' @examples
#' \dontrun{
#' consent_script
#' }
consent_script <- "https://sedzinfo.github.io/consent.js"
##########################################################################################
#
##########################################################################################
#' @title Google Analytics for the public deployment
#' @description As in golemworldbank: loads the cookie banner shared with the
#' sites of sedzinfo.github.io, which loads Google Analytics only after the
#' visitor accepts, and the script shared by the apps that reports the tabs as
#' pages (`analytics.js`). The banner is styled with the classes of Bootstrap 5,
#' the Bootstrap of the page.
#' @return A `tagList` for the head of the page.
#' @keywords internal
#' @examples
#' golemeurostat:::analytics_resources()
analytics_resources <- function() {
  tagList(
    tags$script(src = consent_script, defer = NA),
    tags$script(src = paste0(shared_url, "analytics.js"))
  )
}
##########################################################################################
#
##########################################################################################
#' @title Footer with the links of the cookie banner
#' @description "Cookie settings" opens the banner again, so that visitors can
#' change their choice at any time, as the privacy note promises; "Privacy"
#' opens that note. The links are centered in small text by the layout shared
#' with golemworldbank (`shared_layout()`).
#' @return A `div` for the bottom of the page.
#' @keywords internal
#' @examples
#' golemeurostat:::analytics_footer()
analytics_footer <- function() {
  div(
    class = "analytics-footer",
    tags$a(href = "#cookie-settings", "Cookie settings"),
    HTML(" &middot; "),
    tags$a(href = "https://sedzinfo.github.io/privacy.html", "Privacy")
  )
}
