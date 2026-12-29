# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- `config::get()`, `DT::dataTableOutput()` and `DT::renderDataTable()` are called with `pkg::` but
  are not in `@importFrom`: importing `get` would hide `base::get()`, and the two DT functions
  clash with shiny's, which the package imports whole.
- The functions of `data-raw/build_indicators.R` and `data-raw/build_values.R` were not brought in
  line with the rules (they are scripts that are not part of the package).

## Charts and tables

- **Legends over the lines**: the legend of `plot_country_comp()` and `plot_indicator_comp()`
  (`y = 1` with no `yanchor`, `R/fct_plots.R`, lines 186 and 251) sits inside the plot. On a
  1366x768 laptop it hides Greece's peak of 2013, in both charts as the tabs open. golemworldbank
  puts it under the chart, with `y = 0, yanchor = "bottom", yref = "container"`. Correct the
  comment on line 184 with it: it still says that golemworldbank has its legend at the top of the
  plot.
- **Barplot on a laptop** (`plot_bar()`, `R/fct_plots.R`, lines 398 and 407): with 30 countries at
  1366x768, the ranks are 20 px high and 12 px apart, so they run into each other, and plotly
  shrinks the names inside the bars to a height of 4 px.
- **Notes over the legend on a phone**: upright, `layout.js` (sedzinfo.github.io) puts the legend
  above the plot, where two charts have a note: the pyramid "Left out, as Eurostat's figures ..."
  (`R/fct_plots.R`, line 290), which is also cut off at the right, and the Scatterplot
  "Correlation r = ..." (line 763). Sideways, the pyramid's note runs under the toolbar.
- **Rows of the Change (%) tables** (`render_change_table()`, `R/fct_change.R`, line 200): the class
  `compact` does nothing on Bootstrap 5, so a row of one line is 40 px high. With `table-sm` added,
  as in golemworldbank, it is 32 px. Correct the help on lines 174-176 with it: golemworldbank no
  longer has a line height of 80%.
