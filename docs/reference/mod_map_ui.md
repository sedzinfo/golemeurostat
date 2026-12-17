# Build the Map tab

Builds an indicator to pick, across the page, and a map of the countries
colored by it, animated by year.

## Usage

``` r
mod_map_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_map_ui(id = "map"))
#> <div class="container-fluid">
#>   <div class="form-group shiny-input-container" style="width:100%;">
#>     <label class="control-label" id="map-indicator-label" for="map-indicator">Indicator</label>
#>     <div>
#>       <select class="shiny-input-select form-control" id="map-indicator"></select>
#>       <script type="application/json" data-for="map-indicator">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>     </div>
#>   </div>
#>   <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="map-plot" style="width:100%;height:100%;"></div>
#> </div>
```
