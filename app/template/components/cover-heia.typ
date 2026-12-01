// -------------------------------------------------------------------------
// File: template/components/cover-heia.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: HEIA-FR cover page component.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let cover-page-heia(title, authors, date, theme, subtitle: none, class: none, logo: none, cover-image: none) = {
  set page(header: none, footer: none)

  if logo == none {
    text(size: 14pt, weight: "bold", fill: theme.primary)[HEIA-FR]
  } else {
    image(logo, height: 13mm)
  }
  if cover-image != none {
    v(8mm)
    image(cover-image, width: 100%, height: 50mm, fit: "cover")
  }

  v(32mm)
  text(size: 28pt, weight: "bold", fill: theme.primary, title)
  if subtitle != none {
    v(3mm)
    text(size: 16pt, fill: theme.muted, subtitle)
  }

  v(16mm)
  block(
    width: 100%,
    fill: theme.accent,
    stroke: (left: 2pt + theme.primary),
    inset: 12pt,
    {
      if class != none { par(class) }
      if authors.len() > 0 { par(authors.join(", ")) }
      par(date)
    },
  )
  pagebreak()
}
