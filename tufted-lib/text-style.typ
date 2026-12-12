/// Private OpenType feature tags marking text inside equations and raw text.
/// HTML ignores font features, so the markers never change the rendered output.
#let math-marker = "tfmt"
#let raw-marker = "tfrw"

/// Carry Typst text colors such as `#text(fill: red)[...]` into HTML output.
///
/// Each colored text run becomes a `typst-color` span carrying the color as a
/// CSS variable, so the stylesheet can adapt it to the light and dark themes.
/// Black is Typst's default fill and keeps following the site theme. Only solid
/// colors are supported; gradients and tilings are left unchanged.
///
/// An equation is colored as a whole, because a span inside MathML token
/// elements is invalid; text inside the equation is therefore skipped via a
/// private font feature marker. Raw text is skipped as well, so code keeps its
/// syntax highlighting and theme colors. Other targets keep Typst's native
/// rendering.
///
/// - `content`: Document content containing colored text.
///
/// Returns the content with the text color show rules applied.
#let template-text-style(content) = {
  show text: it => context {
    let fill = text.fill
    if (
      target() == "html"
        and type(fill) == color
        and fill != black
        and text.features.at(math-marker, default: 0) != 1
        and text.features.at(raw-marker, default: 0) != 1
    ) {
      html.span(class: "typst-color", style: "--typst-color: " + fill.to-hex(), it)
    } else {
      it
    }
  }

  show math.equation: it => context {
    let fill = text.fill
    if target() == "html" and type(fill) == color and fill != black {
      html.span(class: "typst-color", style: "--typst-color: " + fill.to-hex(), it)
    } else {
      it
    }
  }
  show math.equation: set text(features: ((math-marker): 1))
  show raw: set text(features: ((raw-marker): 1))

  content
}
