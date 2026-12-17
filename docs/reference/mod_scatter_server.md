# Run the Scatterplot tab

Downloads the two picked indicators and the population, or takes them
from the disk cache, and draws the countries by the two, as bubbles as
large as their population; all of one size when the population cannot be
downloaded.

## Usage

``` r
mod_scatter_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_scatter_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_scatter_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_scatter_ui(id = "scatter"))
server <- function(input, output, session) {
  golemeurostat:::mod_scatter_server(id = "scatter")
}
shiny::shinyApp(ui = ui, server = server)
}
```
