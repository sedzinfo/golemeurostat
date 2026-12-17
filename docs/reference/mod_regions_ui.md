# Build the Regions tab

Builds a regional indicator to pick, across the page, and a map of the
regions of Europe colored by it, animated by year, as the map of the
countries.

## Usage

``` r
mod_regions_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_regions_ui(id = "regions"))
#> <div class="container-fluid">
#>   <div class="form-group shiny-input-container" style="width:100%;">
#>     <label class="control-label" id="regions-indicator-label" for="regions-indicator">Indicator</label>
#>     <div>
#>       <select class="shiny-input-select form-control" id="regions-indicator"></select>
#>       <script type="application/json" data-for="regions-indicator">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>     </div>
#>   </div>
#>   <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="regions-plot" style="width:100%;height:100%;"></div>
#> </div>
```
