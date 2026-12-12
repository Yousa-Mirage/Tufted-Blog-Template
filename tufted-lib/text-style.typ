/// Private OpenType feature tags marking text inside equations and raw text.
/// HTML ignores font features, so the markers never change the rendered output.
#let math-marker = "tfmt"
#let raw-marker = "tfrw"

/// Typst's default text size, which CSS renders as the surrounding text size.
#let base-size = 11pt
/// Typst renders raw text at 0.8em of the surrounding text by default.
#let raw-scale = 0.8

/// Carry Typst text styles into HTML output: colors such as
/// `#text(fill: red)[...]` and sizes such as `#text(size: 1.5em)[...]`.
///
/// Each styled text run becomes a span. Colors are carried as a CSS variable on
/// a `typst-color` span, so the stylesheet can adapt them to the light and dark
/// themes. Black is Typst's default fill and keeps following the site theme.
/// Only solid colors are supported; gradients and tilings are left unchanged.
///
/// Sizes become `em` relative to the enclosing HTML element, whose own size is
/// set by CSS. Absolute sizes are interpreted relative to Typst's 11pt default,
/// e.g. `14pt` becomes `1.273em`. Typst's built-in heading scale is dropped,
/// because CSS already sizes HTML headings.
///
/// An equation is styled as a whole, because a span inside MathML token
/// elements is invalid; text inside the equation is therefore skipped via a
/// private font feature marker. Raw text keeps its syntax highlighting and
/// theme colors. Inline raw text scales with its surroundings, while code blocks
/// keep their CSS size so line numbers stay aligned. Other targets keep Typst's
/// native rendering.
///
/// - `content`: Document content containing styled text.
///
/// Returns the content with the text style show rules applied.
#let template-text-style(content) = {
  show text: it => context {
    if target() != "html" or text.features.at(math-marker, default: 0) == 1 {
      return it
    }
    // Raw marker: 1 for inline raw text, 2 for code blocks.
    let raw = text.features.at(raw-marker, default: 0)
    let in-raw = raw != 0
    let fill = text.fill
    let colored = not in-raw and type(fill) == color and fill != black
    // Raw text is already 0.8em in Typst, while CSS sizes the code element.
    let scale = text.size / if in-raw { base-size * raw-scale } else { base-size }

    let styles = ()
    if colored { styles.push("--typst-color: " + fill.to-hex()) }
    if raw != 2 and calc.abs(scale - 1) > 0.001 {
      styles.push("font-size: " + str(calc.round(scale, digits: 3)) + "em")
    }

    if styles.len() == 0 {
      it
    } else {
      html.span(..if colored { (class: "typst-color") }, style: styles.join("; "), it)
    }
  }

  show math.equation: it => context {
    if target() != "html" { return it }
    let fill = text.fill
    let colored = type(fill) == color and fill != black
    let scale = text.size / base-size

    let styles = ()
    if colored { styles.push("--typst-color: " + fill.to-hex()) }
    if calc.abs(scale - 1) > 0.001 {
      styles.push("font-size: " + str(calc.round(scale, digits: 3)) + "em")
    }

    if styles.len() == 0 {
      it
    } else {
      html.span(..if colored { (class: "typst-color") }, style: styles.join("; "), it)
    }
  }
  show math.equation: set text(features: ((math-marker): 1))
  show raw: set text(features: ((raw-marker): 1))
  show raw.where(block: true): set text(features: ((raw-marker): 2))
  // HTML headings are sized by CSS; drop Typst's built-in heading scale.
  show heading: set text(size: base-size)

  content
}
