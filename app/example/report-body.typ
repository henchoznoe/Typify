#import "../lib/alerts.typ": warning
#import "../lib/code.typ": code-frame
#import "../lib/report.typ": report-summary

#report-summary(keywords: ("Caching", "Latency", "HTTP"))[
  The catalog team added a cache to speed up repeated product lookups. This
  example shows how to measure latency and check that responses stay consistent
  after an update.
]

= Context and objective

The catalog was rebuilding the same product details on every request. The goal
is to bring the 95th-percentile latency for repeated reads below 50 ms using
the same dataset.

= Design

The service checks the cache first. On a miss, it reads from the database and
stores the response for 60 seconds. @fig:cache shows the flow. The time limit
follows the HTTP caching principle of freshness @rfc9111.

#let node(label) = block(
  width: 100%,
  fill: rgb("#EDF4F8"),
  stroke: 0.5pt + rgb("#CBD8DF"),
  radius: 4pt,
  inset: 8pt,
  align(center, label),
)

#figure(
  grid(
    columns: (1fr, auto, 1fr, auto, 1fr),
    column-gutter: 8pt,
    align: horizon,
    node[Client], [→], node[Service and cache], [→], node[Database],
  ),
  kind: image,
  caption: [Read path. The service queries the database on a cache miss.],
) <fig:cache>

= Implementation

The following excerpt shows how the service retrieves a product.

```python
def get_product(product_id):
    cached = cache.get(product_id)
    if cached is not None:
        return cached

    product = catalog.find(product_id)
    cache.set(product_id, product, ttl=60)
    return product
```

Use `code-frame` to add a file name and line numbers when you need to cite
specific lines.

#code-frame(title: "cache.py", lang: "python", numbers: true)[
  ```python
  def update_product(product_id, changes):
      catalog.update(product_id, changes)
      cache.delete(product_id)
  ```
]

#pagebreak()

= Verification and results

The test compares 1,000 repeated reads with and without the cache. Each run
uses the same catalog and number of users. @tab:results contains simulated
data to illustrate how to present the measurements.

#figure(
  table(
    columns: (1fr, auto, auto),
    table.header([Measurement], [Without cache], [With cache]),
    [Median latency], [85 ms], [18 ms],
    [95th-percentile latency], [148 ms], [43 ms],
    [Database reads], [1,000], [56],
  ),
  caption: [Illustrative results for 1,000 reads.],
) <tab:results>

#warning(title: "Test limitation")[
  Requests spread across more products would have a lower cache hit rate.
  Measure that workload separately before deployment.
]

= Conclusion

The example brings 95th-percentile latency below the 50 ms target. The next
step is to test less repetitive requests and verify that reads stay consistent
during a concurrent update.
