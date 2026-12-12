#import "layout.typ": margin-note

/// Apply HTML-specific rendering for figures, captions, images, and tables.
///
/// Tables are wrapped in a scroll container, captions are moved into margin
/// notes, and raster images receive lazy-loading attributes in HTML output.
/// Other output targets retain Typst's original rendering.
///
/// - `content`: Document content to transform.
///
/// Returns the content with figure-related show rules applied.
#let template-figures(content) = {
  // Constrain HTML tables to the text column and let wide tables scroll.
  show table: it => if target() == "html" {
    html.div(class: "table-scroll", it)
  } else {
    it
  }

  // Redefine figure caption to use marginnote. Like Typst's native caption, the
  // supplement and number are omitted when the figure has no numbering.
  show figure.caption: it => if target() == "html" {
    html.span(class: "marginnote sidenote-caption", role: "note", {
      if it.numbering != none {
        if it.supplement not in (none, []) { it.supplement + sym.space.nobreak }
        it.counter.display(it.numbering)
        it.separator
      }
      it.body
    })
  } else {
    it
  }

  // Add lazy-loading related attributes to raster images in HTML output.
  show image: it => context {
    if target() == "html" and type(it.source) == str {
      let alt = if it.alt == none { "" } else { it.alt }

      let dims = measure(it)
      let img-w = int(dims.width.pt())
      let img-h = int(dims.height.pt())

      // When use scale to resize an image (e.g., `width: 50%`),
      // the measured dimensions are zero.
      // `layout` is not available when exporting to HTML.
      if img-w > 0 and img-h > 0 {
        html.img(
          src: it.source,
          alt: alt,
          loading: "lazy",
          decoding: "async",
          width: img-w,
          height: img-h,
        )
      } else {
        html.img(
          src: it.source,
          alt: alt,
          loading: "lazy",
          decoding: "async",
        )
      }
    } else {
      it
    }
  }

  // Redefine figure itself
  show figure: it => if target() == "html" {
    html.figure({
      it.caption
      it.body
    })
  } else {
    it
  }

  content
}
