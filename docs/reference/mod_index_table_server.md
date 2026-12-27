# Run the Indicators tab

Renders the table of the indicators.

## Usage

``` r
mod_index_table_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_index_table_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_index_table_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(
  golemeurostat:::mod_index_table_ui(id = "index_table")
)
server <- function(input, output, session) {
  golemeurostat:::mod_index_table_server(id = "index_table")
}
shiny::shinyApp(ui = ui, server = server)
}
```
