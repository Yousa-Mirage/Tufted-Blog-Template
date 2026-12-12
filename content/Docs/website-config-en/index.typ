#import "../index.typ": template, tufted
#show: template.with(
  title: "Website Configuration",
  description: "Website configuration documentation",
  lang: "en",
)

= Website Configuration

== Template Structure

The template consists of 5 main parts:

- `config.typ` - core layout configuration
- `content/` - stores all site content
- `assets/` - shared resources, e.g. global CSS/JS scripts, icons, etc.
- `tufted-lib/` - Typst style library and functional modules
- `build.py` - the Python script that builds the website

== Available Functions

The `tufted` package currently provides these three functions:

- `tufted-web` - main template used to create pages
- `margin-note` - place content in the margin
- `full-width` - place content in a full-width container
- `icon-link` - create a link with a monochrome SVG icon

See #link("../typst-example-en/")[Typst Example] for usage.

== Main Configuration

In `config.typ`, you can define your own template by changing the parameters of the imported `tufted-web` template. This template will be inherited by all subsequent pages (i.e. the global default configuration).

=== Basic Parameters

The `tufted-web()` function contains metadata parameters such as `title`, `description`, and `author`. These parameters are used to generate the page metadata. When a page sets `date` or `extra-info`, the template also shows the author, date, and extra information below the first level-one heading.

The `header-links` parameter defines the links and labels in the top navigation bar. It is a dictionary: keys are paths, and values are labels.

Use `header-icons` to add icon links to the right side of the navigation. Create them with `tufted.icon-link`. The SVG is displayed as a CSS mask and follows the theme color, so use a monochrome icon.

```typst
#let template = tufted.tufted-web.with(
  header-icons: (
    tufted.icon-link(
      url: "https://github.com/yourname",
      icon: "/assets/icons/github.svg",
      label: "GitHub",
    ),
    tufted.icon-link(
      url: "mailto:you@example.com",
      icon: "/assets/icons/mail.svg",
      label: "Email",
    ),
  ),
)
```

`icon` accepts a site-root path beginning with `/` or an HTTPS URL. `label` is used for both the tooltip and accessible name. Place custom SVG files in your own `assets/icons/` directory.

The `lang` parameter defines the site language. It will be used to set the HTML `lang` attribute. The default is `zh` (Chinese). Different language settings may result in different fonts.

```typst
#import "tufted-lib/tufted.typ"

#let template = tufted.tufted-web.with(
  // Links and labels in the top navigation bar
  header-links: (
    "/": "Home",
    "/Blog/": "Blog",
    "/CV/": "CV",
    "/Docs/": "Docs",
  ),
  title: "My Personal Website",
  description: "My personal website description",
  author: "My Name",
  lang: "en",
)
```

=== Article Tags and Archives

Add `tags` to an article's template parameters:

```typst
#show: template.with(
  title: "Normal Distribution",
  date: datetime(year: 2025, month: 10, day: 30),
  tags: ("Mathematics", "Statistics"),
)
```

Enable aggregation on the blog index, such as `content/Blog/index.typ`:

```typst
#show: template.with(
  title: "Blog",
  tag-index: "/Blog/",
)
```

After the build completes, the index displays tags and article counts in its right sidebar, moving above the article list on mobile.

- `tags` is an array of strings. Labels are trimmed, empty labels are ignored, and case variants are merged.
- `tag-index` is a site-root directory beginning and ending with `/`. It collects tagged articles beneath that directory.
- A page with `tag-index` cannot also have `tags`.

=== SEO Parameters

SEO (Search Engine Optimization) parameters help improve your site's visibility in search engines. The template provides the following optional parameters:

- `website-url` - the root URL of the site, used to generate absolute links
- `image-path` - the default site image path, used to generate Open Graph images

Once `website-url` is set, the build script will automatically generate accurate absolute links for each page, ensuring SEO friendliness.

```typst
#let template = tufted.tufted-web.with(
  // Links and labels in the top navigation bar
  ...,
  website-url: "https://example.com",
  image-path: "/assets/image.png",
  ...,
)
```

The default `sitemap.xml` file will be generated in the root directory of the website, and you can access the file through `https://example.com/sitemap.xml`.

=== RSS Feed Parameters

You can enable the RSS feed by setting the `feed-dir` parameter (the `website-url` parameter must also be provided). This parameter accepts an array of strings, where each string represents a directory path (relative to the `content/` directory) that should be included in the RSS feed.

Additionally, you can use the `website-title` parameter to set the title of the RSS feed. If not set, it will default to the `title` parameter.

```typst
#let template = tufted.tufted-web.with(
  ...,
  // Enable RSS feed and include posts from the Blog directory
  feed-dir: ("Blog",),

  // RSS feed title
  website-title: "My Blog Feed",
  ...,
)
```

If the RSS subscription function is enabled for articles in the `Blog/` directory, then all article pages under this path must fill in metadata such as `title`, `description`, and `date`.

