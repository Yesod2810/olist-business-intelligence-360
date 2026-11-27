# Huong dan thiet lap Power BI Desktop

1. Cai PostgreSQL + Power BI Desktop (Windows); tao database `olist_bi` theo README.
2. Chay SQL `01`, sau do `02` (import CSV), `03` (mart views), `04` (QA), `05` (benchmark).
3. Mo Power BI Desktop > Home > Get data > PostgreSQL database.
4. Server: `localhost`; Database: `olist_bi`; mode `Import` (nho so lieu va report su dung dataset lich su).
5. Trong Navigator, chon schema `mart`: `dim_date`, `dim_customer`, `dim_state`, `dim_product`, `dim_seller`, `fact_orders`, `fact_order_items` (7 views).
6. Click **Transform data**; doi ten query sang PascalCase khong co underscore: `DimDate`, `DimCustomer`, `DimState`, `DimProduct`, `DimSeller`, `FactOrders`, `FactOrderItems`.
7. Xac nhan `date`, `order_date`, `delivered_date`, `estimated_delivery_date` la Date; `item_price_brl`, `freight_value_brl`, `payment_value_brl`, `delivery_days` la Decimal; keys la Text. Click **Close & Apply**.
8. Model view: xoa any auto relationships sai; tao 8 relationship nhu `docs/DATA_MODEL.md`. `1:*`, **Single** direction, **Active**.
9. Mark `DimDate[date]` as Date table. Settings > Data Load: neu co the, tat Auto date/time (sau khi co bang ngay rieng).
10. Modeling > New measure: copy tung DAX measure trong `dax/MEASURES.dax` (khong paste het file vao 1 measure). Dinh dang currency BRL va percent.
11. Build dashboard tu `docs/DASHBOARDS.md`. Neu can simplify, bat dau 01 Executive va 04 Delivery truoc.
12. So sanh GMV month/order counts, avg reviews/delivery voi `sql/05_business_queries.sql` va khac QA.
13. Power BI > File > Save as > Power BI project (.pbip), luu vao `powerbi/`. Chup screenshot thật cho `screenshots/`.
14. Xu ly filter: Sales page co Category/Seller; Operations page KHONG co Category/Seller vi KPI lien ket FactOrders.
15. Khi co so lieu da verify, viet README findings va bo sung CV bullets.

## Fix nhanh neu sai so
- GMV bi nhan len? Kiem tra da join order_items + payments / reviews truc tiep chua.
- Repeat customers bang orders? Kiem tra `customer_unique_id`, khong dung `customer_id`.
- Review average sai? Kiem tra source co nhieu reviews/order; fact_orders da reduced chua.
- On-time rate >100%? Kiem tra denominator va duplicate rows.
- Date slicer khong affect? Kiem tra active Date→Fact relationships va mark date.
- DAX loi dau phay? Mot so locale su dung `;` thay vi `,`. Doi theo Power BI locale.
