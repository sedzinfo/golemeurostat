# Run the Map tab

Downloads the picked indicator, or takes it from the disk cache, and
draws the map.

## Usage

``` r
mod_map_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_map_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_map_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_map_ui(id = "map"))
server <- function(input, output, session) {
  golemeurostat:::mod_map_server(id = "map")
}
shiny::shinyApp(ui = ui, server = server)
}
```
