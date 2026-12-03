# Olist Business Intelligence 360°

An end-to-end business intelligence portfolio project built using PostgreSQL, SQL, Power BI and DAX.

## Project Objective

Analyze historical e-commerce sales, customer purchasing behavior and delivery performance.

## Business problem

How can an e-commerce marketplace improve decision-making across merchandise sales, repeat purchasing, and delivery performance using a trustworthy BI model?

### Analytic questions

1. How do delivered merchandise sales and average order value change over time?
2. Which categories, sellers, and customer states contribute most to GMV?
3. How often do buyers return for another delivered order?
4. Which delivered orders were late relative to the estimated delivery date?
5. How does delivery timeliness correlate with customer review scores?

## Executive Dashboard Preview

![Executive Overview](screenshots/01_executive_overview.png)

## Key Business Insights

### Insight 1 — Sales Concentration

- Finding: Health & beauty is the largest merchandise category, but sales are broadly diversified.
- Evidence: Delivered merchandise GMV is R$13.22 million across 96,478 orders; health & beauty contributes R$1.23 million (9.33%), and the top five categories contribute 43.83%.
- Recommendation: Prioritize the leading categories while retaining a broad assortment strategy, since no single category dominates overall GMV.

### Insight 2 — Customer Retention

- Finding: Repeat purchasing is currently limited.
- Evidence: 3.00% of customers with delivered orders are repeat customers (2,801 of 93,358 customers).
- Recommendation: Create targeted post-purchase campaigns for first-time buyers to increase repeat order frequency.

### Insight 3 — Delivery Performance

- Finding: Most delivered orders meet their estimated delivery date.
- Evidence: 89,936 of 96,470 orders with valid deadline fields were delivered on time, for an on-time delivery rate of 93.23%.
- Recommendation: Investigate the remaining 6.77% for carrier, state, seller, and delay patterns, while protecting the processes that already meet deadlines.

## Dashboard Gallery

### 01 — Executive Overview

![Executive Overview](screenshots/01_executive_overview.png)

### 02 — Sales & Product Analytics

![Sales Analytics](screenshots/02_sales_product.png)

### 03 — Customer & Retention

![Customer Analytics](screenshots/03_customer_retention.png)

### 04 — Delivery & Experience

![Delivery Analytics](screenshots/04_delivery_experience.png)

### 05 — Data Quality & Methodology

![Data Quality](screenshots/05_data_quality.png)

## SQL vs DAX Validation

| Metric | SQL | Power BI | Result |
| --- | ---: | ---: | --- |
| GMV | R$13,221,498.11 | R$13,221,498.11 | Match |
| Delivered Orders | 96,478 | 96,478 | Match |
| AOV | R$137.04 | R$137.04 | Match |
| Repeat Customer Rate | 3.00% | 3.00% | Match |
| On-Time Delivery Rate | 93.23% | 93.23% | Match |

## Quickstart (Windows PowerShell, PostgreSQL psql CLI)

1. Install PostgreSQL, psql, and Power BI Desktop.
2. Download the Olist archive from Kaggle and extract the eight CSVs named in `sql/02_load_csv.psql` into `data/raw/`. The geography CSV is optional and not used in this MVP.
3. From repository root, run (adjust `postgres` username if yours differs):

```powershell
createdb -h localhost -p 6000 -U postgres olist_bi
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/01_create_raw.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/02_load_csv.psql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/03_build_marts.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/04_data_quality.sql
psql -h localhost -p 6000 -U postgres -d olist_bi -v ON_ERROR_STOP=1 -f sql/05_business_queries.sql
```

> `createdb` / `psql` must be on PATH; if not, invoke them using the PostgreSQL `bin` directory. **Do not rerun the COPY file on already-loaded tables** unless you've deliberately truncated them: it appends data.

4. In Power BI Desktop: **Home → Get data → PostgreSQL database**, server `localhost:6000`, database `olist_bi`, choose **Import** and load these seven `mart` views:
   - `dim_date`, `dim_customer`, `dim_state`, `dim_product`, `dim_seller`
   - `fact_orders`, `fact_order_items`
   (Seven views in total.)
5. Rename these Power BI queries: `DimDate`, `DimCustomer`, `DimState`, `DimProduct`, `DimSeller`, `FactOrders`, `FactOrderItems`.
6. Configure relationships using `docs/DATA_MODEL.md`. Set `DimDate[date]` to **Date** and **Mark as date table**. Set numeric/date types and disable unnecessary Auto date/time tables.
7. Create measures one at a time from `dax/MEASURES.dax` and build the five report pages according to `docs/DASHBOARDS.md`.
8. QA against `sql/05_business_queries.sql`; only then add screenshots, insights and resume bullets.
9. Use **File → Save as → Power BI project (.pbip)** in Desktop and save the project inside `powerbi/`. Git-track project metadata but not machine-specific caches.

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

## Data Pipeline

```mermaid
flowchart TD
   A["Olist CSV Dataset"] --> B["PostgreSQL Raw Tables"]
   B --> C["SQL Transformations"]
   C --> D["Data Marts: Facts & Dimensions"]
   D --> E["Power BI Semantic Model"]
   E --> F["DAX Measures"]
   F --> G["5 Interactive Dashboards"]
   C --> H["SQL Quality & KPI Validation"]
   H -.-> F
```

## Star Schema

![Power BI Star Schema](screenshots/06_star_schema.png)

## Technology Stack

- PostgreSQL (SQL transforms and QA)
- SQL
- Power BI Desktop (Power Query, star schema, DAX, reporting)
- Power Query
- DAX
- Git and GitHub (documentation and source control)

## Source and license

- **Original source**: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Historical coverage**: roughly 100k orders, 2016–2018; NOT a live 2026 data feed.
- **Dataset license**: CC BY-NC-SA 4.0 — attribution, non-commercial use and share-alike conditions apply. See the license on the original data page. Do not repackage the raw CSVs here.
- The package's example code/documentation may be reused independently; it does not change the source data's license.