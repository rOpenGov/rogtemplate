
<!-- index.md is generated from index.Rmd. Please edit that file -->

# rogtemplate <a href='https://ropengov.github.io/rogtemplate/'><img src="man/figures/logo.png" align="right" height="139" alt="rogtemplate hex logo with the text Part of rOpenGov" /></a>

<!-- badges: start -->

[![rOpenGov
package](https://ropengov.github.io/rogtemplate/reference/figures/ropengov-badge.svg)](https://ropengov.org/)
[![r-universe](https://ropengov.r-universe.dev/badges/rogtemplate)](https://ropengov.r-universe.dev/rogtemplate)
[![R-CMD-check](https://github.com/ropengov/rogtemplate/workflows/R-CMD-check/badge.svg)](https://github.com/rOpenGov/rogtemplate/actions)
[![Lifecycle:
experimental](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

<!-- badges: end -->

**rogtemplate** is a private **pkgdown** template for core
[rOpenGov](https://ropengov.org/) package sites. It provides site setup
helpers, package asset helpers and rOpenGov color palettes.

Please do not use it for your own code.

## Using rogtemplate

You can deploy your **pkgdown** site with **rogtemplate** through a
**GitHub Actions** workflow or build it locally. A local build gives you
more control.

### Option A: deploy with a GitHub Action

You do not need to install **rogtemplate** itself. First, copy [this
workflow
file](https://github.com/rOpenGov/rogtemplate/blob/main/inst/yaml/rogtemplate-gh-pages.yaml)
to your `.github/workflows/` folder.

The workflow runs when you push to `main` or `master`, push a tag or
start it manually. After the first successful deployment, go to
*Settings \> Pages* in your repository and configure **GitHub Pages** to
publish from the `gh-pages` branch.

### Option B: build after installing rogtemplate

You can install **rogtemplate** from
[**r-universe**](https://ropengov.r-universe.dev/rogtemplate):

``` r
install.packages("rogtemplate",
  repos = c("https://ropengov.r-universe.dev", "https://cloud.r-project.org")
)
```

You can also use the **pak** package:

``` r
pak::pak("ropengov/rogtemplate")
```

Use `rog_actions_pkgdown_branch()` to set up the workflow described
above. The deployment is still performed by **GitHub Actions**.

To build your package website locally into the `docs` folder, use:

``` r
rogtemplate::rog_build()

# Or use:

rogtemplate::rog_add_template_pkgdown()
pkgdown::build_site()
```

`rogtemplate::rog_add_template_pkgdown()` creates a `_pkgdown.yml` file
with these lines or adds them to an existing file:

<div class="code-with-filename">

<div class="code-with-filename-file">

<pre><strong>_pkgdown.yml</strong></pre>

``` yaml
template:
  bootstrap: 5
  package: rogtemplate
```

</div>

</div>

These lines tell **pkgdown** to use **rogtemplate**.

## Commit to GitHub and deploy

Commit your changes and push them to **GitHub**. If you use the **GitHub
Actions** workflow, wait until it finishes. You can check the **GitHub
Pages** settings under *YOUR_GITHUB_REPO \> Settings \> Pages*.

## Package assets and palettes

- [Create a package logo and favicons](reference/rog_logo.html).
- [Add an rOpenGov badge to your
  README](reference/rog_badge_ropengov.html).
- [Load the B612 Mono font](reference/rog_load_font.html).
- [Choose an rOpenGov color palette](reference/rog_pals.html).
