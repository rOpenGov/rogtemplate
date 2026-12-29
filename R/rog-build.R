#' Build your pkgdown site locally
#'
#' A wrapper around \CRANpkg{pkgdown}'s [`pkgdown::build_site()`].
#'
#' @details
#' Before building the site, this function calls [rog_logo()] to create a logo
#' and [rog_add_template_pkgdown()] to update the site configuration and
#' package metadata. It also updates `.Rbuildignore`.
#'
#' @inheritParams rog_actions_pkgdown_branch pkg
#' @inheritDotParams rog_logo pkgname filename overwrite favicons p_x p_y p_size
#' @inheritDotParams pkgdown::build_site examples preview new_process install
#' @inherit rog_actions_pkgdown_branch return
#' @seealso [rog_logo()] for logo and favicon options, and
#'   \CRANpkg{pkgdown}'s [pkgdown::build_site()] for site build options.
#' @family site
#' @encoding UTF-8
#' @export
rog_build <- function(pkg = ".", ...) {
  usethis::local_project(pkg, force = TRUE)
  dots <- list(...)
  logo_arg <- names(dots) %in% names(formals(rog_logo))
  logo_dots <- dots[logo_arg]
  build_dots <- dots[!logo_arg]

  # Keep generated site assets out of the package build.

  usethis::use_build_ignore(".github")
  usethis::use_build_ignore("._pkgdown.yml")

  do.call(rogtemplate::rog_logo, logo_dots)
  rogtemplate::rog_add_template_pkgdown()

  do.call(build_pkgdown_site, c(list(pkg = "."), build_dots))
  invisible()
}

#' Build the pkgdown site
#'
#' @param ... Arguments passed to [pkgdown::build_site()].
#' @returns The value returned by [pkgdown::build_site()].
#' @noRd
build_pkgdown_site <- function(...) {
  pkgdown::build_site(...) # nocov
}
