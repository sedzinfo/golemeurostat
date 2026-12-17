# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- Names that do not follow the naming rule (verb first, and `get_` for data from elsewhere). A rename
  needs your OK, so nothing was renamed. With the tests, `_pkgdown.yml` and the README that use them:
  - exported: `all_values`, `indicators`, `countries` to `get_all_values`, `get_indicators`,
    `get_countries`; `saved_indicator`, `saved_regional`, `saved_pyramid` to `get_saved_indicator`,
    `get_saved_regional`, `get_saved_pyramid`; `indicator_change` to `compute_indicator_change`;
    `render_change_table`, `render_index_table` and `check_indicators` use verbs the rule does not list
    (`render_` and `check_`), so they may stay.
  - internal: `animation_buttons`, `chart_title`, `axis_title`, `series_key`, `indicator_choices`,
    `indicator_options`, `country_choices`, `change_years`, `year_slider`, `with_unit`,
    `population_of`, `choropleth`, `indicator_info`, `cache_dir`, `data_cache`, `cached`,
    `known_errors`, `jumping_years`, `fetch_eurostat`, `download_eurostat` and the `nuts_*` and
    `saved_file` functions.
- `config::get()`, `DT::dataTableOutput()` and `DT::renderDataTable()` are called with `pkg::` but
  are not in `@importFrom`: importing `get` would hide `base::get()`, and the two DT functions
  clash with shiny's, which the package imports whole.
- The functions of `data-raw/build_indicators.R` and `data-raw/build_values.R` were not brought in line
  with the rules (they are scripts that are not part of the package).
- The pkgdown site in `docs/` is from before the new help page titles; `generate_package.R` rebuilds it.
