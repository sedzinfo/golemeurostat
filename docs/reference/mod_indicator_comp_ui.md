# Build the Indicator Comparison tab

Builds indicators and a country to pick, one under the other across the
page, and a line per indicator over the years.

## Usage

``` r
mod_indicator_comp_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(
  golemeurostat:::mod_indicator_comp_ui(id = "indicator_comp")
)
#> <div class="container-fluid">
#>   <div class="form-group shiny-input-container" style="width:100%;">
#>     <label class="control-label" id="indicator_comp-indicators-label" for="indicator_comp-indicators">Indicators</label>
#>     <div>
#>       <select class="shiny-input-select form-control" id="indicator_comp-indicators" multiple="multiple"></select>
#>       <script type="application/json" data-for="indicator_comp-indicators">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>     </div>
#>   </div>
#>   <div class="form-group shiny-input-container" style="width:100%;">
#>     <label class="control-label" id="indicator_comp-country-label" for="indicator_comp-country">Country</label>
#>     <div>
#>       <select class="shiny-input-select form-control" id="indicator_comp-country"><option value="EU27_2020">EU-27</option>
#> <option value="AL">Albania</option>
#> <option value="AT">Austria</option>
#> <option value="BE">Belgium</option>
#> <option value="BA">Bosnia and Herzegovina</option>
#> <option value="BG">Bulgaria</option>
#> <option value="HR">Croatia</option>
#> <option value="CY">Cyprus</option>
#> <option value="CZ">Czechia</option>
#> <option value="DK">Denmark</option>
#> <option value="EE">Estonia</option>
#> <option value="FI">Finland</option>
#> <option value="FR">France</option>
#> <option value="GE">Georgia</option>
#> <option value="DE">Germany</option>
#> <option value="EL" selected>Greece</option>
#> <option value="HU">Hungary</option>
#> <option value="IS">Iceland</option>
#> <option value="IE">Ireland</option>
#> <option value="IT">Italy</option>
#> <option value="LV">Latvia</option>
#> <option value="LI">Liechtenstein</option>
#> <option value="LT">Lithuania</option>
#> <option value="LU">Luxembourg</option>
#> <option value="MT">Malta</option>
#> <option value="MD">Moldova</option>
#> <option value="ME">Montenegro</option>
#> <option value="NL">Netherlands</option>
#> <option value="MK">North Macedonia</option>
#> <option value="NO">Norway</option>
#> <option value="PL">Poland</option>
#> <option value="PT">Portugal</option>
#> <option value="RO">Romania</option>
#> <option value="RS">Serbia</option>
#> <option value="SK">Slovakia</option>
#> <option value="SI">Slovenia</option>
#> <option value="ES">Spain</option>
#> <option value="SE">Sweden</option>
#> <option value="CH">Switzerland</option>
#> <option value="TR">Türkiye</option>
#> <option value="UA">Ukraine</option></select>
#>       <script type="application/json" data-for="indicator_comp-country">{"plugins":["selectize-plugin-a11y"]}</script>
#>     </div>
#>   </div>
#>   <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="indicator_comp-plot" style="width:100%;height:100%;"></div>
#> </div>
```
