# Quarto vignettes

**pkgdown** uses **Quarto** only to generate HTML and then supplies its
own CSS and JS. When **Quarto** introduces new features, **pkgdown** may
not support them immediately. If you try something that does not work
and is not mentioned explicitly below, please [file an
issue](https://github.com/r-lib/pkgdown/issues) so the maintainers can
investigate.

## Operation

**pkgdown** turns your articles directory into a **Quarto** project by
temporarily adding a `_quarto.yml` file to it. You can add your own file
to control options for all **Quarto** articles. If you do so and have a
mix of `.qmd` and `.Rmd` files, include the following YAML so that **R
Markdown** can continue to handle the `.Rmd` files:

``` yaml
project:
  render: ['*.qmd']
```

### GitHub Actions

The `setup-r-dependencies` action will
[automatically](https://github.com/r-lib/actions/tree/v2-branch/setup-r-dependencies#usage)
install **Quarto** in **GitHub Actions** if a `.qmd` file is present in
your repository (see the `install-quarto` parameter for more details).

## Limitations

- This vignette does not test callout rendering. See the related issue
  (<https://github.com/quarto-dev/quarto-cli/issues/9963>).

- **pkgdown** assumes that you are using [**Quarto** vignette
  style](https://quarto-dev.github.io/quarto-r/articles/hello.html), or
  more generally an HTML format with
  [`minimal: true`](https://quarto.org/docs/output-formats/html-basics.html#minimal-html).
  Specifically, only HTML vignettes are currently supported.

- You cannot customize **Mermaid** styles with **Quarto** **Mermaid**
  themes. If you want to change the colors, provide your own custom CSS
  as shown in the [**Quarto**
  documentation](https://quarto.org/docs/authoring/diagrams.html#customizing-mermaid).

- **pkgdown** passes the `lang` setting on to **Quarto**, but their
  available languages do not match perfectly. See
  <https://quarto.org/docs/authoring/language.html> to learn how to
  supply your own translations.

## Supported features

The following sections demonstrate useful **Quarto** features to verify
that they work.

### Inline formatting

- SMALL CAPS

- Here is a footnote reference.[^1]

### Code

``` r

1 + 1
#> [1] 2
2 + 2
#> [1] 4

plot(1:3)
```

![Scatter chart of values 1 to 3 against their indices 1 to 3. The three
points lie on an ascending
diagonal.](test-quarto_files/figure-html/unnamed-chunk-1-1.png)

### Figures

![Black-and-white sketch of a seated pit bull puppy facing forward, with
its head tilted, floppy ears and large eyes.](pitbull.jpg)

\(a\) A sketch of a pit bull puppy

![Black-and-white sketch of a seated shar-pei puppy facing forward, with
deep folds of skin across its forehead, cheeks, chest and
legs.](shar-pei.jpg)

\(b\) A sketch of a shar-pei puppy

Figure 1: Cute puppies

### Equations

\frac{\partial \mathrm C}{ \partial \mathrm t } + \frac{1}{2}\sigma^{2}
\mathrm S^{2} \frac{\partial^{2} \mathrm C}{\partial \mathrm S^2} +
\mathrm r \mathrm S \frac{\partial \mathrm C}{\partial \mathrm S}\\ =
\mathrm r \mathrm C \tag{1}

### Cross-references

See [Figure 1](#fig-puppies) for two cute puppies.

Black-Scholes ([Equation 1](#eq-black-scholes)) is a mathematical model
that seeks to explain the behavior of financial derivatives, most
commonly options.

## To-do

Code annotations

Tabsets

Citations

Task lists

Figures

Equations

Cross-references

Footnotes

Verify callout rendering in **pkgdown**

[^1]: And here is the footnote.
