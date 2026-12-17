# Run the Pyramid tab

Downloads the population of the picked country by age group and sex, or
takes it from the disk cache, and draws its pyramid.

## Usage

``` r
mod_pyramid_server(id)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_pyramid_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_pyramid_ui.md)

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(golemeurostat:::mod_pyramid_ui(id = "pyramid"))
server <- function(input, output, session) {
  golemeurostat:::mod_pyramid_server(id = "pyramid")
}
shiny::shinyApp(ui = ui, server = server)
}
```
