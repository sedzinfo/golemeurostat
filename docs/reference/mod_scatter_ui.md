# Build the Scatterplot tab

Builds two indicators to pick, side by side, and the countries plotted
by the two as bubbles as large as their population, animated by year.

## Usage

``` r
mod_scatter_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_scatter_ui(id = "scatter"))
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-5">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="scatter-x-label" for="scatter-x">Horizontal axis</label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="scatter-x"></select>
#>           <script type="application/json" data-for="scatter-x">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-5">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="scatter-y-label" for="scatter-y">Vertical axis</label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="scatter-y"></select>
#>           <script type="application/json" data-for="scatter-y">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="scatter-plot" style="width:100%;height:100%;"></div>
#> </div>
```
