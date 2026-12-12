# Changelog

[中文版本](CHANGELOG.md)

## Develop

Development updates will be recorded here.

- Feature: Added web support for fonts set with `#text(font: ...)` and the `fonts` parameter for loading web font files or font stylesheets, falling back to the site font when a font is missing
- Feature: Added web support for text sizes set with `#text(size: ...)`, converted to `em` relative to the surrounding text
- Feature: Added web support for text colors set with `#text(fill: ...)`, with dark colors lightened automatically in dark mode
- Feature: Added article `tags` and index `tag-index` with automatic tag archives, sidebar navigation, article tag links, and mobile layouts (#53)
- Feature: Added `build.py watch` to start local preview and rebuild on save. (#56)
- Feature: Added full-text RSS content (#50)
- Feature: Added the `favicon` parameter for custom ICO tab icons, defaulting to `/assets/favicon.ico`
- Feature: Added an RSS subscription icon to the navigation bar when RSS is configured (#51)
- Feature: Added the `header-icons` parameter and `tufted.icon-link()` function to support custom SVG icon links in the navigation bar
- Fix: The "Copy MathML" hint on numbered equations now appears on the left instead of covering the equation number
- Fix: The code copy button falls back to another copy method on non-HTTPS pages where the Clipboard API is unavailable
- Fix: System files such as `.DS_Store` and `Thumbs.db` are no longer copied to the site or trigger automatic rebuilds
- Fix: `build.py assets` now also copies images and other resource files from `content/`
- Fix: The local preview server now listens on `127.0.0.1` only and is no longer exposed to the local network
- Fix: Removing `website-url` now also removes the previously generated `sitemap.xml` and `robots.txt`, keeping files of the same name placed in `content/`
- Fix: RSS generation errors now show the actual cause instead of mentioning the removed feedgen library
- Fix: Sitemap `lastmod` now uses the page `date`, and pages without a date no longer report the build time
- Fix: The `css` and `js-scripts` parameters also accept a single path string; fixed documentation examples whose single-element arrays lacked a trailing comma and were actually strings
- Fix: Table of contents entries no longer include footnote numbers and margin notes from headings, and the highlight moves back to the previous section when scrolling up
- Fix: Math, code, footnote numbers, and margin notes in headings no longer get the Latin heading style, and HTML elements are no longer inserted into MathML
- Fix: The code copy, back-to-top, and theme toggle buttons and the formula copy hint now follow the page language, and language codes such as `zh-CN` also get the Chinese RSS label
- Fix: The code copy button no longer stays on "Copied!" after repeated clicks, and recovers after a failed copy
- Fix: `blog-entry` no longer appends a slash to files such as `CV.pdf` or anchors such as `#intro`, and adds the slash before any anchor or query in other paths
- Fix: `mailto:`, `tel:`, and other non-web links no longer open in a new tab, and relative site paths starting with `http` are no longer treated as external links
- Fix: Builds now show Typst warnings (ignoring the experimental HTML export notice and missing web font warnings), and an error shared by several pages is shown only once
- Fix: Numbered block equations now show their numbers on the web, matching the numbers used in references
- Fix: Figure captions now follow the `numbering` and `supplement` settings, and no longer show a number when `numbering: none`
- Fix: Rich content in page `title`, `author`, and `description` no longer fails to compile and is converted to plain text in metadata; `og:title` falls back to the site title when no title is set
- Fix: Repeated references with `#footnote(<label>)` no longer fail to compile and link to the existing margin note
- Fix: Incremental builds now use the dependencies recorded by Typst, so pages rebuild after changes to a parent `index.typ`, images in subdirectories, or any other file they read; deleted pages and assets are removed from `_site/`, the sitemap, and RSS
- Fix: Canonical links, `og:url`, and sitemap entries for standalone pages such as `content/about.typ` now point to the actual `/about.html`, and non-ASCII paths are percent-encoded
- Fix: Relative site links starting with `../` and `.html` links with `#` anchors no longer open in a new tab
- Performance: Static assets are now synced incrementally, copying only new or changed files instead of recreating `_site/assets/` on every build
- Performance: Bundled and custom scripts, except the theme script, are now loaded with `defer` and no longer block rendering
- Performance: Pages are now compiled in parallel, cutting full build time for the example site by more than half
- Style: Improved native `quote` HTML output with left-aligned block quotes without quotation marks by default and a separate right-aligned attribution.
- Refactor: Organized navigation icons and bundled scripts under `assets/icons/` and `assets/scripts/`, preserving custom script paths
- Docs: Corrected the inheritance guide: `#show: template.with()` only affects the current page; use `#let template = template.with()` to pass changes to subpages
- Chore: The deploy workflow now pins Typst 0.15.x and avoids running deployments concurrently
- Chore: Added VS Code project settings to use Tinymist's HTML target and disable automatic PDF export on save

## v1.4.0

- Feature: Collapsed the table of contents into a left-side line indicator that expands on click, with active-section highlighting, narrow-screen support, and light/dark themes
- Feature: Rendered `#line()` as an HTML horizontal divider, preserving native PDF behavior
- Feature: Added the `margin-citations` parameter to show full entries of author-date citations (e.g. APA) in the margin (#24, @lukezed)
- Feature: Added syntax highlighting for Justfile, Mermaid, JSON5, and JSONC code blocks through custom Sublime syntax definitions
- Fix: Fixed the style of mathematical formulas in paragraph blocks (#43, @karuboniru)
- Fix: Fixed the blog index width on mobile devices (#45, @karuboniru)
- Fix: Constrained wide tables to the main column with horizontal scrolling when needed
- Fix: Removed the space occupied by standalone `margin-note` elements in desktop body text, preventing extra blank lines below headings
- Fix: Improved sidenote positioning and nested layouts to prevent overlapping nested notes (#44, @karuboniru)
- Fix: Preserved Chinese punctuation before margin citations

## v1.3.0

- feat: support HTML MathML formula output with Typst 0.15 and later while keeping SVG formula styles compatible with older versions ([#40](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/40))
- feat: add click-to-copy MathML support for inline and block formulas
- fix: fix centering and width display for `tufted.full-width()`

## v1.2.0

- feat: show author, date, and optional extra information below the first level-one heading of articles ([#35](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/35), [@tortrixx](https://github.com/tortrixx))
- feat: Added `tufted.blog-entry()` function to generate blog index entries with date columns. For a preview of the effect, see [Blog Page](https://tufted-blog.pages.dev/Blog/)
- feat: optimize image loading logic by converting images to static resources and enabling lazy loading by default ([#31](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/31), [@CST-Cat](https://github.com/CST-Cat))
- fix: optimize the display of the table of contents ([#39](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/39), [@CST-Cat](https://github.com/CST-Cat))
- fix: rename the back-to-top button DOM identifiers to avoid accidental blocking
- fix: Excluded `CHANGELOG.md` and `CHANGELOG_en.md` from template-sync

## v1.1.0

Development updates will be recorded here.

- feat: introduce an auto-update workflow based on [actions-template-sync](https://github.com/marketplace/actions/actions-template-sync) ([#28](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/28), [@HerveyB3B4](https://github.com/HerveyB3B4))
- feat: add back-to-top button ([#32](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/32))
- feat: add blog entry function to display blog entries on the blog index page (thanks [@etiennebacher](https://github.com/etiennebacher))
- feat: automatically generate table of contents for pages with ≥3 secondary headings
- fix: fix theme toggle issue where reopening the webpage automatically follows the system theme instead of the last manually selected theme
- refactor: move theme toggle button element from JS script to Typst generation (thanks [@etiennebacher](https://github.com/etiennebacher))
- chore: use biome for code linting and formatting

## v1.0.0

- feat: open external links and PDF links in new tabs ([#15](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/15), [@yanwenwang24](https://github.com/yanwenwang24))
- feat: add rich SEO metadata support, see [website configuration](https://tufted-blog.pages.dev/Docs/website-config-en/) ([#16](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/16), [#17](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/17), [@yanwenwang24](https://github.com/yanwenwang24))
- feat: add RSS subscription support, see [website configuration](https://tufted-blog.pages.dev/Docs/website-config-en/) ([#19](https://github.com/Yousa-Mirage/Tufted-Blog-Template/pull/19), [@ghost-him](https://github.com/ghost-him))
- **BREAKING**: use `website-title` parameter in `config.typ` to set the website title; use `title` parameter for individual page titles
- style: unify the display of `table` and `figure>table`, centering and automatically adjusting column widths
- fix: old files were not cleaned during forced builds
- refactor: update minimum supported Python version to 3.10
- refactor: `tufted-web` template functions in `tufted-lib/tufted.typ`
  - Hardcode the default CSS and JS inside the function, and the parameters are only used to receive custom files
  - Hardcode `icon` to `/assets/favicon.ico` inside the function
  - **BERAKING**: Removed the `icon` and `page-path` parameters, and changed the default value of `lang` to `zh`

## v0.5.0

- feat: optimize sidebar display on mobile ([#14](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/14)), adding a gray background to sidebar content, and:
  - `footnote` is collapsed by default on mobile and can be expanded by clicking the number
  - `marginnote`, `figure-caption` are expanded by default on mobile
- style: slightly reduce the top and bottom margins of the `article` element
- fix: resolve issue where inline math was affected by `p { text-indent: 2em; }` ([#12](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/12))
- fix: fix unnecessary scrollbar when content height is insufficient ([#13](https://github.com/Yousa-Mirage/Tufted-Blog-Template/issues/13))
- fix: correct display position of math on mobile
- fix: prevent images from being stretched and not centered on mobile

## v0.4.0

- feat: fine-tune the position of toggle buttons, increasing the distance from the right edge
- style: center images and tables in the main column by default
- fix: solve inconsistent thickness of link underlines
- fix: fix `#quote-box()` exceeding the main column width
- chore: migrate GitHub Actions workflow from Makefile to uv

## v0.3.0

- feat: upgrade dark mode with a new toggle button and comprehensive visual optimizations
- feat: add horizontal scrollbar for long math blocks
- feat: improve horizontal scrolling experience for code blocks
- refactor: merge `assets/copy-code.js` and `assets/line-numbers.js` into `assets/code-blocks.js`
- refactor: integrate custom styles from `assets/custom.css` into `assets/tufted.css` and clear `assets/custom.css`

## v0.2.0

- feat: support custom website header and footer elements; see [demo site](https://tufted-blog.pages.dev/) for examples ([@batkiz](https://github.com/batkiz))
- feat: add cross-reference navigation
- style: optimize table border styles to generate elegant HTML tables; see [demo site](https://tufted-blog.pages.dev/Docs/typst-example/#tbl1) for examples
- style: improve display of block-level math
- fix: fix math display issues in Firefox
- fix: ensure footer always stays at the bottom of the page
- refactor: integrate `tufted` source code directly into the project
- refactor: use `#html.script()` to embed JS scripts for easy extension ([@batkiz](https://github.com/batkiz))

## v0.1.1

- feat: optimize dark mode appearance

## v0.1.0

- feat: initial release
