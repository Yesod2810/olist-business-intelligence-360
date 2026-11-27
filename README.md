# Olist Business Intelligence 360°
### End-to-end SQL + Power BI portfolio project

> **Status: starter kit, not a finished dashboard.** This repository provides reproducible PostgreSQL raw-table definitions, SQL marts, data-quality checks, Power BI relationship specifications, example DAX, dashboard requirements, and a six-week delivery roadmap. It **does not** contain the Olist dataset, an executable `.pbix/.pbip`, screenshots of completed work, or validated business results.

## Business problem
How can an e-commerce marketplace improve decision-making across merchandise sales, repeat purchasing, and delivery performance using a trustworthy BI model?

### Analytic questions
1. How do delivered merchandise sales and average order value change over time?
2. Which categories, sellers, and customer states contribute most to GMV?
3. How often do buyers return for another delivered order?
4. Which delivered orders were late relative to the estimated delivery date?
5. How does delivery timeliness correlate with customer review scores?

## Stack
PostgreSQL (SQL transforms and QA) → Power BI Desktop (Power Query, star schema, DAX, reporting) → GitHub (documentation and source control).

## Source and license
- **Original source**: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Historical coverage**: roughly 100k orders, 2016–2018; NOT a live 2026 data feed.
- **Dataset license**: CC BY-NC-SA 4.0 — attribution, non-commercial use and share-alike conditions apply. See the license on the original data page. Do not repackage the raw CSVs here.
- The package's example code/documentation may be reused independently; it does not change the source data's license.

## Quickstart (Windows PowerShell, PostgreSQL psql CLI)
1. Install PostgreSQL, psql, and Power BI Desktop.
2. Download the Olist archive from Kaggle and extract the eight CSVs named in `sql/02_load_csv.psql` into `data/raw/`. The geography CSV is optional and not used in this MVP.
3. From repository root, run (adjust `postgres` username if yours differs):

```powershell
createdb -U postgres olist_bi
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/01_create_raw.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/02_load_csv.psql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/03_build_marts.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/04_data_quality.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/05_business_queries.sql
```

> `createdb` / `psql` must be on PATH; if not, invoke them using the PostgreSQL `bin` directory. **Do not rerun the COPY file on already-loaded tables** unless you've deliberately truncated them: it appends data.

4. In Power BI Desktop: **Home → Get data → PostgreSQL database**, server `localhost`, database `olist_bi`, choose **Import** and load these seven `mart` views:
   - `dim_date`, `dim_customer`, `dim_state`, `dim_product`, `dim_seller`
   - `fact_orders`, `fact_order_items`
   (Seven views in total.)
5. Rename these Power BI queries: `DimDate`, `DimCustomer`, `DimState`, `DimProduct`, `DimSeller`, `FactOrders`, `FactOrderItems`.
6. Configure relationships using `docs/DATA_MODEL.md`. Set `DimDate[date]` to **Date** and **Mark as date table**. Set numeric/date types and disable unnecessary Auto date/time tables.
7. Create measures one at a time from `dax/MEASURES.dax` and build the five report pages according to `docs/DASHBOARDS.md`.
8. QA against `sql/05_business_queries.sql`; only then add screenshots, insights and resume bullets.
9. Use **File → Save as → Power BI project (.pbip)** in Desktop and save the project inside `powerbi/`. Git-track project metadata but not machine-specific caches.

## Definitions / pitfalls
| KPI | Definition |
|---|---|
| Merchandise GMV (BRL) | Sum of item `price` for `delivered` orders; excludes freight |
| Delivered Sales Orders | Distinct orders with at least one item and `order_status='delivered'` |
| AOV | Merchandise GMV / delivered sales orders |
| On-time rate | Delivered date <= estimated date, among delivered orders with both dates |
| Repeat purchase rate | Customers with >=2 delivered orders / customers with >=1 delivered order **within current filters** |
| Average review | Mean of latest available review per delivered order (not per item) |

**Important:** Merchandise GMV is not recognized accounting revenue, payment volume, margin or profit. Orders can have multiple items, multiple payments and multiple reviews. Do not naively join all raw tables. Operative order KPIs are not sliced by product/seller in the default model; see `docs/DATA_MODEL.md`.

## Deliverable checklist
- [ ] Raw dataset downloaded and source credited
- [ ] SQL raw load and curated marts run successfully
- [ ] QA documented and row-grain tests passed
- [ ] Relationships checked in Power BI
- [ ] DAX measures benchmarked to SQL
- [ ] Five report pages built and cross-filtering tested
- [ ] Insights supported by exact numbers and limitations
- [ ] PBIP/PBIX and report screenshots exported
- [ ] README updated with real findings and screenshots
- [ ] CV/LinkedIn descriptions reflect *completed* features only

## Project structure
```text
olist_bi_portfolio_starter/
├── README.md
├── data/README.md          # Obtain original CSVs yourself; not redistributed
├── sql/
│   ├── 01_create_raw.sql
│   ├── 02_load_csv.psql
│   ├── 03_build_marts.sql
│   ├── 04_data_quality.sql
│   └── 05_business_queries.sql
├── dax/MEASURES.dax
├── docs/
│   ├── ROADMAP_VI.md
│   ├── DATA_MODEL.md
│   ├── DASHBOARDS.md
│   ├── POWER_BI_SETUP_VI.md
│   ├── KPI_DICTIONARY.md
│   ├── QA_AND_INTERVIEW.md
│   └── CV_AND_LINKEDIN.md
├── powerbi/                  # Save the actual PBIP/PBIX here later
└── screenshots/              # Add actual dashboard screenshots later
```
