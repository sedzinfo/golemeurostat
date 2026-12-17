# Get an indicator for the regions, as saved in the package

Returns the values of one regional indicator, in the shape of
[`get_regional()`](https://sedzinfo.github.io/golemeurostat/reference/get_regional.md),
without internet.

## Usage

``` r
get_saved_regional(id)
```

## Arguments

- id:

  the `id` of a regional indicator in
  [`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md),
  such as "r_gdp_pps"

## Value

data frame with `geo` (the NUTS code), `region`, `country`, `year` and
`value`, or `NULL` when the package has no values of the regions

## Details

They are those of Eurostat on the day the package was built, for the
examples of the charts and to work offline.

## Examples

``` r
head(get_saved_regional(id = "r_gdp_pps"))
#>    geo region country year value
#> 1 AL01   Veri Albania 2008    20
#> 2 AL01   Veri Albania 2009    22
#> 3 AL01   Veri Albania 2010    24
#> 4 AL01   Veri Albania 2011    24
#> 5 AL01   Veri Albania 2012    24
#> 6 AL01   Veri Albania 2013    23
```
