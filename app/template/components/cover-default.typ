// -------------------------------------------------------------------------
// File: template/components/cover-default.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Default professional cover page - clean and minimal design.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let cover-page-default(title, authors, date, theme, subtitle: none, class: none, logo: none, cover-image: none) = {
  set page(header: none, footer: none)

  if logo != none { image(logo, height: 13mm) }
  if cover-image != none { image(cover-image, width: 100%, height: 50mm, fit: "cover") }

  v(44mm)
  line(length: 30mm, stroke: 2pt + theme.link)
  v(12mm)
  text(size: 32pt, weight: "bold", fill: theme.primary, title)
  if subtitle != none {
    v(2mm)
    text(size: 16pt, fill: theme.muted, subtitle)
  }

  v(18mm)
  if authors.len() > 0 { text(weight: "bold", authors.join(" · ")) }
  if class != none {
    v(2mm)
    text(fill: theme.muted, class)
  }
  v(2mm)
  text(fill: theme.muted, date)
  pagebreak()
}
