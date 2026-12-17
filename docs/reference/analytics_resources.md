# Add Google Analytics for the public deployment

Loads the cookie banner shared with the sites of sedzinfo.github.io,
which loads Google Analytics only after the visitor accepts, and the
script shared by the apps that reports the tabs as pages
(`analytics.js`).

## Usage

``` r
analytics_resources()
```

## Value

`tagList` for the head of the page

## Details

As in golemworldbank. The banner is styled with the classes of Bootstrap
5, the Bootstrap of the page.

## Examples

``` r
golemeurostat:::analytics_resources()
#> <script src="https://sedzinfo.github.io/consent.js" defer></script>
#> <script src="https://sedzinfo.github.io/shiny/analytics.js"></script>
```
