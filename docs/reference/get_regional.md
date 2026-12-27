# Get an indicator for the regions

Downloads one regional indicator of
[`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md)
from Eurostat, or takes it from the disk cache when it was downloaded
less than a day ago, for the regions of the NUTS 2024 classification at
level 2.

## Usage

``` r
get_regional(id)
```

## Arguments

- id:

  the `id` of a regional indicator in
  [`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md),
  such as "r_unemployment"

## Value

data frame with `geo` (the NUTS code), `region`, `country`, `year` and
`value`, or `NULL` with a message when Eurostat or the outlines of the
regions cannot be reached

## Details

The values of `inst/extdata/errors.csv`, plainly wrong in the data of
Eurostat, are left out.

## Examples

``` r
# the cache of the example only;
# NULL with a message when Eurostat or GISCO cannot be reached
options(golemeurostat.cache_dir = file.path(tempdir(), "cache"))
try(head(get_regional(id = "r_gdp_pps")))
#>    geo                                                       region country year value
#> 1 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2003   252
#> 2 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2004   249
#> 3 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2005   244
#> 4 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2006   236
#> 5 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2007   226
#> 6 BE10 Région de Bruxelles-Capitale/ Brussels Hoofdstedelijk Gewest Belgium 2008   218
```
