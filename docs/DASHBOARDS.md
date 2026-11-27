# Dashboard specification (16:9, 5 pages)

## Design system
- Canvas 1280×720 (16:9), off-white `#F8FAFC`, white cards `#FFFFFF`, slate/navy `#0F172A`.
- Primary chart accent `#2563EB`, secondary `#0EA5E9`, good `#0F766E`, warning `#D97706`, negative `#B91C1C`.
- Font: Segoe UI. Titles 22–26 pt; section headers 14–16 pt; KPI numbers 25–32 pt; labels 10–12 pt.
- Top global title/description; left or top consistent navigation; 12px layout rhythm, clean white space.
- Must have data-source line: `Historical Olist dataset | 2016–2018 | BRL | Merchandise GMV excluding freight`.

## Page 01 — Executive Overview
- Business decision: Is sales performance strengthening and where?
- Cards: GMV (BRL), Delivered Sales Orders, AOV (BRL), GMV YoY (%), Repeat Customer Rate (%).
- Visuals: monthly GMV line + previous year comparison; bar of top 10 categories by GMV; customer state bar; GMV MoM waterfall or column.
- Filters: Year, Month, State. Drill-through to category/seller.
- Note partial months for fair trend analysis.

## Page 02 — Sales & Product Analytics
- Business decision: Which categories and sellers deserve focus?
- Cards: GMV, Delivered Sales Orders, AOV, Freight Charged (BRL).
- Visuals: Pareto-style category share, seller ranking, category × state matrix, category YoY trend.
- Filters: Date, Product Category, Seller, Customer State. Show totals and percentages.

## Page 03 — Customer & Retention
- Business decision: Are buyers returning?
- Cards: Customers With Delivered Orders, Repeat Customers, Repeat Customer Rate (%).
- Visuals: first purchase month cohorts (stretch); buyer-order distribution via SQL; customer state ranking; monthly new vs returning (stretch).
- Scope: repeat rate within currently selected data; this is NOT a causal churn model.
- Filters: Date, Customer State. Don't mix product/seller filters with FactOrders-based retention metrics.

## Page 04 — Delivery & Experience
- Business decision: Where is delivery missing expectations?
- Cards: Delivered Orders, On Time Delivery Rate (%), Avg Delivery Days, Avg Review Score.
- Visuals: monthly late-delivery trend, on-time vs late count, distribution by customer state, average review score by on-time vs late.
- Slicers only: Date, State; no category/seller unless you redesign calculations.
- Footnote: association between delivery and rating does not prove causation.

## Page 05 — Data Quality & Methodology
- Business decision: Can stakeholders trust the metrics?
- KPI definitions; data period; source lineage; source row counts; missing date/review counts; excluded statuses; SQL QA outcome.
- Visuals: transparent process diagram and simple profiling tables.
- Clearly state why merchandise GMV does not equal total payments / company profit.

## Interaction checklist
- Persistent navigation across all five pages.
- Consistent slicers per page, reset-filter control, useful tooltip pages, one drillthrough.
- Accessible high contrast; use text + direction, never color alone.
- Mobile layout optional; avoid excessive visuals / animations.
- At least three insights with real verified counts after SQL + Power BI QA.
