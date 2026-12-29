##########################################################################################
# CHART TITLE
##########################################################################################
#' @title Generate a chart title
#' @description Generates the title at the top of a chart, wrapping a long one, such as the names
#'   of the indicators of Eurostat's main tables, on several lines.
#' @details The first line is where plotly puts a title of one line, in the middle of the top
#'   margin; the others go under it, and the chart and its legend lower down by as much.
#' @param text the title
#' @param top the top margin of the chart with a title of one line
#' @param width the most characters on a line
#' @return list: `title`, for the layout, and `top`, the top margin
#' @noRd
#' @examples
#' title <- generate_chart_title(text = "A long title of an indicator of the main tables of Eurostat, on two lines", top = 100)
#' title$top
#' title$title$text
generate_chart_title <- function(text, top, width = 70) {
  lines <- strwrap(text, width)
  # plotly writes a title 1.4 times the size of the font of the chart, and 1.3 times that
  # from one line to the next
  extra <- ceiling(1.3 * 1.4 * font_style$size) * (length(lines) - 1)
  result <- list(
    # anchored at the bottom, plotly puts the first line of a title at the anchor and the others
    # under it (anchored at the top, it moves a title of several lines up, out of the chart)
    title = list(text = paste(lines, collapse = "<br>"), yref = "paper", y = 1, yanchor = "bottom", pad = list(b = top / 2 + extra)),
    top = top + extra
  )
  return(result)
}
##########################################################################################
# WITH UNIT
##########################################################################################
#' @title Generate the label of an indicator with its unit
#' @description Generates the label of an indicator, such as "Unemployment rate (% of the labour force)", or
#'   its name alone for the indicators of Eurostat's main tables that have no unit.
#' @param info the row of the indicator in [get_indicator_catalog()]
#' @return text
#' @noRd
#' @examples
#' generate_indicator_label(info = get_indicator_info(id = "unemployment"))
generate_indicator_label <- function(info) {
  result <- if (nzchar(info$unit)) paste0(info$name, " (", info$unit, ")") else info$name
  return(result)
}
##########################################################################################
# AXIS TITLE
##########################################################################################
#' @title Generate the title of an axis
#' @description Generates the title of an axis from the name of an indicator with its unit.
#' @details A long one, such as the names of Eurostat's main tables, is in a smaller font on
#'   lines of at most `width` characters, which would otherwise run past the end of the axis.
#' @param info the row of the indicator in [get_indicator_catalog()]
#' @param width the most characters on a line
#' @return list for the `title` of a plotly axis
#' @noRd
#' @examples
#' info <- get_indicator_info(id = "unemployment")
#' generate_axis_title(info = info, width = 80)
#' # a long title is wrapped
#' generate_axis_title(info = info, width = 20)
generate_axis_title <- function(info, width) {
  text <- generate_indicator_label(info)
  if (nchar(text) <= width) {
    return(list(text = text))
  }
  result <- list(text = paste(strwrap(text, width), collapse = "<br>"), font = list(size = 14))
  return(result)
}
##########################################################################################
# LABEL FRAMES
##########################################################################################
#' @title Label the frames of an animated chart
#' @description Sets the one annotation of a chart with frames to the label of each frame,
#'   and keeps it right while the animation plays.
#' @details Plotly does not redraw the annotations of the frames, so the label is also
#'   changed in the browser at each frame.
#' @param p plotly object with frames, built with [plotly::plotly_build()]
#' @param labels text of each frame, named by the name of the frame
#' @param annotation the annotation, without its `text`
#' @return plotly object
#' @importFrom htmlwidgets onRender
#' @noRd
#' @examples
#' p <- plotly::plot_ly(
#'   data = data.frame(x = 1:2, y = 1:2, year = c(2023, 2024)),
#'   x = ~x, y = ~y, frame = ~year, type = "scatter", mode = "markers"
#' )
#' p <- plotly::plotly_build(p = p)
#' labels <- c("2023" = "first", "2024" = "second")
#' label_frames(p = p, labels = labels, annotation = list(x = 0.5, y = 0.5, showarrow = FALSE))
label_frames <- function(p, labels, annotation) {
  annotate <- function(name) list(c(list(text = unname(labels[name])), annotation))
  # not from the frames: plotly makes none for a single year
  p$x$layout$annotations <- annotate(name = names(labels)[1])
  for (k in seq_along(p$x$frames)) {
    p$x$frames[[k]]$layout <- list(annotations = annotate(name = p$x$frames[[k]]$name))
  }
  result <- htmlwidgets::onRender(p, "function(el, x, labels) {
    el.on('plotly_animatingframe', function(e) {
      var text = el.querySelector('.annotation-text');
      if (text && labels[e.name] !== undefined) text.textContent = labels[e.name];
    });
  }", data = as.list(labels))
  return(result)
}
##########################################################################################
# YEAR SLIDER
##########################################################################################
#' @title Make the year slider of an animated chart jump to the year
#' @description Labels the slider "Year: 2024", as in golemworldbank, rather than with the
#'   name of the column of the frames, and makes dragging it jump straight to each year.
#' @details A chart of one year has no slider, and has its Pause and Stop buttons taken off, as
#'   it has nothing to play. Plotly gives the steps of the slider the options of Play (frames
#'   of up to a second, played one after the other), so a drag across 30 years queued 30
#'   frames and the chart lagged until they had all played. Play keeps its own speed.
#' @param p plotly object with frames
#' @return plotly object, built
#' @importFrom plotly animation_slider plotly_build
#' @noRd
#' @examples
#' p <- plotly::plot_ly(
#'   data = data.frame(x = 1:2, y = 1:2, year = c(2023, 2024)),
#'   x = ~x, y = ~y, frame = ~year, type = "scatter", mode = "markers"
#' )
#' jump_slider(p = p)
jump_slider <- function(p) {
  p <- plotly::plotly_build(p)
  if (length(p$x$layout$sliders) == 0) {
    p$x$layout$updatemenus <- NULL
    return(p)
  }
  p <- plotly::animation_slider(p, currentvalue = list(prefix = "Year: "))
  p$x$layout$sliders[[1]]$steps <- lapply(p$x$layout$sliders[[1]]$steps, function(step) {
    redraw <- step$args[[2]]$frame$redraw
    step$args[[2]] <- list(
      mode = "immediate",
      frame = list(duration = 0, redraw = if (is.null(redraw)) TRUE else redraw),
      transition = list(duration = 0)
    )
    step
  })
  return(p)
}
##########################################################################################
# PLOT AN INDICATOR FOR SEVERAL COUNTRIES
##########################################################################################
#' @title Plot an indicator for several countries
#' @description Plots a line chart of an indicator, one line per country, and the EU-27
#'   average as a dashed gray line, for comparison.
#' @details Titled "Indicator: " and its name, as in golemworldbank. The legend is under the
#'   chart, where it covers no line.
#' @param data data frame from [get_indicator()]
#' @param countries Eurostat codes of the countries, such as `c("EL", "BG")`
#' @param indicator the `id` of the indicator in [get_indicator_catalog()], for the title and the unit
#' @return plotly object
#' @importFrom plotly %>% add_trace config layout plot_ly
#' @export
#' @examples
#' plot_country_comp(
#'   data = get_saved_indicator(id = "unemployment"), countries = c("EL", "BG"),
#'   indicator = "unemployment"
#' )
plot_country_comp <- function(data, countries, indicator) {
  info <- get_indicator_info(id = indicator)
  hover <- function(d) paste0(d$country, "<br>", d$year, ": ", format_value(n = d$value), " ", info$unit)
  picked <- data[data$geo %in% countries, ]
  average <- data[data$geo == eu_average, ]
  p <- plotly::plot_ly()
  if (nrow(picked) > 0) {
    p <- plotly::add_trace(p,
      x = picked$year, y = picked$value, color = picked$country,
      type = "scatter", mode = "lines+markers", text = hover(picked), hoverinfo = "text"
    )
  }
  if (nrow(average) > 0) {
    p <- plotly::add_trace(p,
      x = average$year, y = average$value, name = "EU-27",
      type = "scatter", mode = "lines", line = list(color = "gray", dash = "dash", width = 2),
      text = hover(average), hoverinfo = "text"
    )
  }
  heading <- generate_chart_title(text = paste("Indicator:", info$name), top = 100)
  result <- p %>%
    plotly::layout(
      title = heading$title,
      margin = list(l = 50, r = 50, b = 0, t = heading$top, pad = 0),
      # as in golemworldbank: under the chart, where plotly makes room for all its rows; in the plot it
      # covers the lines
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      xaxis = list(title = "", tickangle = -90),
      # with a standoff, plotly puts the title of the axis beside its tick labels and widens the
      # margin for it, though about 12px short of a title in this font, which it then keeps at the
      # left edge of the chart, 8px from the labels; without one, at a set distance, and over wide
      # labels (100)
      yaxis = list(title = list(text = info$unit, standoff = 20), automargin = TRUE),
      font = font_style
    ) %>%
    plotly::config(responsive = TRUE)
  return(result)
}
##########################################################################################
# PLOT SEVERAL INDICATORS FOR ONE COUNTRY
##########################################################################################
#' @title Plot several indicators for one country
#' @description Plots a line chart of several indicators of one country, one line per
#'   indicator, in the colors of the Country Comparison, named with its unit in the legend,
#'   under the chart.
#' @details As in golemworldbank. The axis takes the unit when all the indicators share it.
#'   An indicator without values for the country is left out.
#' @param data data frames from [get_indicator()], one per indicator, named by its `id`
#' @param country Eurostat code of the country, such as "EL", or "EU27_2020"
#' @param indicators the `id`s of the indicators in [get_indicator_catalog()]
#' @return plotly object, or `NULL` when none of the indicators has values for the country
#' @importFrom plotly %>% config layout plot_ly
#' @export
#' @examples
#' data <- list(
#'   unemployment = get_saved_indicator(id = "unemployment"),
#'   youth_unemployment = get_saved_indicator(id = "youth_unemployment")
#' )
#' plot_indicator_comp(data = data, country = "EL", indicators = names(data))
plot_indicator_comp <- function(data, country, indicators) {
  lines <- list()
  units <- character(0)
  for (id in indicators) {
    info <- get_indicator_info(id = id)
    d <- data[[id]]
    d <- d[d$geo == country, ]
    if (nrow(d) == 0) next
    units <- c(units, info$unit)
    lines[[id]] <- data.frame(
      year = d$year,
      value = d$value,
      name = paste(strwrap(generate_indicator_label(info = info), 80), collapse = "<br>"),
      hover = paste0(info$name, "<br>", d$year, ": ", format_value(n = d$value), " ", info$unit)
    )
  }
  if (length(lines) == 0) {
    return(NULL)
  }
  long <- do.call(rbind, lines)
  long <- long[order(long$year), ]
  # the lines in the order of the indicators, colored by plotly as the countries are, and as the
  # indicators of golemworldbank
  long$name <- factor(long$name, levels = unique(vapply(lines, function(l) l$name[1], "")))
  result <- plotly::plot_ly(long,
    x = ~year, y = ~value, color = ~name,
    type = "scatter", mode = "lines+markers", text = ~hover, hoverinfo = "text"
  ) %>%
    plotly::layout(
      title = paste("Country:", get_countries()$name[match(country, get_countries()$code)]),
      margin = list(l = 50, r = 50, b = 0, t = 100, pad = 0),
      # under the chart, as in plot_country_comp(), and smaller than the chart's font, as the names of
      # Eurostat's indicators are long
      legend = list(
        orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container",
        font = list(size = 14)
      ),
      xaxis = list(title = "", tickangle = -90),
      # beside the tick labels, as in the Country Comparison
      yaxis = list(title = list(text = if (length(unique(units)) == 1) units[1] else "", standoff = 20), automargin = TRUE),
      showlegend = TRUE,
      font = font_style
    ) %>%
    plotly::config(responsive = TRUE)
  return(result)
}
##########################################################################################
# PLOT PYRAMID
##########################################################################################
#' @title Plot a population pyramid
#' @description Plots the share of each five-year age group in the male population, to the
#'   left, and in the female population, to the right, animated over the years.
#' @details As in golemworldbank. The share is
#' \deqn{\frac{n_{ast}}{\sum_a n_{ast}} \times 100}
#' for age group \eqn{a}, sex \eqn{s} and year \eqn{t}, where \eqn{n_{ast}} is the
#' population. The male values are drawn negative, so that the two sexes stand back to back,
#' but the labels on the bars and the axis show them positive. The axis stays the same for
#' all the years. The years whose figures jump back and forth from one year to the next, as
#' Eurostat's for Greece from 1961 to 1969 do, are left out, and named at the top of the
#' chart.
#' @param data data frame from [get_pyramid()]
#' @param country Eurostat code of the country, for the title ("Country: " and its name, as
#'   in golemworldbank)
#' @return plotly object
#' @importFrom plotly %>% animation_opts config layout plot_ly
#' @export
#' @examples
#' plot_pyramid(data = get_saved_pyramid(country = "EL"), country = "EL")
plot_pyramid <- function(data, country) {
  # the years whose figures jump back and forth, as Greece's of the 1960s, are left out, and named
  left_out <- compute_jumping_years(data = data)
  data <- data[!data$year %in% left_out, ]
  note <- if (length(left_out) > 0) {
    list(list(
      text = paste("Left out, as Eurostat's figures for them jump back and forth:", paste(left_out, collapse = ", ")),
      xref = "paper", yref = "paper", x = 0, y = 1, xanchor = "left", yanchor = "bottom",
      showarrow = FALSE, font = list(size = 14)
    ))
  }
  data <- data[order(data$year, data$sex, data$age), ]
  data$shown <- round(data$value, 2)
  data$x <- ifelse(data$sex == "Male", -data$shown, data$shown)
  # room for the labels at the end of the longest bars
  widest <- 1.25 * max(data$shown)
  # at most six ticks a side, which leaves them level, where one for each percent stood on end
  step <- c(1, 2, 5, 10, 20, 50)[which(widest / c(1, 2, 5, 10, 20, 50) <= 6)[1]]
  ticks <- seq(-floor(widest / step), floor(widest / step)) * step
  data$year <- factor(data$year)
  p <- plotly::plot_ly(data,
    x = ~x,
    y = ~age,
    color = ~sex,
    ids = ~age,
    frame = ~year,
    type = "bar",
    orientation = "h",
    text = ~shown,
    textposition = "outside",
    hovertext = ~ paste0(sex, ", ", age, ": ", shown, "% of the ", tolower(sex), " population"),
    hoverinfo = "text"
  ) %>%
    plotly::layout(
      bargap = 0.1,
      barmode = "overlay",
      title = paste("Country:", get_countries()$name[match(country, get_countries()$code)]),
      margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
      yaxis = list(title = list(text = "Age group", standoff = 10), automargin = TRUE),
      xaxis = list(
        title = list(text = "% of the male and of the female population", standoff = 3),
        range = c(-widest, widest),
        tickmode = "array",
        tickvals = ticks,
        ticktext = paste0(abs(ticks), "%")
      ),
      annotations = note,
      font = font_style
    ) %>%
    plotly::animation_opts(frame = 100, transition = 100, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(data$year)[1])) %>%
    jump_slider() %>%
    plotly::config(responsive = TRUE) %>%
    keep_legend_clicks()
  # returned visibly, so that the example and the console draw it
  return(p)
}
##########################################################################################
# PLOT RANKED BARS OF AN INDICATOR
##########################################################################################
#' @title Plot ranked bars of an indicator
#' @description Plots one bar per country, the largest at the top, re-ranked each year as the
#'   animation plays, and the picked country in red.
#' @details A country's gaps between its first and last year are filled in a straight line,
#'   so that it does not drop out of the race for a year: for a year \eqn{t} between the
#'   years \eqn{t_0} and \eqn{t_1} that have values \eqn{v_0} and \eqn{v_1},
#' \deqn{v_t = v_0 + \frac{t - t_0}{t_1 - t_0} (v_1 - v_0)}
#' As in golemworldbank, only the `top_n` largest are shown each year, and the year is
#' printed large and gray in the bottom right corner. The ranks and the names of the countries
#' are as large as the bars allow in the window, and the names are inside the bars that are long
#' and thick enough for them, and beyond the ends of the others.
#' @inheritParams plot_country_comp
#' @param country Eurostat code of the country to draw in red
#' @param top_n how many countries to show each year, the largest; all of them by default
#' @return plotly object
#' @importFrom plotly %>% animation_opts config layout plot_ly
#' @importFrom stats approx ave setNames
#' @export
#' @examples
#' plot_bar(
#'   data = get_saved_indicator(id = "unemployment"),
#'   indicator = "unemployment",
#'   country = "EL",
#'   top_n = 10
#' )
plot_bar <- function(data, indicator, country = NULL, top_n = Inf) {
  info <- get_indicator_info(id = indicator)
  heading <- generate_chart_title(text = info$name, top = 100)
  data <- data[data$geo != eu_average, ]
  years <- sort(unique(data$year))
  data <- do.call(rbind, lapply(split(data, data$geo), function(d) {
    d <- d[order(d$year), ]
    span <- years[years >= min(d$year) & years <= max(d$year)]
    value <- if (nrow(d) < 2) d$value else stats::approx(d$year, d$value, xout = span)$y
    filled <- data.frame(geo = d$geo[1], country = d$country[1], year = span, value = value)
    return(filled)
  }))
  data <- data[order(data$year, -data$value), ]
  data$rank <- stats::ave(data$value, data$year, FUN = seq_along)
  data <- data[data$rank <= top_n, ]
  data$label <- paste0(data$country, "  ", format_value(n = data$value))
  data$color <- ifelse(data$geo %in% country, "#d62728", "#1f77b4")
  data$year <- factor(data$year)
  # the axis starts at 0: plotly fixes the axis of an animation at the span of the values, which
  # cut off the start of every bar when the values are close (such as 17.6 to 21.7), so that the
  # bars were out of proportion and the names inside them ran over the ranks. With values on both
  # sides of 0, the shorter side is at least a fifth of the longer one, for the names beyond its bars
  span <- range(0, data$value, na.rm = TRUE)
  pad <- 0.05 * diff(span)
  xrange <- if (pad > 0) {
    c(
      if (span[1] < 0) min(span[1] - pad, -0.2 * span[2]) else 0,
      if (span[2] > 0) max(span[2] + pad, -0.2 * span[1]) else 0
    )
  }
  p <- plotly::plot_ly(data,
    x = ~value,
    y = ~rank,
    frame = ~year,
    ids = ~geo,
    type = "bar",
    orientation = "h",
    marker = list(color = ~color),
    text = ~label,
    # the size and the place that fit_names() gives the names: plotly shrinks them in thin bars
    textposition = "auto",
    constraintext = "none",
    cliponaxis = FALSE,
    hovertext = ~ paste0("Rank ", rank, "<br>", country, ": ", format_value(n = value), " ", info$unit),
    hoverinfo = "text"
  ) %>%
    plotly::layout(
      # as in the pyramid: thicker bars, for their names
      bargap = 0.1,
      title = heading$title,
      margin = list(l = 50, r = 50, b = 100, t = heading$top, pad = 0),
      # rank 1 at the top; the names are on the bars. The axis has room for the year with the most
      # countries: plotly fits an automatic one to the first year, and cut off the ranks after its last
      yaxis = list(title = "", range = c(max(data$rank) + 0.5, 0.5), dtick = 1, zeroline = FALSE),
      xaxis = list(title = info$unit, showticklabels = FALSE, zeroline = TRUE, showgrid = FALSE, range = xrange),
      font = font_style,
      showlegend = FALSE
    ) %>%
    plotly::animation_opts(frame = 1000, transition = 0, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(data$year)[1])) %>%
    jump_slider() %>%
    plotly::config(responsive = TRUE)
  # the year, big and gray in the bottom right corner, where the bars are shortest, as large
  # as in golemworldbank
  result <- label_frames(p = p, labels = stats::setNames(levels(data$year), levels(data$year)), annotation = list(
    xref = "paper", yref = "paper", x = 1, y = 0, xanchor = "right", yanchor = "bottom",
    showarrow = FALSE, font = list(size = 480, color = "rgba(128,128,128,0.35)")
  )) %>%
    fit_year() %>%
    fit_names()
  return(result)
}
##########################################################################################
# FIT THE YEAR OF THE BAR RACE IN ITS PLOT
##########################################################################################
#' @title Fit the year of the bar race in its plot
#' @description Sizes the year of the bar race, 480px as in golemworldbank when the plot has
#'   room for it, and smaller in a smaller window.
#' @details The size of the font is
#' \deqn{\max(12, \min(480, 0.8 h, (w - 150) / 2.55))}
#' pixels, where \eqn{w} is the width and \eqn{h} the height of the plot. The year would
#' otherwise rise behind the title, or, as it is up to 2.55 times as wide as its font size,
#' cover the names of the shortest bars, in the 150 pixels at the left. It is fitted again when
#' the window, and so the plot, changes size.
#' @param p plotly object of [plot_bar()], with the year as its first annotation, in the
#'   chart and in each frame
#' @return plotly object
#' @importFrom htmlwidgets onRender
#' @noRd
#' @examples
#' fit_year(p = plotly::plot_ly(x = 1:2, y = 1:2, type = "scatter", mode = "markers"))
fit_year <- function(p) {
  result <- htmlwidgets::onRender(p, "function(el) {
    function fit() {
      var size = el._fullLayout && el._fullLayout._size, year = el.layout.annotations && el.layout.annotations[0];
      if (!size || !year) return;
      var font = Math.round(Math.max(12, Math.min(480, 0.8 * size.h, (size.w - 150) / 2.55)));
      if (Math.abs(year.font.size - font) < 2) return;
      // the frames carry the year too, and would put back its size
      (el._transitionData._frames || []).forEach(function(f) {
        if (f.layout && f.layout.annotations) f.layout.annotations[0].font.size = font;
      });
      Plotly.relayout(el, {'annotations[0].font.size': font});
    }
    el.on('plotly_afterplot', fit);
    fit();
  }")
  return(result)
}
##########################################################################################
# FIT THE NAMES AND RANKS OF THE BAR RACE TO ITS BARS
##########################################################################################
#' @title Fit the names and ranks of the bar race to its bars
#' @description Sizes the names and the ranks of the bar race by the height of its bars, in the
#'   browser, so that they can be read in a window of any size.
#' @details The size of the font is
#' \deqn{\min(s, \max(0.7 h, \min(10, h)))}
#' pixels, where \eqn{h} is the distance from one bar to the next, or from one rank on the axis
#' to the next, and \eqn{s} the size of the font of the chart: 70% of the distance fits in a bar
#' with the tails of its letters, and thin bars get 10 pixels, or as many as there are to the
#' next one. The names are inside the bars that are long enough for the longest of them, and
#' beyond the ends of the others, so that they change place once from the longest bar to the
#' shortest, not from one bar to the next. A name is hard to read in a thin bar, so there it is
#' inside only when it has no room beyond the end. All are fitted again when the window, and so
#' the bars, change size.
#' @param p plotly object of [plot_bar()], with the names as the `text` of the bars, in the
#'   chart and in each frame
#' @return plotly object
#' @importFrom htmlwidgets onRender
#' @noRd
#' @examples
#' p <- plotly::plot_ly(
#'   x = c(3, 2), y = c(1, 2), text = c("Greece", "Bulgaria"), type = "bar", orientation = "h"
#' )
#' fit_names(p = p)
fit_names <- function(p) {
  result <- htmlwidgets::onRender(p, "function(el) {
    var canvas = document.createElement('canvas').getContext('2d'), fitted;
    // the size of texts one under the other, so many pixels apart
    function fontFor(apart) {
      return Math.round(Math.min(el._fullLayout.font.size, Math.max(0.7 * apart, Math.min(10, apart))));
    }
    el.on('plotly_afterplot', function() {
      // plotly hides the names that zooming puts out of sight, but would then measure them as empty and
      // leave them out for good; without them it makes them anew
      el.querySelectorAll('.bartext[display=none]').forEach(function(name) { name.remove(); });
      var full = el._fullLayout, size = full._size, x = full.xaxis.range, y = full.yaxis.range;
      var now = [Math.round(size.w), Math.round(size.h)].concat(x, y).join();
      if (now === fitted) return;
      fitted = now;
      var bar = size.h / Math.abs(y[1] - y[0]), unit = size.w / (x[1] - x[0]);
      var names = fontFor(bar), ranks = fontFor(bar * full.yaxis.dtick), thin = 0.7 * bar < 10;
      // where the bars start in sight: 0, or the end of an axis zoomed in
      var start = Math.max(x[0], Math.min(x[1], 0));
      // the frames carry the places of the names too, and would put back plotly's
      var traces = el.data.slice(), longest = 0;
      (el._transitionData._frames || []).forEach(function(f) { traces = traces.concat(f.data); });
      canvas.font = names + 'px ' + full.font.family;
      traces.forEach(function(trace) {
        [].concat(trace.text).forEach(function(name) { longest = Math.max(longest, canvas.measureText(name).width + 8); });
      });
      traces.forEach(function(trace) {
        // changed in place: the frames that Play has put in its queue share this array
        if (!Array.isArray(trace.textposition)) trace.textposition = [];
        trace.x.forEach(function(value, i) {
          var beyond = (value < 0 ? value - x[0] : x[1] - value) * unit;
          trace.textposition[i] = Math.abs(value - start) * unit > longest && !(thin && beyond > longest) ? 'inside' : 'outside';
        });
      });
      Plotly.update(el, {'textfont.size': names}, {'yaxis.tickfont.size': ranks});
    });
  }")
  return(result)
}
##########################################################################################
# MAP COLORS
##########################################################################################
#' @title Colors of the maps
#' @description golemworldbank's: red for the lowest value, white half way, and dark blue for
#'   the highest, in 1000 steps.
#' @importFrom grDevices colorRampPalette
#' @noRd
#' @examples
#' length(map_colors)
#' map_colors[c(1, 500, 1000)]
map_colors <- grDevices::colorRampPalette(c("#B2182B", "#FFFFFF", "#08306b"))(1000)
##########################################################################################
# CHOROPLETH
##########################################################################################
#' @title Plot a map of countries or regions
#' @description Plots a map that colors the outlines of the NUTS classification by the value
#'   of each year, on one color scale for all the years, animated by year.
#' @details As in golemworldbank: from red for the lowest value through white, half way, to
#'   dark blue for the highest, with dark borders, and titled "Indicator: " and its name.
#' @param data data frame with `geo`, `year` and `value`
#' @param info the row of the indicator in [get_indicator_catalog()]
#' @param level 0 for countries, 2 for regions
#' @param label name of each row, for the hover labels
#' @return plotly object
#' @importFrom plotly %>% animation_opts config layout plot_ly
#' @noRd
#' @examples
#' data <- get_saved_regional(id = "r_gdp_pps")
#' plot_choropleth(
#'   data = data,
#'   info = get_indicator_info(id = "r_gdp_pps"),
#'   level = 2,
#'   label = paste0(data$region, " (", data$country, ")")
#' )
plot_choropleth <- function(data, info, level, label) {
  heading <- generate_chart_title(text = paste("Indicator:", info$name), top = 100)
  data$label <- label
  data <- data[order(data$year), ]
  data$year <- factor(data$year)
  limits <- range(data$value, na.rm = TRUE)
  geojson <- get_nuts_url(level = level)
  # outlines that go into the chart itself, rather than at an address, plotly would copy into every
  # frame, and work through each copy, taking seconds: the chart is built with an address, and
  # takes the outlines once it is built
  outlines <- if (is.character(geojson)) NULL else geojson
  p <- plotly::plot_ly(data,
    type = "choropleth",
    geojson = if (is.null(outlines)) geojson else "",
    featureidkey = "properties.NUTS_ID",
    locations = ~geo,
    z = ~value,
    frame = ~year,
    zmin = limits[1],
    zmax = limits[2],
    colors = map_colors,
    # plotly's dark gray borders, as in golemworldbank, thinner between the small regions
    marker = list(line = list(width = if (level == 0) 1 else 0.5, color = "#444")),
    colorbar = list(title = ""),
    text = ~ paste0(label, "<br>", year, ": ", format_value(n = value), " ", info$unit),
    hoverinfo = "text"
  ) %>%
    plotly::layout(
      title = heading$title,
      margin = list(l = 50, r = 50, b = 100, t = heading$top, pad = 0),
      font = font_style,
      geo = list(
        visible = FALSE,
        projection = list(type = "mercator"),
        lonaxis = list(range = c(-25, 45)),
        lataxis = list(range = c(34, 72)),
        bgcolor = "rgba(0,0,0,0)"
      ),
      # as the terms of use of the outlines ask
      annotations = list(list(
        text = "Boundaries: \u00a9 EuroGeographics", xref = "paper", yref = "paper", x = 1, y = 0,
        xanchor = "right", yanchor = "bottom", showarrow = FALSE, font = list(size = 11, color = "gray")
      ))
    ) %>%
    plotly::animation_opts(frame = 500, transition = 0, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(data$year)[1])) %>%
    jump_slider() %>%
    plotly::config(responsive = TRUE)
  if (!is.null(outlines)) {
    p$x$data <- lapply(p$x$data, function(trace) {
      trace$geojson <- outlines
      trace
    })
    # a frame changes the values only, and keeps the outlines of the chart
    for (k in seq_along(p$x$frames)) {
      p$x$frames[[k]]$data <- lapply(p$x$frames[[k]]$data, function(trace) {
        trace$geojson <- NULL
        trace
      })
    }
  }
  return(p)
}
##########################################################################################
# PLOT MAP
##########################################################################################
#' @title Plot a map of the countries
#' @description Plots the countries of [get_countries()] colored by the value of the indicator,
#'   animated by year.
#' @details As in golemworldbank: from red for the lowest through white to dark blue for the
#'   highest, on one scale for all the years.
#' @inheritParams plot_country_comp
#' @return plotly object
#' @export
#' @examples
#' plot_map(
#'   data = get_saved_indicator(id = "unemployment"),
#'   indicator = "unemployment"
#' )
plot_map <- function(data, indicator) {
  data <- data[data$geo != eu_average, ]
  result <- plot_choropleth(data = data, info = get_indicator_info(id = indicator), level = 0, label = data$country)
  return(result)
}
##########################################################################################
# PLOT REGIONS
##########################################################################################
#' @title Plot a map of the regions
#' @description Plots the regions of the NUTS 2024 classification at level 2 colored by the
#'   value of the indicator, animated by year.
#' @details As in golemworldbank: from red for the lowest through white to dark blue for the
#'   highest, on one scale for all the years.
#' @param data data frame from [get_regional()]
#' @param indicator the `id` of a regional indicator in [get_indicator_catalog()]
#' @return plotly object
#' @export
#' @examples
#' plot_regions(
#'   data = get_saved_regional(id = "r_gdp_pps"),
#'   indicator = "r_gdp_pps"
#' )
plot_regions <- function(data, indicator) {
  result <- plot_choropleth(data = data, info = get_indicator_info(id = indicator), level = 2, label = paste0(data$region, " (", data$country, ")"))
  return(result)
}
##########################################################################################
# POPULATION OF
##########################################################################################
#' @title Compute the population of each country in each year of a chart
#' @description Computes the population for the size of the bubbles of [plot_scatter()].
#' @details Between two years of `population` it is on a straight line, and before its first
#'   or after its last year, that of the nearest; `NA` for a country that it lacks.
#' @param rows data frame with `geo` and `year`
#' @param population data frame from [get_indicator()], or `NULL`
#' @return the population of each row
#' @importFrom stats approx
#' @noRd
#' @examples
#' rows <- data.frame(geo = c("EL", "EL", "BG"), year = c(2000, 2005, 2005))
#' population <- data.frame(geo = "EL", year = c(2000, 2010), value = c(10, 11))
#' # between two years in a straight line, NA for a country without values
#' compute_population(rows = rows, population = population)
#' compute_population(rows = rows, population = NULL)
compute_population <- function(rows, population) {
  out <- rep(NA_real_, nrow(rows))
  if (is.null(population)) {
    return(out)
  }
  population <- population[!is.na(population$value), ]
  for (g in intersect(unique(rows$geo), population$geo)) {
    known <- population[population$geo == g, ]
    at <- rows$geo == g
    out[at] <- if (nrow(known) == 1) {
      known$value
    } else {
      stats::approx(known$year, known$value, xout = rows$year[at], rule = 2, ties = mean)$y
    }
  }
  return(out)
}
##########################################################################################
# PLOT SCATTER
##########################################################################################
#' @title Plot two indicators against each other
#' @description Plots a bubble per country by two indicators, as large as its population,
#'   colored by its group (EU, EFTA, candidate), animated by year.
#' @details As in golemworldbank, on axes that stay the same for all the years; here with the
#'   code of the country over its bubble, and the correlation of the two indicators across
#'   the countries of each year,
#' \deqn{r = \frac{\sum_i (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum_i (x_i - \bar{x})^2 \sum_i (y_i - \bar{y})^2}}}
#' where \eqn{x_i} and \eqn{y_i} are the values of country \eqn{i}, shown for years with at
#' least 3 countries.
#' @param x_data,y_data data frames from [get_indicator()]
#' @param x_indicator,y_indicator the `id`s of the two indicators in [get_indicator_catalog()]
#' @param population data frame of the population of the countries, from `get_indicator(id =
#'   "population")`, for the size of the bubbles; `NULL`, or a country without it, for
#'   bubbles of the smallest size
#' @return plotly object, or `NULL` when the two indicators have no year in common
#' @importFrom plotly %>% animation_opts config layout plot_ly
#' @importFrom stats cor
#' @export
#' @examples
#' plot_scatter(
#'   x_data = get_saved_indicator(id = "gdp_pps"),
#'   y_data = get_saved_indicator(id = "life_expectancy"),
#'   x_indicator = "gdp_pps",
#'   y_indicator = "life_expectancy",
#'   population = get_saved_indicator(id = "population")
#' )
plot_scatter <- function(x_data, y_data, x_indicator, y_indicator, population = NULL) {
  x_info <- get_indicator_info(id = x_indicator)
  y_info <- get_indicator_info(id = y_indicator)
  both <- merge(
    x_data[x_data$geo != eu_average, c("geo", "country", "group", "year", "value")],
    y_data[y_data$geo != eu_average, c("geo", "year", "value")],
    by = c("geo", "year"), suffixes = c("_x", "_y")
  )
  if (nrow(both) == 0) {
    return(NULL)
  }
  both$real <- TRUE
  both$population <- compute_population(rows = both, population = population)
  sized <- any(!is.na(both$population))
  smallest <- if (sized) min(both$population, na.rm = TRUE) else NA_real_
  both$population[is.na(both$population)] <- smallest
  limits_x <- range(both$value_x) + c(-1, 1) * 0.06 * diff(range(both$value_x))
  limits_y <- range(both$value_y) + c(-1, 1) * 0.06 * diff(range(both$value_y))
  # plotly mixes up the groups of a year that lacks one of them, giving one group's points the
  # color of another; so each year gets a point of every group, far outside the axes where
  # no country of the group has both values that year
  groups <- c("EU", "EFTA", "Candidate")
  missing <- expand.grid(year = unique(both$year), group = groups, stringsAsFactors = FALSE)
  missing <- missing[!paste(missing$year, missing$group) %in% paste(both$year, both$group), ]
  if (nrow(missing) > 0) {
    both <- rbind(both, data.frame(
      geo = paste0("none_", missing$group), year = missing$year, country = "", group = missing$group,
      value_x = -1e12, value_y = -1e12, real = FALSE, population = smallest
    ))
  }
  both <- both[order(both$year), ]
  both$year <- factor(both$year)
  both$group <- factor(both$group, levels = groups)
  both$label <- ifelse(both$real, both$geo, "")
  both$hover <- paste0(
    both$country, ", ", both$year, "<br>", x_info$name, ": ", format_value(n = both$value_x), " ", x_info$unit,
    "<br>", y_info$name, ": ", format_value(n = both$value_y), " ", y_info$unit,
    if (sized) paste0("<br>Population: ", format_value(n = both$population))
  )
  # the colors that plotly gives the groups, as it gives golemworldbank's regions, and bubbles a
  # little transparent, so that those under them show. As in golemworldbank, the diameter of a
  # bubble grows in a straight line with the population, from 10px; to 60px for the largest,
  # where golemworldbank's largest, China and India, take 100px and leave the others small,
  # which 100px for Germany and Turkey would not
  p <- withCallingHandlers(
    plotly::plot_ly(both,
      x = ~value_x,
      y = ~value_y,
      color = ~group,
      size = if (sized) ~population,
      sizes = c(10, 60),
      frame = ~year,
      ids = ~geo,
      text = ~label,
      type = "scatter",
      mode = "markers+text",
      textposition = "top center",
      marker = if (sized) list(sizemode = "diameter") else list(size = 10),
      hovertext = ~hover,
      hoverinfo = "text"
    ) %>%
      plotly::layout(
        # as in golemworldbank: no title, as the axes name the two indicators, the legend at the
        # right of the plot, and the title of the x axis right under it, clear of the year slider
        title = "",
        margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
        # EU, EFTA, Candidate, as plotly lists the groups the other way round
        legend = list(traceorder = "reversed"),
        # the left margin grows to fit a vertical title on several lines, beside the tick labels (a
        # smaller standoff than the Country Comparison's, as the Play, Pause and Stop buttons already
        # widen the margin, and the title is not kept at its edge)
        xaxis = list(title = c(generate_axis_title(info = x_info, width = 100), list(standoff = 3)), range = limits_x),
        yaxis = list(title = c(generate_axis_title(info = y_info, width = 45), list(standoff = 10)), range = limits_y, automargin = TRUE),
        font = font_style
      ) %>%
      # golemworldbank's pace, half a second a year
      plotly::animation_opts(frame = 500, easing = "linear", redraw = FALSE, mode = "afterall") %>%
      plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(both$year)[1])) %>%
      jump_slider() %>%
      plotly::config(responsive = TRUE),
    # plotly gives the population to the width of the lines too, which a chart of bubbles has not
    warning = function(w) if (grepl("line.width", conditionMessage(w), fixed = TRUE)) invokeRestart("muffleWarning")
  )
  # and to the size of the codes: in the font of the chart instead, as before (smaller on phones)
  unsized <- function(traces) {
    lapply(traces, function(t) {
      t$textfont$size <- NULL
      t
    })
  }
  p$x$data <- unsized(p$x$data)
  for (k in seq_along(p$x$frames)) {
    p$x$frames[[k]]$data <- unsized(p$x$frames[[k]]$data)
  }
  real <- both[both$real, ]
  correlation <- vapply(levels(both$year), function(year) {
    d <- real[real$year == year, ]
    if (nrow(d) < 3) "" else sprintf("Correlation r = %.2f, %d countries", stats::cor(d$value_x, d$value_y), nrow(d))
  }, "")
  # aligned left, or the label of a later year is centered on that of the first year, which may be empty
  result <- label_frames(p = p, labels = correlation, annotation = list(
    xref = "paper", yref = "paper", x = 0, y = 1, xanchor = "left", yanchor = "bottom",
    align = "left", showarrow = FALSE, font = list(size = 14)
  ))
  return(result)
}
##########################################################################################
# RENDER INDEX TABLE
##########################################################################################
#' @title Render the table of the indicators
#' @description Renders every indicator of [get_indicator_catalog()], with its unit, whether it is for
#'   countries or regions, a link to its dataset in the database of Eurostat and its
#'   definition, as a DataTable.
#' @details As in golemworldbank, the table is one long page, which can be searched and
#'   sorted.
#' @return DT table
#' @importFrom DT datatable
#' @export
#' @examples
#' render_index_table()
render_index_table <- function() {
  table <- get_indicator_catalog()
  shown <- data.frame(
    Topic = table$topic,
    Indicator = table$name,
    Unit = table$unit,
    For = ifelse(table$level == "region", "Regions", "Countries"),
    Dataset = sprintf(
      '<a href="https://ec.europa.eu/eurostat/databrowser/view/%s/default/table?lang=en" target="_blank" rel="noopener">%s</a>',
      table$dataset, table$dataset
    ),
    Definition = table$definition
  )
  result <- DT::datatable(shown,
    rownames = FALSE,
    escape = setdiff(names(shown), "Dataset"),
    # with autoWidth, DataTables set the widths of the columns itself, a little wider each time,
    # and the new height of the wrapped text had Shiny resize the table again: it crept wider than
    # the page after it opened, until a scrollbar appeared. Without it, the browser fits the table
    options = list(paging = FALSE, autoWidth = FALSE)
  )
  return(result)
}
