# Run the Regions tab

Downloads the picked regional indicator, or takes it from the disk
cache, and draws the map.

## Usage

``` r
mod_regions_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_regions_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_regions_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_regions_ui(id = "regions"))
server <- function(input, output, session) {
  golemeurostat:::mod_regions_server(id = "regions")
}
shiny::shinyApp(ui = ui, server = server)
}
```
