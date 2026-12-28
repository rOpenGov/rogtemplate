#' rOpenGov color palettes
#'
#' Color palettes based on the rOpenGov color scheme.
#'
#' @param n Number of colors to generate.
#' @param alpha Alpha transparency for the generated colors. Use `1` for fully
#'   opaque colors.
#' @param rev Whether to reverse the palette order.
#' @returns A [character][base::character] vector of colors.
#' @seealso \pkg{grDevices}'s [grDevices::hcl.colors()] for other color
#'   palettes and \CRANpkg{scales}'s [scales::show_col()] to preview colors.
#' @family palettes
#' @name rog_pals
#' @rdname rog_pals
#' @encoding UTF-8
#' @export
#'
#' @examplesIf requireNamespace("scales", quietly = TRUE)
#' scales::show_col(rog_orange_pal(9))
#'
#' scales::show_col(rog_dark_pal(9))
#'
#' scales::show_col(rog_gradient_pal(9))
#'
#' scales::show_col(rog_qualitative_pal(9))
rog_orange_pal <- function(n = 4, alpha = 0.9, rev = FALSE) {
  cols <- c("#ff6600", "#ffe7d8")
  ramp <- colorRampPalette(cols)
  colors <- ramp(n)
  if (rev) {
    colors <- rev(colors)
  }

  if (alpha == 1) {
    return(colors)
  }
  col_end <- adjustcolor(colors, alpha.f = alpha)
  col_end
}

#' @rdname rog_pals
#' @encoding UTF-8
#' @export
rog_dark_pal <- function(n = 4, alpha = 0.9, rev = FALSE) {
  cols <- c("#343a40", "#e8ebed")
  ramp <- colorRampPalette(cols)
  colors <- ramp(n)
  if (rev) {
    colors <- rev(colors)
  }

  if (alpha == 1) {
    return(colors)
  }
  col_end <- adjustcolor(colors, alpha.f = alpha)
  col_end
}

#' @rdname rog_pals
#' @encoding UTF-8
#' @export
rog_gradient_pal <- function(n = 4, alpha = 0.9, rev = FALSE) {
  cols <- c("#343a40", "#9A5020", "#CD5B10", "#ff6600")
  ramp <- colorRampPalette(cols)
  colors <- ramp(n)
  if (rev) {
    colors <- rev(colors)
  }

  if (alpha == 1) {
    return(colors)
  }
  col_end <- adjustcolor(colors, alpha.f = alpha)
  col_end
}

#' @rdname rog_pals
#' @encoding UTF-8
#' @export
rog_qualitative_pal <- function(n = 6, alpha = 0.9, rev = FALSE) {
  color <- "#ff6600"

  rgb_col <- col2rgb(color)
  hsv_col <- rgb2hsv(rgb_col)[, 1]
  hue <- hsv_col[1]
  sat <- hsv_col[2]
  val <- hsv_col[3]
  cols <- seq(hue, hue + 1, by = 1 / n)
  cols <- cols[seq_len(n)]
  cols[cols > 1] <- cols[cols > 1] - 1
  colors <- hsv(cols, sat, val)

  if (rev) {
    colors <- rev(colors)
  }

  if (alpha == 1) {
    return(colors)
  }

  colors <- adjustcolor(colors, alpha.f = alpha)

  colors
}
