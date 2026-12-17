# Build the Barplot tab

Builds an indicator, how many countries to show and a country to pick,
and the countries ranked by the indicator, animated by year, with the
picked country in red.

## Usage

``` r
mod_bar_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_bar_ui(id = "bar"))
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-5">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="bar-indicator-label" for="bar-indicator">Indicator</label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="bar-indicator"></select>
#>           <script type="application/json" data-for="bar-indicator">{"searchField":["label","dataset"],"maxOptions":1594,"placeholder":"Type to search","plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-2">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="bar-top_n-label" for="bar-top_n">Countries</label>
#>         <div>
#>           <select id="bar-top_n" class="shiny-input-select"><option value="10">Top 10</option>
#> <option value="20">Top 20</option>
#> <option value="30" selected>Top 30</option>
#> <option value="Inf">All</option></select>
#>           <script type="application/json" data-for="bar-top_n" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-3">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="bar-country-label" for="bar-country">Country in red</label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="bar-country"><option value="AL">Albania</option>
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
#>           <script type="application/json" data-for="bar-country">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="bar-plot" style="width:100%;height:100%;"></div>
#> </div>
```
