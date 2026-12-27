# Run the Country Comparison tab

Downloads the picked indicator, or takes it from the disk cache, offers
only the countries that have values of it (see `offer_countries()`), and
draws those picked.

## Usage

``` r
mod_country_comp_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_country_comp_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_country_comp_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(
  golemeurostat:::mod_country_comp_ui(id = "country_comp")
)
server <- function(input, output, session) {
  golemeurostat:::mod_country_comp_server(id = "country_comp")
}
shiny::shinyApp(ui = ui, server = server)
}
```
