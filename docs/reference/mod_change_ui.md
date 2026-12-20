# Build the Change (%) tab

Builds a country, the two years to compare and the two checkboxes of
[`compute_indicator_change()`](https://sedzinfo.github.io/golemeurostat/reference/compute_indicator_change.md)
(rates of change, changes of sign), a note that the comparison is
automatic and needs interpretation, a one-line summary, and the
indicators that increased and decreased in four tabs.

## Usage

``` r
mod_change_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_change_ui(id = "change"))
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="change-country-label" for="change-country">Country</label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="change-country"><option value="EU27_2020">EU-27</option>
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
#>           <script type="application/json" data-for="change-country">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-2">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="change-year1-label" for="change-year1">From</label>
#>         <div>
#>           <select id="change-year1" class="shiny-input-select"><option value="2026">2026</option>
#> <option value="2025">2025</option>
#> <option value="2024" selected>2024</option>
#> <option value="2023">2023</option>
#> <option value="2022">2022</option>
#> <option value="2021">2021</option>
#> <option value="2020">2020</option>
#> <option value="2019">2019</option>
#> <option value="2018">2018</option>
#> <option value="2017">2017</option>
#> <option value="2016">2016</option>
#> <option value="2015">2015</option>
#> <option value="2014">2014</option>
#> <option value="2013">2013</option>
#> <option value="2012">2012</option>
#> <option value="2011">2011</option>
#> <option value="2010">2010</option>
#> <option value="2009">2009</option>
#> <option value="2008">2008</option>
#> <option value="2007">2007</option>
#> <option value="2006">2006</option>
#> <option value="2005">2005</option>
#> <option value="2004">2004</option>
#> <option value="2003">2003</option>
#> <option value="2002">2002</option>
#> <option value="2001">2001</option>
#> <option value="2000">2000</option>
#> <option value="1999">1999</option>
#> <option value="1998">1998</option>
#> <option value="1997">1997</option>
#> <option value="1996">1996</option>
#> <option value="1995">1995</option>
#> <option value="1994">1994</option>
#> <option value="1993">1993</option>
#> <option value="1992">1992</option>
#> <option value="1991">1991</option>
#> <option value="1990">1990</option>
#> <option value="1989">1989</option>
#> <option value="1988">1988</option>
#> <option value="1987">1987</option>
#> <option value="1986">1986</option>
#> <option value="1985">1985</option>
#> <option value="1984">1984</option>
#> <option value="1983">1983</option>
#> <option value="1982">1982</option>
#> <option value="1981">1981</option>
#> <option value="1980">1980</option>
#> <option value="1979">1979</option>
#> <option value="1978">1978</option>
#> <option value="1977">1977</option>
#> <option value="1976">1976</option>
#> <option value="1975">1975</option>
#> <option value="1974">1974</option>
#> <option value="1973">1973</option>
#> <option value="1972">1972</option>
#> <option value="1971">1971</option>
#> <option value="1970">1970</option>
#> <option value="1969">1969</option>
#> <option value="1968">1968</option>
#> <option value="1967">1967</option>
#> <option value="1966">1966</option>
#> <option value="1965">1965</option>
#> <option value="1964">1964</option>
#> <option value="1963">1963</option>
#> <option value="1962">1962</option>
#> <option value="1961">1961</option>
#> <option value="1960">1960</option></select>
#>           <script type="application/json" data-for="change-year1" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-2">
#>       <div class="form-group shiny-input-container" style="width:100%;">
#>         <label class="control-label" id="change-year2-label" for="change-year2">To</label>
#>         <div>
#>           <select id="change-year2" class="shiny-input-select"><option value="2026">2026</option>
#> <option value="2025" selected>2025</option>
#> <option value="2024">2024</option>
#> <option value="2023">2023</option>
#> <option value="2022">2022</option>
#> <option value="2021">2021</option>
#> <option value="2020">2020</option>
#> <option value="2019">2019</option>
#> <option value="2018">2018</option>
#> <option value="2017">2017</option>
#> <option value="2016">2016</option>
#> <option value="2015">2015</option>
#> <option value="2014">2014</option>
#> <option value="2013">2013</option>
#> <option value="2012">2012</option>
#> <option value="2011">2011</option>
#> <option value="2010">2010</option>
#> <option value="2009">2009</option>
#> <option value="2008">2008</option>
#> <option value="2007">2007</option>
#> <option value="2006">2006</option>
#> <option value="2005">2005</option>
#> <option value="2004">2004</option>
#> <option value="2003">2003</option>
#> <option value="2002">2002</option>
#> <option value="2001">2001</option>
#> <option value="2000">2000</option>
#> <option value="1999">1999</option>
#> <option value="1998">1998</option>
#> <option value="1997">1997</option>
#> <option value="1996">1996</option>
#> <option value="1995">1995</option>
#> <option value="1994">1994</option>
#> <option value="1993">1993</option>
#> <option value="1992">1992</option>
#> <option value="1991">1991</option>
#> <option value="1990">1990</option>
#> <option value="1989">1989</option>
#> <option value="1988">1988</option>
#> <option value="1987">1987</option>
#> <option value="1986">1986</option>
#> <option value="1985">1985</option>
#> <option value="1984">1984</option>
#> <option value="1983">1983</option>
#> <option value="1982">1982</option>
#> <option value="1981">1981</option>
#> <option value="1980">1980</option>
#> <option value="1979">1979</option>
#> <option value="1978">1978</option>
#> <option value="1977">1977</option>
#> <option value="1976">1976</option>
#> <option value="1975">1975</option>
#> <option value="1974">1974</option>
#> <option value="1973">1973</option>
#> <option value="1972">1972</option>
#> <option value="1971">1971</option>
#> <option value="1970">1970</option>
#> <option value="1969">1969</option>
#> <option value="1968">1968</option>
#> <option value="1967">1967</option>
#> <option value="1966">1966</option>
#> <option value="1965">1965</option>
#> <option value="1964">1964</option>
#> <option value="1963">1963</option>
#> <option value="1962">1962</option>
#> <option value="1961">1961</option>
#> <option value="1960">1960</option></select>
#>           <script type="application/json" data-for="change-year2" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <div class="checkbox">
#>           <label>
#>             <input id="change-rates" type="checkbox" class="shiny-input-checkbox"/>
#>             <span>Include rates of change (% change, growth)</span>
#>           </label>
#>         </div>
#>       </div>
#>       <div class="form-group shiny-input-container">
#>         <div class="checkbox">
#>           <label>
#>             <input id="change-sign" type="checkbox" class="shiny-input-checkbox"/>
#>             <span>Include indicators that changed sign</span>
#>           </label>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <p class="text-muted small" style="margin-bottom:6px;">
#>     <b>Note:</b>
#>     these tables are produced automatically by comparing the two selected years,
#>     and need interpretation. Change % is (To - From) / |From| x 100, the change
#>     relative to the starting value. The indicators that are already percentages
#>     (e.g. % of the population) are in the Percentages tabs, by their Change, the
#>     difference in percentage points, as a percent change of a percentage misleads
#>     (0.2% to 1% would be +400%). A change can come from a data revision, a missing or
#>     estimated value, a break in the series or a change of method rather than a real
#>     change, and a large percent change from a small starting value can matter little.
#>     Check the indicator's definition (Indicators tab) and its full time series
#>     (Country Comparison tab) before drawing conclusions.
#>     The values are those of Eurostat on 2026-11-15, when the app was built; the other tabs download the latest.
#>   </p>
#>   <div id="change-summary" class="shiny-text-output"></div>
#>   <div class="tabbable">
#>     <ul class="nav nav-tabs" data-tabsetid="1957">
#>       <li class="active">
#>         <a href="#tab-1957-1" data-toggle="tab" data-bs-toggle="tab" data-value="Increased">Increased</a>
#>       </li>
#>       <li>
#>         <a href="#tab-1957-2" data-toggle="tab" data-bs-toggle="tab" data-value="Decreased">Decreased</a>
#>       </li>
#>       <li>
#>         <a href="#tab-1957-3" data-toggle="tab" data-bs-toggle="tab" data-value="Percentages increased">Percentages increased</a>
#>       </li>
#>       <li>
#>         <a href="#tab-1957-4" data-toggle="tab" data-bs-toggle="tab" data-value="Percentages decreased">Percentages decreased</a>
#>       </li>
#>     </ul>
#>     <div class="tab-content" data-tabsetid="1957">
#>       <div class="tab-pane active" data-value="Increased" id="tab-1957-1">
#>         <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="change-increased" style="width:100%;height:auto;"></div>
#>       </div>
#>       <div class="tab-pane" data-value="Decreased" id="tab-1957-2">
#>         <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="change-decreased" style="width:100%;height:auto;"></div>
#>       </div>
#>       <div class="tab-pane" data-value="Percentages increased" id="tab-1957-3">
#>         <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="change-percentages_increased" style="width:100%;height:auto;"></div>
#>       </div>
#>       <div class="tab-pane" data-value="Percentages decreased" id="tab-1957-4">
#>         <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="change-percentages_decreased" style="width:100%;height:auto;"></div>
#>       </div>
#>     </div>
#>   </div>
#> </div>
```
