# rogtemplate 0.0.2.9100

- `rog_add_template_pkgdown()` accepts empty configuration files and preserves custom site URLs and issue trackers.
- `rog_logo()` preserves package logos when writing to a custom path or when rendering fails.

- Text links, Tango syntax colors and dark captions now meet accessible contrast targets. Inline links stay underlined, keyboard focus is visible and diffviewer text is readable in both modes. Footer backgrounds span the viewport without page overflow at intermediate widths (#24).
- Code blocks now keep long lines within their containers and preserve linked syntax colors. Callout animations respect reduced motion preferences, and narrow mobile layouts keep navigation controls on one row without sidebar or footer overflow (#24).
- Added a `NEWS.md` file to track package changes.
- Added rOpenGov color palette functions, including `rog_orange_pal()`.
- **rogtemplate** now supports **bslib** >= 0.6.1 and **Bootstrap** v5.3.1.
- Added dark mode.
- Copy buttons now use dark text on hover and focus for better contrast, and Quarto callout icons adapt to the site theme and brand colors.
- Dark mode CSS now keeps generated styles synchronized and uses an accessible danger text color.
- `rog_actions_pkgdown_branch()` now writes project metadata to the requested `pkg` path and grants the generated **pkgdown** deployment workflow `contents: write`.
- `rog_build()` now respects the requested `pkg` path and keeps logo-only arguments out of the `pkgdown::build_site()` call.
- `rog_dark_pal()`, `rog_gradient_pal()` and `rog_orange_pal()` now return exact reversed scales when `rev = TRUE`.
