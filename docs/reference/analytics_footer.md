# Build the footer with the links of the cookie banner

Builds a footer whose "Cookie settings" link opens the banner again, so
that visitors can change their choice at any time, as the privacy note
promises.

## Usage

``` r
analytics_footer()
```

## Value

`div` for the bottom of the page

## Details

The "Privacy" link opens that note. The links are centered in small text
by the layout shared with golemworldbank (`shared_layout()`).

## Examples

``` r
golemeurostat:::analytics_footer()
#> <div class="analytics-footer">
#>   <a href="#cookie-settings">Cookie settings</a>
#>    &middot; 
#>   <a href="https://sedzinfo.github.io/privacy.html">Privacy</a>
#> </div>
```
