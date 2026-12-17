# Get an indicator for the countries, as saved in the package

Returns the values of one indicator of
[`get_all_values()`](https://sedzinfo.github.io/golemeurostat/reference/get_all_values.md),
in the shape of
[`get_indicator()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator.md),
without internet.

## Usage

``` r
get_saved_indicator(id)
```

## Arguments

- id:

  the `id` of the indicator in
  [`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md),
  such as "unemployment"

## Value

data frame with `geo` (the Eurostat code), `country`, `group`, `year`
and `value`, or `NULL` when the package has no values

## Details

They are those of Eurostat on the day the package was built (the `built`
attribute of
[`get_all_values()`](https://sedzinfo.github.io/golemeurostat/reference/get_all_values.md)),
for the examples of the charts and to work offline.

## Examples

``` r
head(get_saved_indicator(id = "unemployment"))
#>   geo country group year value
#> 1  AT Austria    EU 2009   5.7
#> 2  AT Austria    EU 2010   5.2
#> 3  AT Austria    EU 2011   4.9
#> 4  AT Austria    EU 2012   5.2
#> 5  AT Austria    EU 2013   5.7
#> 6  AT Austria    EU 2014   6.0
```
