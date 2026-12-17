# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- `config::get()`, `DT::dataTableOutput()` and `DT::renderDataTable()` are called with `pkg::` but
  are not in `@importFrom`: importing `get` would hide `base::get()`, and the two DT functions
  clash with shiny's, which the package imports whole.
- The functions of `data-raw/build_indicators.R` and `data-raw/build_values.R` were not brought in
  line with the rules (they are scripts that are not part of the package).
- The pkgdown site in `docs/` is from before the new help page titles and still shows the old
  function names (for example `indicators`, `countries`, `all_values`, `indicator_change`,
  `saved_indicator`, `saved_pyramid`, `saved_regional`) until its next build, and the build will
  leave the pages of the old exported names behind: `docs/reference/all_values.html`,
  `countries.html`, `indicator_change.html`, `indicators.html`, `saved_indicator.html`,
  `saved_pyramid.html` and `saved_regional.html`. Decide whether to delete them.
