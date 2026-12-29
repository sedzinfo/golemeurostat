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

## Charts

- **Barplot on a phone held sideways**: with the 30 countries that the
  tab opens with, the names on the bars are only 6 px high.
  golemworldbank gives a name to every second or third bar there, and
  always to the red one: `fit_names()` in its `R/fct_plots.R`.

## Site

- **Charts of the help pages on a phone**: they are 700 px wide on a
  screen of 390, so they have to be scrolled sideways. golemworldbank’s
  site fits its charts to the screen with the phone layout of the apps:
  `/shiny/layout.js` in the `after_body` of its `_pkgdown.yml`.

## Release

- **The live app**: the last deploy to shinyapps.io was on 2026-11-18.
  Push sedzinfo.github.io (see its `TODO.md`), then redeploy the app: it
  gets the legends under the line charts, every rank of the Barplot,
  with names that can be read on a laptop, and smaller rows in the
  Change (%) tables.
