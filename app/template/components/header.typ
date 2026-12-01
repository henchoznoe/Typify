// -------------------------------------------------------------------------
// File: template/components/header.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Header component for the Typify template.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let header-content(title, date, theme, logo: none) = {
  set text(size: 8.5pt, fill: theme.muted)
  grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (left + horizon, right + horizon),
    if logo == none { title } else { image(logo, height: 8mm) },
    if logo == none { date } else { title },
  )
  v(4pt)
  line(length: 100%, stroke: 0.5pt + theme.border)
}
