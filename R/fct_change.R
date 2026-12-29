##########################################################################################
# ALL VALUES
##########################################################################################
#' @title Get the values of all the indicators
#' @description Returns every value of every indicator of the countries in [get_indicator_catalog()],
#'   for the countries of the app and the EU-27, as saved in the package.
#' @details The values are those of the day `data-raw/build_values.R` wrote them into the
#'   package (the `built` attribute). The Change (%) tab compares all the indicators of a
#'   country between two years, which needs them all at once; the other tabs download the
#'   indicator they show from Eurostat, and so have the latest values.
#' @return data frame with `id` (the indicator), `geo` (the Eurostat code of the country),
#'   `year` and `value`, or `NULL` when the package has no values
#' @export
#' @examples
#' values <- get_all_values()
#' attr(values, "built")
#' head(values)
get_all_values <- function() {
  result <- get_saved_file("values")
  return(result)
}
##########################################################################################
# CHANGE YEARS
##########################################################################################
#' @title Compute the years of the Change (%) tab
#' @description Computes the years of [get_all_values()], latest first, and the two compared at
#'   first.
#' @details The two are the latest year with values for at least half as many indicators as
#'   the year with the most, as the latest years have few, and the year before.
#' @param values data frame of [get_all_values()]
#' @return list: `years`, `from` and `to`
#' @noRd
#' @examples
#' values <- data.frame(
#'   id = c("a", "b", "a", "b", "a"),
#'   geo = "EL",
#'   year = c(2022, 2022, 2023, 2023, 2024),
#'   value = 1
#' )
#' # the latest year has too few indicators, so 2023 and 2022 are compared
#' compute_change_years(values = values)
#' compute_change_years(values = NULL)
compute_change_years <- function(values = get_all_values()) {
  if (is.null(values)) {
    return(list(years = character(0), from = NULL, to = NULL))
  }
  count <- table(values$year)
  full <- as.integer(names(count)[count >= max(count) / 2])
  to <- max(full)
  result <- list(years = as.character(sort(unique(values$year), decreasing = TRUE)), from = as.character(to - 1), to = as.character(to))
  return(result)
}
##########################################################################################
# INDICATOR CHANGE
##########################################################################################
#' @title Compute the indicators that rose or fell between two years
#' @description Compares every indicator a country has a value for in both years, and splits
#'   them into tables of those that increased from `year1` to `year2` and those that
#'   decreased.
#' @details As in golemworldbank, the indicators are in two tables, each sorted by percent
#'   change, the largest first. The percent change is
#' \deqn{\frac{v_2 - v_1}{|v_1|} \times 100}
#' where \eqn{v_1} and \eqn{v_2} are the values of `year1` and `year2`. It is undefined when
#' \eqn{v_1 = 0}, so those indicators are in neither table (they are in `zero_base`), nor are
#' those that did not change.
#'
#' The indicators that are percentages, whose unit is one (such as "% of GDP", "Percentage of
#' total population" or "Percentage point"), or whose name says so when they have no unit
#' (such as "Outward FDI stocks in % of GDP"), are in two tables of their own, by their
#' change in percentage points \eqn{v_2 - v_1}, the largest first, without a percent change:
#' relative to the old percentage, it misleads (a share going from 0.2% to 1% reads as
#' +400%). A change in points needs no starting value other than 0, nor the same sign in both
#' years, so these tables keep those indicators.
#'
#' Rates of change, whose name or unit says "change" or "growth" (such as "Real GDP growth"
#' or "Percentage change on previous period"), are left out unless `include_rates = TRUE`: a
#' percent change of a rate of change means little (a rate going from 0.1 to 1.7 reads as
#' +1,600%).
#' @param country Eurostat code of the country, such as "EL", or "EU27_2020"
#' @param year1,year2 the two years to compare
#' @param include_rates `TRUE` to keep the rates of change
#' @param include_sign_change `TRUE` to keep the indicators, other than the percentages,
#'   whose value changed sign between the two years, whose percent change means little;
#'   either way they are listed in `sign_change`
#' @param values data frame of [get_all_values()]
#' @return list with `increased` and `decreased` (data frames with the columns `Indicator`,
#'   `Unit`, one named after each year with its value, `Change` and `Change %`),
#'   `percentages_increased` and `percentages_decreased` (the same without `Change %`),
#'   `zero_base` and `sign_change` (names of indicators); stops with an error when the
#'   country has no values in either year
#' @export
#' @examples
#' res <- compute_indicator_change(country = "EL", year1 = 2015, year2 = 2024)
#' head(res$increased)
#' head(res$decreased)
#' head(res$percentages_increased)
compute_indicator_change <- function(country, year1, year2, include_rates = FALSE, include_sign_change = FALSE, values = get_all_values()) {
  if (is.null(values)) {
    stop("The package has no values: run data-raw/build_values.R", call. = FALSE)
  }
  values <- values[values$geo == country & values$year %in% as.integer(c(year1, year2)), ]
  if (nrow(values) == 0) {
    stop("No values for ", country, " in ", year1, " or ", year2, call. = FALSE)
  }
  v1 <- values[values$year == as.integer(year1), c("id", "value")]
  v2 <- values[values$year == as.integer(year2), c("id", "value")]
  both <- merge(v1, v2, by = "id", suffixes = c("_1", "_2"))
  both$id <- as.character(both$id)
  info <- get_indicator_catalog()[match(both$id, get_indicator_catalog()$id), ]
  both$name <- info$name
  both$unit <- info$unit
  if (!include_rates) {
    both <- both[!grepl("\\b(change|growth)\\b", paste(both$name, both$unit), ignore.case = TRUE, perl = TRUE), ]
  }
  # the change of a percentage, in percentage points, needs no starting value other than 0, nor the
  # same sign in the two years
  both$percent <- is_percentage(unit = both$unit, name = both$name)
  zero_base <- both$name[!both$percent & both$value_1 == 0]
  both <- both[both$percent | both$value_1 != 0, ]
  flipped <- !both$percent & sign(both$value_1) != sign(both$value_2) & both$value_2 != 0
  sign_change <- both$name[flipped]
  if (!include_sign_change) both <- both[!flipped, ]
  both$change <- both$value_2 - both$value_1
  both$pct <- both$change / abs(both$value_1) * 100
  as_table <- function(x, pct = TRUE) {
    out <- data.frame(x$name, x$unit, x$value_1, x$value_2, x$change, check.names = FALSE, stringsAsFactors = FALSE)
    names(out) <- c("Indicator", "Unit", as.character(year1), as.character(year2), "Change")
    if (pct) out$`Change %` <- round(x$pct, 2)
    row.names(out) <- NULL
    out
  }
  others <- both[!both$percent, ]
  percentages <- both[both$percent, ]
  increased <- others[others$change > 0, ]
  decreased <- others[others$change < 0, ]
  rose <- percentages[percentages$change > 0, ]
  fell <- percentages[percentages$change < 0, ]
  result <- list(
    increased = as_table(x = increased[order(-increased$pct), ]),
    decreased = as_table(x = decreased[order(decreased$pct), ]),
    percentages_increased = as_table(x = rose[order(-rose$change), ], pct = FALSE),
    percentages_decreased = as_table(x = fell[order(fell$change), ], pct = FALSE),
    zero_base = zero_base,
    sign_change = sign_change
  )
  return(result)
}
##########################################################################################
# IS PERCENTAGE
##########################################################################################
#' @title Check whether an indicator is a percentage
#' @description Checks the unit of an indicator, such as "% of GDP", "Percentage of total
#'   population", "Percentage point" or "Percentual share of total current health expenditure
#'   (CHE)", but not "Per 1,000 inhabitants" or "Index, EU-27 = 100".
#' @details Without a unit, as some of Eurostat's main tables have, it checks the name
#'   instead, such as "Outward FDI stocks in % of GDP".
#' @param unit,name units and names of indicators, from [get_indicator_catalog()]
#' @return logical vector
#' @noRd
#' @examples
#' is_percentage(unit = c("% of GDP", "Per 1,000 inhabitants", ""), name = c("a", "b", "Stocks in % of GDP"))
is_percentage <- function(unit, name = "") {
  result <- grepl("%|percent", ifelse(nzchar(unit), unit, name), ignore.case = TRUE)
  return(result)
}
##########################################################################################
# RENDER A TABLE OF THE INDICATORS THAT CHANGED
##########################################################################################
#' @title Render a table of the indicators that changed
#' @description Renders one table of [compute_indicator_change()] as a DataTable.
#' @details As in golemworldbank: the values of the two years and the change to 3 significant
#'   digits (6.02M, 1.42B, 0.0752), while sorting still uses the full numbers, and the
#'   percent change with one decimal, in bold green for an increase and red for a decrease,
#'   on one long page with compact rows. A table of the percentages, without a percent change,
#'   has its change in percentage points in bold green and red instead.
#' @param tab one of the data frames of [compute_indicator_change()], such as `increased` or
#'   `percentages_decreased`
#' @return DT table
#' @importFrom DT JS datatable formatRound formatStyle styleInterval
#' @export
#' @examples
#' changes <- compute_indicator_change(
#'   country = "EL",
#'   year1 = 2015,
#'   year2 = 2024
#' )
#' render_change_table(tab = changes$increased)
render_change_table <- function(tab) {
  # display-only formatting: the cells keep their numbers, so sorting is numeric
  compact <- DT::JS(
    "function(data, type) {",
    "  if (type !== 'display' || data === null) return data;",
    "  return new Intl.NumberFormat('en', {notation: 'compact', maximumSignificantDigits: 3}).format(data);",
    "}"
  )
  result <- DT::datatable(tab,
    rownames = FALSE,
    # compact rows by their padding, in DT's own style and (table-sm) in that of Bootstrap 5, which the
    # app uses: a smaller line height would run the lines of a long name into each other
    class = "display compact table-sm",
    options = list(
      paging = FALSE,
      columnDefs = list(list(targets = 2:4, render = compact, className = "dt-right"))
    )
  )
  # the measure the table is sorted by: the percent change, or the change of the percentages
  measure <- if ("Change %" %in% names(tab)) "Change %" else "Change"
  if (measure == "Change %") result <- DT::formatRound(result, "Change %", digits = 1)
  result <- DT::formatStyle(result, measure, color = DT::styleInterval(0, c("#B3261E", "#1E7B34")), fontWeight = "bold")
  return(result)
}
