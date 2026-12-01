// -------------------------------------------------------------------------
// File: template/components/footer.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Footer component for the Typify template.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let footer-content(authors, theme) = {
  line(length: 100%, stroke: 0.5pt + theme.border)
  v(4pt)
  set text(size: 8.5pt, fill: theme.muted)
  grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (left, right),
    authors.join(", "),
    context counter(page).display("1 / 1", both: true),
  )
}
