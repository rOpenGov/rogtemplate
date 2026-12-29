#' Configure a pkgdown site with rogtemplate
#'
#' Add the rOpenGov template configuration to your `_pkgdown.yml`. If no
#' configuration file exists, create one at `pkgdown/_pkgdown.yml`. Also add the
#' corresponding paths to `.Rbuildignore`.
#'
#' This function preserves the site URL in `_pkgdown.yml` and the issue tracker
#' in DESCRIPTION. It adds the site and repository URLs to DESCRIPTION if
#' missing. It also updates the Schema.org metadata in DESCRIPTION.
#'
#' This function replaces the current theme and removes the `path`, `bootswatch`,
#' `bslib` and `params.bootswatch` settings under `template`.
#'
#' @inherit rog_actions_pkgdown_branch return
#' @seealso The \CRANpkg{pkgdown} vignettes
#'   `vignette("pkgdown", package = "pkgdown")` and
#'   `vignette("linking", package = "pkgdown")`. See also
#'   \CRANpkg{usethis}'s [usethis::use_tidy_description()].
#' @family site
#' @encoding UTF-8
#' @export
#'
#' @examples
#' \dontrun{
#' rog_add_template_pkgdown()
#' }
#'
rog_add_template_pkgdown <- function() {
  pkgname <- package_name()

  pkgurl <- paste0("https://ropengov.github.io/", pkgname, "/")
  repo <- paste0("https://github.com/rOpenGov/", pkgname)

  path <- "_pkgdown.yml"
  if (!file.exists(path)) {
    path <- file.path("pkgdown", "_pkgdown.yml")
  }
  config <- if (file.exists(path)) yaml::read_yaml(path)
  if (is.null(config)) {
    config <- list()
  }
  if (!is.list(config) || (length(config) && is.null(names(config)))) {
    cli::cli_abort("{.file {path}} must contain a YAML mapping.")
  }
  if (!is.null(config$url)) {
    pkgurl <- config$url
  }

  # Prepare DESCRIPTION for automatic links in pkgdown.
  desc_path <- file.path(normalizePath("."), "DESCRIPTION")

  pkg <- desc::desc_normalize(desc_path)

  urls <- pkg$get_urls()
  issues <- paste0(repo, "/issues")

  # Add the package site URL if it is not already present.
  if (isFALSE(tolower(pkgurl) %in% tolower(urls))) {
    urls <- c(urls, pkgurl)
  }

  # Add the package repository URL if it is not already present.
  if (isFALSE(tolower(repo) %in% tolower(urls))) {
    urls <- c(urls, repo)
  }

  pkg$set_urls(urls)

  if (!pkg$has_fields("BugReports")) {
    pkg$set("BugReports", issues)
  }
  pkg$set("X-schema.org-isPartOf", "https://ropengov.org/")

  # Ensure that Schema.org keywords include rOpenGov.
  key <- pkg$get("X-schema.org-keywords")
  key <- unique(c("ropengov", unlist(strsplit(key, ","))))
  key <- key[!is.na(key)]
  key <- trimws(key)
  key <- paste(key, collapse = ", ")
  pkg$set("X-schema.org-keywords", key)

  # Define the pkgdown template configuration.
  template <- list(
    url = pkgurl,
    template = list(
      bootstrap = 5,
      package = "rogtemplate",
      path = NULL,
      bootswatch = NULL,
      bslib = NULL,
      opengraph = list(twitter = list(site = "@rOpenGov")),
      params = list(bootswatch = NULL)
    )
  )

  newfile <- modifyList(config, template, keep.null = FALSE)
  params <- newfile$template$params
  if (
    length(params) == 0 ||
      (length(params) == 1 && "bootswatch" %in% names(params))
  ) {
    newfile$template$params <- NULL
  }

  dir <- dirname(path)

  if (!dir.exists(dir)) {
    dir.create(dir)
  }

  yaml::write_yaml(newfile, file = path)
  pkg$write(desc_path)
  usethis::use_tidy_description()

  usethis::use_build_ignore("pkgdown")
  usethis::use_build_ignore("_pkgdown.yml")

  cli::cli_inform(c(
    "v" = "Added {.pkg rogtemplate} to {.file {path}}."
  ))

  invisible()
}
