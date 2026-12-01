// -------------------------------------------------------------------------
// File: lib/code.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-01
// Description: Advanced code block component with headers and styling.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#import "../template/config.typ": font-code
#import "../template/themes/default.typ" as default-theme

#let code-style(theme, body) = {
  show raw.where(block: true): set text(font: font-code, size: 9pt)
  show raw.where(block: true): set block(
    width: 100%,
    fill: theme.code-background,
    stroke: 0.5pt + theme.border,
    radius: 4pt,
    inset: (x: 10pt, y: 8pt),
    breakable: true,
  )
  body
}

#let code-panel(content, title, theme) = {
  if title != none {
    block(
      width: 100%,
      fill: theme.code-header,
      stroke: 0.5pt + theme.border,
      radius: (top: 4pt),
      inset: (x: 10pt, y: 6pt),
      sticky: true,
      below: 0pt,
      text(size: 9pt, weight: "bold", fill: theme.primary, title),
    )
  }
  block(
    width: 100%,
    fill: theme.code-background,
    stroke: 0.5pt + theme.border,
    radius: if title == none { 4pt } else { (bottom: 4pt) },
    inset: (x: 10pt, y: 8pt),
    breakable: true,
    content,
  )
}

#let code-frame(code, title: none, lang: none, numbers: false, theme: default-theme.theme) = {
  let content = if type(code) == str { raw(code, lang: lang, block: true) } else { code }
  show raw: set text(font: font-code, size: 9pt)
  show raw.where(block: true): set block(fill: none, stroke: none, inset: 0pt, radius: 0pt)

  if numbers {
    show raw.line: line => {
      box(width: 2.6em, text(fill: theme.muted, size: 8pt, str(line.number)))
      line.body
    }
    code-panel(content, title, theme)
  } else {
    code-panel(content, title, theme)
  }
}
