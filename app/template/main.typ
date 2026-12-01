// -------------------------------------------------------------------------
// File: template/main.typ
// Authors : Noé Henchoz & Yoan Gilliand
// Date: 2025-12-02
// Description: Core layout definition for the Typify template.
// License: MIT
// Copyright: (c) 2025 Noé Henchoz & Yoan Gilliand
// -------------------------------------------------------------------------

#import "config.typ": font-code, font-main
#import "themes/default.typ" as default-theme
#import "themes/heia.typ" as heia-theme
#import "../lib/code.typ": code-style
#import "components/header.typ": header-content
#import "components/footer.typ": footer-content
#import "components/cover-heia.typ": cover-page-heia
#import "components/cover-default.typ": cover-page-default
#import "components/outlines.typ": table-of-contents, table-of-figures
#import "components/bibliography.typ": generate-bibliography

#let project(
  title: "Typify Document",
  authors: (),
  date: datetime.today(),
  date-format: "[day].[month].[year]",
  header: true,
  footer: true,
  toc: false,
  tof: false,
  cover: false,
  heia: false,
  subtitle: none,
  class: none,
  classe: none,
  bibliography: false,
  bibliography-file: "bibliography.bib",
  lang: "en",
  logo: none,
  cover-image: none,
  body,
) = {
  let theme = if heia { heia-theme.theme } else { default-theme.theme }
  let author-list = if type(authors) == str {
    if authors == "" { () } else { (authors,) }
  } else {
    authors
  }
  let formatted-date = if type(date) == datetime { date.display(date-format) } else { date }

  set document(author: author-list, title: title)
  set text(font: font-main, lang: lang, size: 10.8pt)
  set par(leading: 0.65em, spacing: 0.85em)

  set page(
    paper: "a4",
    margin: (top: 28mm, bottom: 26mm, x: 24mm),
    header: if header {
      header-content(title, formatted-date, theme, logo: logo)
    },
    footer: if footer {
      footer-content(author-list, theme)
    },
  )

  show link: set text(fill: theme.link)
  show link: underline
  show raw: set text(font: font-code)
  show: if heia { content => content } else { code-style.with(theme) }

  set heading(numbering: "1.1")
  show heading: set text(fill: theme.primary)
  show heading.where(level: 1): set text(size: 17pt, weight: "bold")
  show heading.where(level: 2): set text(size: 13pt, weight: "bold")
  show heading.where(level: 3): set text(size: 11pt, weight: "bold")

  set table(stroke: 0.5pt + theme.border, inset: (x: 9pt, y: 7pt))
  show table.cell: it => {
    if it.y == 0 {
      set table.cell(fill: theme.accent)
      set text(fill: theme.primary, weight: "bold")
      it
    } else {
      it
    }
  }

  if cover {
    let render-cover = if heia { cover-page-heia } else { cover-page-default }
    render-cover(
      title, author-list, formatted-date, theme,
      subtitle: subtitle,
      class: if class == none { classe } else { class },
      logo: logo,
      cover-image: cover-image,
    )
  }

  if toc or tof {
    if toc { table-of-contents() }
    if tof { table-of-figures(lang) }
    pagebreak(weak: true)
  }
  body
  if bibliography { generate-bibliography(bibliography-file) }
}
