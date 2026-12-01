#import "template/main.typ": project

#show: project.with(
  title: "Product catalog caching",
  subtitle: "Technical project report",
  authors: ("Catalog team",),
  date: datetime(year: 2026, month: 11, day: 30),
  class: "Computer Science and Communication Systems",
  heia: true,
  cover: true,
  toc: true,
  tof: true,
  bibliography: true,
  bibliography-file: path("bibliography.bib"),
)

#include "example/report-body.typ"
