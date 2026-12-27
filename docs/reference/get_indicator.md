# Get an indicator for the countries

Downloads one indicator of
[`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md)
from Eurostat, or takes it from the disk cache when it was downloaded
less than a day ago, for the countries of
[`get_countries()`](https://sedzinfo.github.io/golemeurostat/reference/get_countries.md)
and the EU-27 average.

## Usage

``` r
get_indicator(id)
```

## Arguments

- id:

  the `id` of the indicator in
  [`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md),
  such as "unemployment"

## Value

data frame with `geo` (the Eurostat code), `country`, `group`, `year`
and `value`, or `NULL` with a message when Eurostat cannot be reached

## Details

A value in the wrong units is left out: with \\v\_{gt}\\ the value of
country \\g\\ in year \\t\\, \\m_t\\ the median of \\\|v\_{gt}\|\\ over
the countries of year \\t\\, and \\m_g\\ its median over the years of
country \\g\\, it is left out when \$\$\|v\_{gt}\| \> 1000 \\ m_t \quad
\mathrm{and} \quad \|v\_{gt}\| \> 1000 \\ m_g\$\$ A value of
`inst/extdata/errors.csv`, plainly wrong in the data of Eurostat, such
as a share of 933.2% for 93.32%, is left out too.

## Examples

``` r
# the cache of the example only;
# NULL with a message when Eurostat cannot be reached
options(golemeurostat.cache_dir = file.path(tempdir(), "cache"))
try(head(get_indicator(id = "unemployment")))
#>         geo country group year value
#> 1 EU27_2020   EU-27 EU-27 2009   9.3
#> 2 EU27_2020   EU-27 EU-27 2010  10.1
#> 3 EU27_2020   EU-27 EU-27 2011  10.1
#> 4 EU27_2020   EU-27 EU-27 2012  11.1
#> 5 EU27_2020   EU-27 EU-27 2013  11.6
#> 6 EU27_2020   EU-27 EU-27 2014  11.0
```
