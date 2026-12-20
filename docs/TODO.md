# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- [`config::get()`](https://rstudio.github.io/config/reference/get.html),
  [`DT::dataTableOutput()`](https://rdrr.io/pkg/DT/man/dataTableOutput.html)
  and
  [`DT::renderDataTable()`](https://rdrr.io/pkg/DT/man/dataTableOutput.html)
  are called with `pkg::` but are not in `@importFrom`: importing `get`
  would hide [`base::get()`](https://rdrr.io/r/base/get.html), and the
  two DT functions clash with shiny’s, which the package imports whole.
- The functions of `data-raw/build_indicators.R` and
  `data-raw/build_values.R` were not brought in line with the rules
  (they are scripts that are not part of the package).
