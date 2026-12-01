// -------------------------------------------------------------------------
// File: template/components/outlines.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Table of contents and table of figures components.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let table-of-contents() = {
  outline(indent: auto, depth: 3)
}

#let table-of-figures(lang) = {
  let title = if lang == "fr" { [Table des illustrations] } else { [List of figures] }
  outline(title: title, target: figure.where(kind: image))
}
