# Run the Change (%) tab

Runs
[`compute_indicator_change()`](https://sedzinfo.github.io/golemeurostat/reference/compute_indicator_change.md)
for the picked country, years and checkboxes, and shows how many
indicators increased and decreased, how many of them percentages, and
its four tables with
[`render_change_table()`](https://sedzinfo.github.io/golemeurostat/reference/render_change_table.md).

## Usage

``` r
mod_change_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_change_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_change_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_change_ui(id = "change"))
server <- function(input, output, session) {
  golemeurostat:::mod_change_server(id = "change")
}
shiny::shinyApp(ui = ui, server = server)
}
```
