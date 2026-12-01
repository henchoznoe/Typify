#import "../template/themes/default.typ" as default-theme

#let report-summary(body, title: [Summary], keywords: ()) = {
  let theme = default-theme.theme
  block(
    width: 100%,
    fill: theme.accent,
    stroke: (left: 2pt + theme.link),
    inset: 12pt,
    breakable: true,
    {
      text(weight: "bold", fill: theme.primary, title)
      v(4pt)
      body
      if keywords.len() > 0 {
        v(4pt)
        text(fill: theme.muted, size: 9pt, keywords.join(" · "))
      }
    },
  )
}
