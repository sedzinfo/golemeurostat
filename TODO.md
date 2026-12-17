# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- `config::get()`, `DT::dataTableOutput()` and `DT::renderDataTable()` are called with `pkg::` but
  are not in `@importFrom`: importing `get` would hide `base::get()`, and the two DT functions
  clash with shiny's, which the package imports whole.
- The functions of `data-raw/build_indicators.R` and `data-raw/build_values.R` were not brought in
  line with the rules (they are scripts that are not part of the package).
