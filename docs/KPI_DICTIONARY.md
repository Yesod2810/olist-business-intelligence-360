# KPI dictionary / measurement contract

| Name | Exact business definition | Source/Grain | Limitation |
|---|---|---|---|
| GMV (BRL) | SUM(order_items.price) over orders with `order_status='delivered'` | FactOrderItems / line | Not accounting revenue, not profit; excludes freight |
| Delivered Sales Orders | DISTINCTCOUNT(order_id) among delivered line rows | FactOrderItems / order line | Includes only orders with an item row |
| AOV (BRL) | GMV / delivered sales orders | Item-derived | Not customer LTV |
| Freight Charged (BRL) | SUM(freight_value) for delivered orders | FactOrderItems / line | Not necessarily logistics company expense |
| All Orders | DISTINCTCOUNT(order_id) | FactOrders / order | Includes cancelled and all other statuses |
| Delivered Orders | DISTINCTCOUNT(order_id) where delivered | FactOrders / order | Status as recorded historically |
| Delivered Order Share | Delivered Orders / All Orders | FactOrders | Not a real-time delivery success metric |
| On Time Delivery Rate | Delivered orders with actual delivery date <= estimated date / delivered orders with both dates | FactOrders | Calendar-date comparison; excludes missing dates |
| Avg Delivery Days | Mean(actual deliver timestamp - purchase timestamp), in days, delivered only | FactOrders | Missing date excluded |
| Avg Review Score | Mean latest review score for delivered orders with review | FactOrders | Not every order has a review |
| Repeat Customer Rate | Share of customers with >=2 delivered orders in *current filter context* | FactOrders by unique customer | Not lifetime retention unless using all dates |
| GMV YoY | (GMV selected period - same period last year) / same period last year | Date + item fact | Partial 2016/2018 windows, missing PY yield BLANK |

Recommended slicers for cross-fact visuals: DimDate, DimState. Product/seller dimension only slices merchandise/order-line metrics by default.
