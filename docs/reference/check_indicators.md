# Check the catalog against Eurostat

Downloads each indicator of
[`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md)
from Eurostat, past the disk cache, and reports how many countries or
regions and which years it has, or what is wrong with its row.

## Usage

``` r
check_indicators(
  ids = get_indicator_catalog()$id[!get_indicator_catalog()$generated]
)
```

## Arguments

- ids:

  the `id`s of the indicators to check, by default those written by hand

## Value

data frame with one row per indicator: `id`, `ok`, `areas` (the
countries or regions with values), `first` and `last` (years), `problem`
and `note` (values left out as errors of units or as known errors of
Eurostat, see
[`get_indicator()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator.md))

## Details

Eurostat refuses the query, often for a wrong dimension in `filters`; it
has no values, often for a value the dataset does not have; or it has
more than one value for a country and year, when a dimension of the
dataset is left open. Run it after adding or changing a row, and now and
then, as Eurostat renames or retires datasets. The generated rows are
checked when `data-raw/build_indicators.R` writes them, so by default
only the hand-written rows are checked here.

## Examples

``` r
# one indicator, as a request to Eurostat;
# the problem says what failed when it cannot be reached
try(check_indicators(ids = "unemployment"))
#>             id   ok areas first last problem note
#> 1 unemployment TRUE    35  2003 2025             
```
