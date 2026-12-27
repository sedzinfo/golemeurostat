# Run the Indicator Comparison tab

Downloads the picked indicators, or takes them from the disk cache,
offers only the countries that have values of at least one of them (see
`offer_countries()`), and draws them for the picked country.

## Usage

``` r
mod_indicator_comp_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_indicator_comp_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_indicator_comp_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(
  golemeurostat:::mod_indicator_comp_ui(id = "indicator_comp")
)
server <- function(input, output, session) {
  golemeurostat:::mod_indicator_comp_server(id = "indicator_comp")
}
shiny::shinyApp(ui = ui, server = server)
}
```
