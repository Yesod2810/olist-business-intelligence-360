# QA test matrix + Interview prep

## Acceptance tests (fill actual results after dataset import)

| Test | Expected | Actual | Pass? |
|---|---|---|---|
| raw.orders = mart.fact_orders row count | 0 difference | TODO | TODO |
| raw.order_items = mart.fact_order_items row count | 0 difference | TODO | TODO |
| raw order_id duplicates | 0 | TODO | TODO |
| raw order line natural key duplicates | 0 | TODO | TODO |
| orphan order line → order | 0 or explained | TODO | TODO |
| orphan orders → customer | 0 or explained | TODO | TODO |
| dimension product IDs unique | 0 duplicates | TODO | TODO |
| dimension seller IDs unique | 0 duplicates | TODO | TODO |
| selected monthly GMV SQL vs Power BI | match to cent | TODO | TODO |
| delivered order SQL vs Power BI | exact match | TODO | TODO |
| overall on-time rate SQL vs Power BI | exact within rounding | TODO | TODO |
| Power BI page category filter does not affect operations facts | documented | TODO | TODO |
| date filtering applies to both fact tables | yes | TODO | TODO |

## Questions recruiters may ask
1. Why two fact tables? Different business grains: order-level delivery KPIs vs line-level merchandise sales. Prevents fan-out when combining item and payment/review rows.
2. Why `customer_unique_id`? `customer_id` is order-specific; unique ID connects repeat orders to same buyer.
3. Why `COUNT(DISTINCT order_id)`? Items introduce multiple rows per order.
4. Why star schema and single-direction? Predictable filters, dimensions for slicing, facts for aggregation; fewer ambiguous paths.
5. Why not profit? COGS, returns and commercial fees are not available.
6. How did you validate DAX? Cross-check aggregates in PostgreSQL and filter-context tests.
7. Could late delivery *cause* low rating? Descriptive association only; confounding not ruled out.
8. What are temporal limitations? Dataset is historic, snapshots at dataset extraction, some partial edge months.

## Evidence-based insights template
- **Finding**: `[e.g. category X represented Y% of delivered merchandise GMV in YYYY]`.
- **Proof**: SQL query, screenshot, dashboard filter, metric definition.
- **Implication**: `[why leadership should care]`.
- **Action**: `[priority that is feasible given data]`.
- **Qualification**: `[missing fields, limitations, confidence]`.

DO NOT fabricate data quality pass results, GMV, performance improvements, model optimisations or business outcomes.
