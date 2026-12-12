#import "../index.typ": template, tufted
#show: template.with(
  title: "Custom Styling",
  description: "Documentation on customizing the look and feel of the website.",
  lang: "en",
)

= Custom Styling / Scripts

The website's visual appearance is controlled by CSS. Text color, size, and font can be set directly in Typst, but other styles, such as link colors, line spacing, and page layout, cannot be modified in Typst directly.

To change styles, you need to edit the CSS files directly.

== Default Stylesheets

`tufted` loads three stylesheets by default:

- `assets/tufte.min.css`: the original Tufte stylesheet
- `assets/tufted.css`: the heavily customized template stylesheet
- `assets/theme.css`: the stylesheet that controls dark/light mode

They correspond to the original Tufte stylesheet, the template-adaptation stylesheet, and the theme stylesheet.

== Custom CSS

The `tufted` template accepts a `css` array parameter to specify custom stylesheet paths. The default is `assets/custom.css`. Custom stylesheets are loaded after the default ones, so they override rules from the defaults. For example:

```typst
#let template = tufted.tufted-web.with(
  // ...
  css: ("/assets/custom.css",),
  // ...
)
```

Note that a single-element array in Typst needs a trailing comma: `("/assets/custom.css",)`. For a single stylesheet you can also pass the string `"/assets/custom.css"` directly. The same applies to `js-scripts`.

To customize the website style, just edit `assets/custom.css`. For example, to change link color:

```css
a {
  color: #ff0000;
}
```

The site's body font is defined by the `--font-body` variable, which defaults to Tufte's et-book font stack. Fonts set with `#text(font: ...)` also fall back to it when they cannot be loaded. To change the body font of the whole site, override this variable; for web fonts, load them with the `fonts` parameter:

```css
:root {
  --font-body: "LXGW WenKai", et-book, serif;
}
```

In dark mode, Typst text colors have an OKLCH lightness of at least `0.72`. To adjust this, override the `--theme-text-color-min-lightness` variable in `assets/custom.css`; set it to `0` to keep the original colors:

```css
html[data-theme="dark"],
html:not([data-theme]) {
  --theme-text-color-min-lightness: 0.8;
}
```

== Custom JS Scripts

By default, the project loads the following JavaScript files on every page. They are located in `assets/scripts/`:

- `code-blocks.js` - adds line numbers and a copy button to code blocks
- `format-headings.js` - improves heading formatting
- `theme-toggle.js` - toggles dark/light mode
- `marginnote-toggle.js` - toggles margin notes (improves mobile experience)
- `math-copy.js` - copies formula MathML source on click

These bundled scripts are automatically loaded by `tufted-lib/tufted.typ`.

If you want to add your own JavaScript file, you can use the `js-scripts` parameter of `tufted-web`. It accepts an array of script paths. For example:

```typst
// config.typ
#let template = tufted.tufted-web.with(
  // ...
  js-scripts: ("/assets/custom.js",),
  // ...
)
```

Like the bundled scripts, custom scripts are loaded with `defer`: they don't block rendering, run in order after the page is parsed, and run after the bundled scripts.

If you need to add a JavaScript file only for a specific page, you can set `js-scripts` in that page's metadata:

```typst
#import "../index.typ": template, tufted
#show: template.with(
  title: "Custom Styling",
  description: "Custom styling documentation",
  js-scripts: ("/assets/page-specific.js",),
)
```
