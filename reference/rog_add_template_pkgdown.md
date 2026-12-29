# Configure a pkgdown site with rogtemplate

Add the rOpenGov template configuration to your `_pkgdown.yml`. If no
configuration file exists, create one at `pkgdown/_pkgdown.yml`. Also
add the corresponding paths to `.Rbuildignore`.

## Usage

``` r
rog_add_template_pkgdown()
```

## Value

This function is called for its side effects and returns
[`NULL`](https://rdrr.io/r/base/NULL.html) invisibly.

## Details

This function preserves the site URL in `_pkgdown.yml` and the issue
tracker in DESCRIPTION. It adds the site and repository URLs to
DESCRIPTION if missing. It also updates the Schema.org metadata in
DESCRIPTION.

This function replaces the current theme and removes the `path`,
`bootswatch`, `bslib` and `params.bootswatch` settings under `template`.

## See also

The [pkgdown](https://CRAN.R-project.org/package=pkgdown) vignettes
[`vignette("pkgdown", package = "pkgdown")`](https://pkgdown.r-lib.org/articles/pkgdown.html)
and
[`vignette("linking", package = "pkgdown")`](https://pkgdown.r-lib.org/articles/linking.html).
See also [usethis](https://CRAN.R-project.org/package=usethis)'s
[`usethis::use_tidy_description()`](https://usethis.r-lib.org/reference/tidyverse.html).

Site setup and deployment:
[`rog_actions_pkgdown_branch()`](https://ropengov.github.io/rogtemplate/reference/rog_actions_pkgdown_branch.md),
[`rog_build()`](https://ropengov.github.io/rogtemplate/reference/rog_build.md)

## Examples

``` r
# \dontrun{
rog_add_template_pkgdown()
#> Error: No DESCRIPTION file found.
# }
```
