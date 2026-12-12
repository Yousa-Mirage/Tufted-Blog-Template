/// Create an accessible link that displays a monochrome SVG as a theme-aware icon.
///
/// The icon is applied as a CSS mask, so its original SVG colors are ignored and
/// the icon inherits the navigation foreground color. The resulting link uses
/// the shared navigation icon styles and can be placed in `header-icons`.
///
/// - `url`: Destination of the link, such as an HTTPS URL or `mailto:` address.
/// - `icon`: Site-root path or HTTPS URL of the SVG file.
/// - `label`: Accessible name and hover tooltip for the link.
///
/// Returns an HTML anchor element with the `nav-icon custom-icon-link` classes.
///
/// ```typst
/// tufted.icon-link(
///   url: "https://github.com/yourname",
///   icon: "/assets/icons/github.svg",
///   label: "GitHub",
/// )
/// ```
#let icon-link(url: none, icon: none, label: none) = {
  assert(type(url) == str, message: "url must be a string")
  assert(type(icon) == str, message: "icon must be a string")
  assert(type(label) == str, message: "label must be a string")
  assert(
    icon.starts-with("/") or icon.starts-with("https://"),
    message: "icon must be a site-root path or an https URL",
  )

  html.elem(
    "a",
    attrs: (
      href: url,
      class: "nav-icon custom-icon-link",
      style: "--nav-icon: url(\"" + icon + "\")",
      aria-label: label,
      title: label,
    ),
    "",
  )
}

/// Open external and non-HTML resource links in a new browser tab.
///
/// HTTP(S) destinations, and resource destinations whose last path segment has
/// a file extension other than `.html` (such as `CV.pdf`), receive
/// `target="_blank"` and safe `rel` attributes. Internal pages, including
/// relative ones like `../Docs/`, anchors, other schemes such as `mailto:` and
/// `tel:`, and non-string destinations keep their original rendering.
///
/// - `content`: Document content containing links.
///
/// Returns the content with the link show rule applied.
#let template-links(content) = {
  // Open external links and non-web resources in a new tab
  show link: it => {
    if type(it.dest) == str {
      // 1. Determine whether it is an external web link
      let is-external = (
        it.dest.match(regex("^(?i)https?://")) != none or it.dest.starts-with("//")
      )

      // 2. Other schemes (mailto:, tel:, ...) are handled by the browser or another app
      let has-scheme = it.dest.match(regex("^[a-zA-Z][a-zA-Z0-9+.-]*:")) != none

      // 3. Determine whether it is a "non-web page resource"
      let name = it.dest.split("#").first().split("?").first().split("/").last()
      let is-resource = (
        not has-scheme and name.contains(".") and name != "." and name != ".." and not name.ends-with(".html")
      )

      if is-external or is-resource {
        html.a(
          href: it.dest,
          target: "_blank",
          rel: ("noopener", "noreferrer"),
          it.body,
        )
      } else {
        it // Internal page link (.html) or anchor link (#top), keep as is
      }
    } else {
      it // Internal reference object, keep as is
    }
  }

  content
}
