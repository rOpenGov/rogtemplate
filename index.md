# rogtemplate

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

Use
[`rog_actions_pkgdown_branch()`](https://ropengov.github.io/rogtemplate/reference/rog_actions_pkgdown_branch.md)
to set up the workflow described above. The deployment is still
performed by **GitHub Actions**.

To build your package website locally into the `docs` folder, use:

``` r

rogtemplate::rog_build()

# Or use:

rogtemplate::rog_add_template_pkgdown()
pkgdown::build_site()
```

[`rogtemplate::rog_add_template_pkgdown()`](https://ropengov.github.io/rogtemplate/reference/rog_add_template_pkgdown.md)
creates a `_pkgdown.yml` file with these lines or adds them to an
existing file:

    _pkgdown.yml

``` yaml
template:
  bootstrap: 5
  package: rogtemplate
```

These lines tell **pkgdown** to use **rogtemplate**.

## Commit to GitHub and deploy

Commit your changes and push them to **GitHub**. If you use the **GitHub
Actions** workflow, wait until it finishes. You can check the **GitHub
Pages** settings under *YOUR_GITHUB_REPO \> Settings \> Pages*.

## Package assets and palettes

- [Create a package logo and
  favicons](https://ropengov.github.io/rogtemplate/reference/rog_logo.md).
- [Add an rOpenGov badge to your
  README](https://ropengov.github.io/rogtemplate/reference/rog_badge_ropengov.md).
- [Load the B612 Mono
  font](https://ropengov.github.io/rogtemplate/reference/rog_load_font.md).
- [Choose an rOpenGov color
  palette](https://ropengov.github.io/rogtemplate/reference/rog_pals.md).
