# Run the Barplot tab

Downloads the picked indicator, or takes it from the disk cache, offers
as the country in red only those that have values of it (see
`offer_countries()`), and draws the race of the countries.

## Usage

``` r
mod_bar_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_bar_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_bar_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_bar_ui(id = "bar"))
server <- function(input, output, session) {
  golemeurostat:::mod_bar_server(id = "bar")
}
shiny::shinyApp(ui = ui, server = server)
}
```
