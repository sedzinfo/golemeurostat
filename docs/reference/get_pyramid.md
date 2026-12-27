# Get the population of a country by age group and sex

Downloads the population on 1 January by five-year age group and sex of
one country from Eurostat (`demo_pjangroup`), or takes it from the disk
cache when it was downloaded less than a day ago.

## Usage

``` r
get_pyramid(country)
```

## Arguments

- country:

  Eurostat code of the country, such as "EL", or "EU27_2020"

## Value

data frame with `sex`, `age`, `year` and `value`, the share of the age
group in the population of its sex, in percent, or `NULL` with a message
when Eurostat cannot be reached

## Examples

``` r
# the cache of the example only;
# NULL with a message when Eurostat cannot be reached
options(golemeurostat.cache_dir = file.path(tempdir(), "cache"))
try(head(get_pyramid(country = "EL")))
#>    sex age year    value
#> 1 Male 0-4 1961 9.983125
#> 2 Male 0-4 1962 8.835716
#> 3 Male 0-4 1963 9.836422
#> 4 Male 0-4 1964 8.738611
#> 5 Male 0-4 1965 9.755472
#> 6 Male 0-4 1966 8.546117
```
