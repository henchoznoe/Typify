// -------------------------------------------------------------------------
// File: template/components/bibliography.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Bibliography generation for Typify template.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#let generate-bibliography(file) = {
  // Legacy string paths are relative to app/
  let source = if type(file) == str { path("../../" + file) } else { file }
  pagebreak(weak: true)
  std.bibliography(source, style: "ieee")
}