Once everything is configured correctly, the build script will automatically generate the RSS feed file `feed.xml`, which you can access through `https://example.com/feed.xml`.

=== Margin Citations

The `margin-citations` parameter defaults to `false`. When set to `true`, the full bibliography entry for each in-text citation is shown in the margin, only at the first citation of each source; on mobile the entries are collapsed and expand when the citation is tapped. This is meant for author-date styles such as APA, and the page needs to call `bibliography()`. Margin entries are copied from the bibliography list, so set the format with the `style` of `bibliography()` (in-text citations follow it by default); if only the `style` of `cite` is set, the bibliography list and margin entries still use the default format.

```typst
#let template = tufted.tufted-web.with(
  margin-citations: true,
)
```

=== Web Fonts

Use `#text(font: "Font Name")[...]` to set the font directly in a page. Visitors may not have that font installed, so use the `fonts` parameter to tell the site where to load it from. `fonts` is a dictionary whose keys are font family names (matching the names used in `text(font: ...)`, case-insensitive) and whose values are font URLs:

- Font files (`.woff2`, `.woff`, `.ttf`, `.otf`): the template generates an `@font-face` rule for them. You can put font files in `assets/fonts/` and use paths starting with `/`.
- Other URLs are loaded as stylesheets, such as font stylesheets from Google Fonts or a CDN.

```typst
#let template = tufted.tufted-web.with(
  fonts: (
    // Self-hosted font file
    "Inter": "/assets/fonts/Inter-Regular.woff2",
    // Font stylesheet from a CDN
    "LXGW WenKai": "https://cdn.jsdelivr.net/npm/lxgw-wenkai-webfont@1.7.0/lxgwwenkai-regular.css",
  ),
)
```

CJK font files are often several megabytes or more. Prefer font stylesheets that split the font by character ranges (such as Google Fonts or CDN packages like `lxgw-wenkai-webfont`), so browsers only download the parts a page actually uses. If a font fails to load, the text falls back to the site's default font.

Browsers only download a font file when a page uses that font, but font stylesheets are loaded on every page. If only a few pages use a font, set it in those pages' `template.with(fonts: ...)` instead. Note that a page's `fonts` replaces the global setting entirely.

=== Custom Styles and Scripts

See #link("../custom-styling-en/")[Custom Styling & Scripts].

=== Custom Header and Footer

You can customize the elements at the top and bottom of each page via the `header-elements` and `footer-elements` parameters. Both parameters accept an array of contents, separated by line breaks:

```typst
#let template = tufted.tufted-web.with(
  header-links: (
    "/": "Home",
    "/Blog/": "Blog",
  ),
  title: "My Website",

  // Custom header elements (shown above the navigation bar)
  header-elements: (
    [Hello Ciallo～(∠・ω< )⌒☆],
    [Welcome to my blog],
  ),

  // Custom footer elements (shown at the bottom of the page)
  footer-elements: (
    [© 2026 My Name. ],
    [#link("mailto:example@example.com")[Contact]],
  ),
)
```

== Hierarchy and Inheritance

The template configuration adopts a hierarchical structure, implemented through Typst's import/re-export mechanism.

First, we define a `template` function in `config.typ` at the project root. This function contains the global defaults, including the site title and navigation links.

All site content (including the home page, section pages, and individual posts) is located under `content/`. `content/index.typ` is the site home page. At the top of the file, it imports the `template` function defined in `config.typ`:

```typ
#import "../config.typ": template, tufted
#show: template
```

This inherits all default configuration.

All `**/index.typ` files under `content/` become accessible pages. The URL path corresponds to the folder path (e.g. `content/Blog/index.typ` → `example.github.io/Blog`). Each subpage imports `template` and `tufted` from its parent directory's `../index.typ`, enabling inheritance layer by layer without redefining the template.

You can change the parameters of the current page with `.with()`. For example, to change the current page title, description, and add a publication date:

```typst
#import "../index.typ": template, tufted
#show: template.with(
  title: "New Title",
  description: "New Description",
  date: datetime(year: 2026, month: 1, day: 29),
  extra-info: [Written in Dongcheng District, Beijing, before the snow.],
)
```

`#show: template.with(...)` only applies to the current page; subpages still import the original `template` from their parent directory. To apply new settings to every subpage in a section, first redefine `template` with `#let`, so subpages import the modified version:

```typst
// content/Blog/index.typ
#import "../index.typ": template, tufted
#let template = template.with(lang: "en") // inherited by Blog and all its subpages
#show: template.with(title: "Blog") // applies to this page only
```

== Custom Site Icon

The default icon is `assets/favicon.ico`. To use another file, set `favicon: "/assets/my-icon.ico"` in `config.typ` and place the icon at that location. The icon must be a `.ico` file; use a site-root path starting with `/` so nested pages load it correctly.
