# Package index

## App

- [`run_app()`](https://sedzinfo.github.io/golemeurostat/reference/run_app.md)
  : Run the Eurostat Indicators Explorer

## Data

The catalog of indicators and countries, downloading an indicator from
Eurostat for the countries or the regions, or the population of a
country by age and sex, checking the catalog against Eurostat, and the
values of all the indicators that the Change (%) tab compares; the
values of an indicator of the countries or the regions, or the
population of a country by age and sex, as saved in the package, without
internet, which the examples of the charts use

- [`get_all_values()`](https://sedzinfo.github.io/golemeurostat/reference/get_all_values.md)
  : Get the values of all the indicators
- [`check_indicators()`](https://sedzinfo.github.io/golemeurostat/reference/check_indicators.md)
  : Check the catalog against Eurostat
- [`get_countries()`](https://sedzinfo.github.io/golemeurostat/reference/get_countries.md)
  : Get the countries of the app
- [`get_indicator()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator.md)
  : Get an indicator for the countries
- [`get_pyramid()`](https://sedzinfo.github.io/golemeurostat/reference/get_pyramid.md)
  : Get the population of a country by age group and sex
- [`get_regional()`](https://sedzinfo.github.io/golemeurostat/reference/get_regional.md)
  : Get an indicator for the regions
- [`compute_indicator_change()`](https://sedzinfo.github.io/golemeurostat/reference/compute_indicator_change.md)
  : Compute the indicators that rose or fell between two years
- [`get_indicator_catalog()`](https://sedzinfo.github.io/golemeurostat/reference/get_indicator_catalog.md)
  : Get the indicators of the app
- [`get_saved_indicator()`](https://sedzinfo.github.io/golemeurostat/reference/get_saved_indicator.md)
  : Get an indicator for the countries, as saved in the package
- [`get_saved_pyramid()`](https://sedzinfo.github.io/golemeurostat/reference/get_saved_pyramid.md)
  : Get the population of a country by age group and sex, as saved in
  the package
- [`get_saved_regional()`](https://sedzinfo.github.io/golemeurostat/reference/get_saved_regional.md)
  : Get an indicator for the regions, as saved in the package

## Plot

The plotly charts of the tabs: country and indicator comparisons,
population pyramid, ranked bars, maps of the countries and of the
regions, scatter plot

- [`plot_bar()`](https://sedzinfo.github.io/golemeurostat/reference/plot_bar.md)
  : Plot ranked bars of an indicator
- [`plot_country_comp()`](https://sedzinfo.github.io/golemeurostat/reference/plot_country_comp.md)
  : Plot an indicator for several countries
- [`plot_indicator_comp()`](https://sedzinfo.github.io/golemeurostat/reference/plot_indicator_comp.md)
  : Plot several indicators for one country
- [`plot_map()`](https://sedzinfo.github.io/golemeurostat/reference/plot_map.md)
  : Plot a map of the countries
- [`plot_pyramid()`](https://sedzinfo.github.io/golemeurostat/reference/plot_pyramid.md)
  : Plot a population pyramid
- [`plot_regions()`](https://sedzinfo.github.io/golemeurostat/reference/plot_regions.md)
  : Plot a map of the regions
- [`plot_scatter()`](https://sedzinfo.github.io/golemeurostat/reference/plot_scatter.md)
  : Plot two indicators against each other

## Render

The tables of the Change (%) and Indicators tabs

- [`render_change_table()`](https://sedzinfo.github.io/golemeurostat/reference/render_change_table.md)
  : Render a table of the indicators that changed
- [`render_index_table()`](https://sedzinfo.github.io/golemeurostat/reference/render_index_table.md)
  : Render the table of the indicators

## UI

Internal functions not meant to run independently

- [`mod_about_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_about_ui.md)
  : Build the About tab
- [`mod_bar_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_bar_ui.md)
  : Build the Barplot tab
- [`mod_change_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_change_ui.md)
  : Build the Change (%) tab
- [`mod_country_comp_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_country_comp_ui.md)
  : Build the Country Comparison tab
- [`mod_index_table_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_index_table_ui.md)
  : Build the Indicators tab
- [`mod_indicator_comp_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_indicator_comp_ui.md)
  : Build the Indicator Comparison tab
- [`mod_map_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_map_ui.md)
  : Build the Map tab
- [`mod_pyramid_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_pyramid_ui.md)
  : Build the Pyramid tab
- [`mod_regions_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_regions_ui.md)
  : Build the Regions tab
- [`mod_scatter_ui()`](https://sedzinfo.github.io/golemeurostat/reference/mod_scatter_ui.md)
  : Build the Scatterplot tab

## Server

Internal functions not meant to run independently

- [`mod_bar_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_bar_server.md)
  : Run the Barplot tab
- [`mod_change_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_change_server.md)
  : Run the Change (%) tab
- [`mod_country_comp_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_country_comp_server.md)
  : Run the Country Comparison tab
- [`mod_index_table_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_index_table_server.md)
  : Run the Indicators tab
- [`mod_indicator_comp_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_indicator_comp_server.md)
  : Run the Indicator Comparison tab
- [`mod_map_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_map_server.md)
  : Run the Map tab
- [`mod_pyramid_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_pyramid_server.md)
  : Run the Pyramid tab
- [`mod_regions_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_regions_server.md)
  : Run the Regions tab
- [`mod_scatter_server()`](https://sedzinfo.github.io/golemeurostat/reference/mod_scatter_server.md)
  : Run the Scatterplot tab
