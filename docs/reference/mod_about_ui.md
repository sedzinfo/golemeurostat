# Build the About tab

Builds a static page, as in golemworldbank: what the app shows, where
the data comes from, the acknowledgments, and the license and links of
the package.

## Usage

``` r
mod_about_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Details

The page has no inputs, so it has no module server.

## Examples

``` r
shiny::fluidPage(golemeurostat:::mod_about_ui(id = "about"))
#> <div class="container-fluid">
#>   <div id="about-page" style="width: 100%; max-width: 860px; margin: 0 auto; padding: 1.5rem 1rem;">
#>     <h2>About</h2>
#>     <p>
#>       <strong>golemeurostat</strong>
#>        is an interactive application for exploring the indicators of
#>        Eurostat, the statistical office of the European Union, for the countries of the EU and
#>        EFTA, the candidate countries and the regions of Europe: how one indicator changes over
#>        time across countries, how several indicators change for one country, population
#>        pyramids, ranked bar charts, scatterplots of two indicators, maps of the countries and of
#>        the regions, the change between two years, and the list of the indicators with their
#>        definitions.
#>     </p>
#>     <h3>Data</h3>
#>     <p>
#>       All the data comes from <a href="https://ec.europa.eu/eurostat" target="_blank" rel="noopener">Eurostat</a>, which allows it to be reused freely, with acknowledgment of the source (see its <a href="https://ec.europa.eu/eurostat/about-us/policies/copyright" target="_blank" rel="noopener">copyright notice</a>).
#>        Each indicator is downloaded from Eurostat's API when a chart first needs it, and kept
#>        for a day; the Change (%) tab compares values taken when the app was built. Values
#>        missing from Eurostat's data are missing from the charts too, except in the Barplot,
#>        which fills a gap in the years of a country with a straight line between the values
#>        around it, so that the country stays in the race, and in the Scatterplot, whose bubbles
#>        take the population of the nearest years when a year has none. A few values that are
#>        plainly wrong in Eurostat's data, such as a share of the population of 933.2% in a year
#>        between two of about 94%, are left out. The names, units and definitions in the
#>        Indicators tab are Eurostat's own, except for the indicators chosen by hand and a few
#>        labels that do not describe their series, such as a unit of "Percentage" for amounts,
#>        which are corrected; each has a link to its dataset.
#>     </p>
#>     <h3>Acknowledgments</h3>
#>     <p>
#>       Thanks to 
#>       <strong>Eurostat</strong>
#>        for making its data open and free to reuse, and to <a href="https://ec.europa.eu/eurostat/web/gisco" target="_blank" rel="noopener">GISCO</a> for the outlines of the countries and regions of the maps (© EuroGeographics for
#>        the administrative boundaries).
#>     </p>
#>     <p>
#>       The app is built with <a href="https://shiny.posit.co/" target="_blank" rel="noopener">Shiny</a> and <a href="https://thinkr-open.github.io/golem/" target="_blank" rel="noopener">golem</a>; the data is downloaded with the <a href="https://ropengov.github.io/eurostat/" target="_blank" rel="noopener">eurostat</a> package of rOpenGov, the charts are drawn with <a href="https://plotly.com/r/" target="_blank" rel="noopener">plotly</a> and the tables with <a href="https://rstudio.github.io/DT/" target="_blank" rel="noopener">DT</a> (DataTables). Thanks to their authors and to the R community.
#>     </p>
#>     <p>
#>       The borders and names of the countries and regions are those of Eurostat and GISCO,
#>        and do not imply any judgment on the legal status of any territory.
#>     </p>
#>     <h3>License and source</h3>
#>     <p>
#>       golemeurostat is free software under the <a href="https://www.gnu.org/licenses/gpl-3.0.html" target="_blank" rel="noopener">GNU General Public License v3</a>.
#>        Source code: <a href="https://github.com/sedzinfo/golemeurostat" target="_blank" rel="noopener">github.com/sedzinfo/golemeurostat</a>; documentation: <a href="https://sedzinfo.github.io/golemeurostat/" target="_blank" rel="noopener">sedzinfo.github.io/golemeurostat</a>; issues and suggestions: <a href="https://github.com/sedzinfo/golemeurostat/issues" target="_blank" rel="noopener">the issues page</a>.
#>     </p>
#>     <p>Author and maintainer: Dimitrios Zacharatos.</p>
#>   </div>
#> </div>
```
