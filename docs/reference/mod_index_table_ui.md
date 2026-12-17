# Build the Indicators tab

Builds the table of the indicators of the app, with their definitions
and links to their datasets at Eurostat.

## Usage

``` r
mod_index_table_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_index_table_ui(id = "index_table"))
#> <div class="container-fluid">
#>   <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="index_table-table" style="width:100%;height:auto;"></div>
#> </div>
```
