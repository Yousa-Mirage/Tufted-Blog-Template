/// Renders a blog index entry with a date column and linked title.
///
/// The `date` argument may be either a `datetime` value or preformatted
/// content. The `path` argument may include or omit a trailing slash.
///
/// - `date`: Date value or content shown in the date column.
/// - `path`: Destination URL for the entry title; a trailing slash is added
///   to directory paths, but not to files such as `CV.pdf` or `page.html`,
///   pure anchors such as `#intro`, or the query and anchor part of a URL.
/// - `title`: Linked title content.
///
/// Returns an HTML blog-entry element with separate date and title columns.
#let blog-entry(date: auto, path: str, title: str) = {
  // Insert the slash before any `?query` or `#anchor` suffix
  let base = path.split(regex("[?#]")).first()
  let suffix = path.slice(base.len())
  let href = if base == "" or base.ends-with("/") or base.split("/").last().contains(".") {
    path
  } else {
    base + "/" + suffix
  }

  let date_display = if type(date) == datetime {
    date.display()
  } else {
    date
  }

  html.div(
    class: "blog-entry",
    {
      html.div(
        class: "blog-entry-date",
        date_display,
      )
      html.div(
        class: "blog-entry-content",
        html.a(href: href, title),
      )
    },
  )
}
