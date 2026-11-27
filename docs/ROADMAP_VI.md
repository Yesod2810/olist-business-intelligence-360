# Roadmap 6 tuan | Data Analyst / BI Analyst portfolio

| Tuan | Muc tieu | Dau viec chi tiet | Ket qua / Tieu chi hoan thanh |
|---|---|---|---|
| 1 | Business framing + ingestion | Doc data dictionary; xac dinh business questions; download CSV; tao raw schemas; nhap 8 CSV | Co data source/giay phep, raw row counts, EDA, 1 trang scope |
| 2 | SQL transformation + data quality | Xay fact/dimension views; kiem tra key, missing, join fanout, date anomaly, tiep nhan review/payments nhieu dong | 2 fact + 5 dimension; SQL QA voi ket qua thuc, danh sach exception |
| 3 | Power BI semantic model | Import views; type check; star schema; single-direction relationships; DAX measures; mark date | Model khong ambiguous, 15+ measure dung, 5 KPI doi chieu SQL |
| 4 | Dashboard UX | Executive, Sales & Products, Customer, Operations, Methodology; theme; drill-through, slicers, tooltips | 5 trang de xem, mosi trang 1 cau hoi kinh doanh, cau truc ro rang |
| 5 | Insights + validation | Phan tich ket qua, kiem tra filter context, outliers, late delivery vs review; benchmark so lieu; doc limitations | 3–5 insights co so lieu va logic, khong nhan nham correlation = causation |
| 6 | GitHub + CV | Save as PBIP, screenshot, README, data model diagram, decisions, SQL, DAX, demo 60–90 s, CV bullets | Recruiter co the download code, hieu luong du lieu, thay bao cao da hoan thien |

## Milestone hoc tap
### Week 1
- KPI contract: merchandise GMV, AOV, delivered order share, repeat customers, on-time delivery rate.
- Phan biet `customer_id` (record cua 1 order) vs `customer_unique_id` (nguoi mua).
- Xac dinh schema raw, dat ten anh/xu ly version.

### Week 2
- Thuc hanh SQL: INNER/LEFT JOIN, CTE, `GROUP BY`, `COUNT(DISTINCT)`, `ROW_NUMBER`.
- Phat hien fan-out neu join order_items va payments truc tiep, fix bang aggregate payments by order.
- Xu ly multi-review per order voi ROW_NUMBER truoc khi join.

### Week 3
- Power BI Model View: chieu loc tu Dim* sang Fact*, khong connect hai fact voi nhau.
- Thuc hanh DAX context, `CALCULATE`, `DIVIDE`, `SAMEPERIODLASTYEAR`, `DATEADD`.
- Test GMV va on-time rate voi SQL.

### Week 4
- Moi trang 1 insight narrative; KPI + trend + break down + action.
- Drillthrough Seller, tooltip xu huong thang; khong lam tooltip qua nhieu.
- Thiet lap dark text tren white/offwhite, accent navy + 1 mau secondary; contrast tot.

### Week 5
- Data QA: nulllessness, duplicate, cross-table count, metric recheck under slicers.
- Ve insights it nhat 3 vi du: doanh so theo category, delay vs score, repeat buyer.
- Giai thich lag, sample bias, partial months. Khong su dung data 2016-18 de suy dien 2026.

### Week 6
- Save as PBIP + screenshots, diagrams, code; gioi thieu 2 phut bang tieng Anh.
- README co setup, con so da verify, ghi chu bias, references.
- Chuan bi giai thich: tai sao 2 fact; tai sao distinctcount; tai sao khong profit.

## Tuy chon nang cao sau MVP
- Monthly customer cohort retention (doan ket qua theo thang dau mua).
- RFM segmentation: tinh recency tu ngay snapshot cua dataset, KHONG tu 2026.
- Incremental refresh: khong can cho dataset lich su, chi minh hoa neu co data streaming thuc.
- Monitoring: QA scripts cho daily load gia lap, status log.
