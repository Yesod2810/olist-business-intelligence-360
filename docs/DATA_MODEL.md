# Data model — two-fact constellation sharing dimensions

Both facts have *different grains*, and both are loaded from curated PostgreSQL views.

```mermaid
erDiagram
  DimDate ||--o{ FactOrders : "order_date"
  DimDate ||--o{ FactOrderItems : "order_date"
  DimCustomer ||--o{ FactOrders : "customer_unique_id"
  DimCustomer ||--o{ FactOrderItems : "customer_unique_id"
  DimState ||--o{ FactOrders : "state_code"
  DimState ||--o{ FactOrderItems : "state_code"
  DimProduct ||--o{ FactOrderItems : "product_id"
  DimSeller ||--o{ FactOrderItems : "seller_id"
```

## Facts
- `FactOrders`: one row per `order_id`. Order status, purchase/delivered/estimated dates, payment value (aggregated across payments), and a *single latest review*.
- `FactOrderItems`: one row per `order_id` + `order_item_id`. Merchandise item value, freight value, seller, product, buyer, region, order date, and status.

## Dimensions
- `DimDate[date]` — continuous daily date table; mark as date table.
- `DimCustomer[customer_unique_id]` — identity, distinct across orders.
- `DimState[state_code]` — purchaser state, based on shipping/order customer location.
- `DimProduct[product_id]` — product category in English (fallback to source category).
- `DimSeller[seller_id]` — seller city/state attributes.

## Relationships
Create exactly eight **1→many**, **single-direction**, **active** relationships shown in diagram. Leave cross-filter direction as **Single** from dimension to fact. Don't relate FactOrders and FactOrderItems directly (ambiguous paths/duplicate measures).

## Slicer limits
A product-category or seller filter affects FactOrderItems measures (GMV, AOV, delivered sales orders). It does **not** filter the FactOrders measures (review scores, deliveries, all orders). Make this explicit in reporting: keep operations KPIs on their own page with only shared dimension slicers: date, customer, state. Do not place seller/category slicers on this page without redesigning the filter logic.

## Important source semantics
- `customer_id`: customer record linked to a particular order.
- `customer_unique_id`: cross-order buyer identifier (for repeat rate).
- `order_items.price`: merchandise item price; excludes freight.
- `payments.payment_value`: aggregated payment value; do not substitute for merchandise GMV.
- `reviews`: potentially more than one review per order; current SQL deterministically takes most recent answer timestamp with review_id as tie-breaker.
- Dates on deliver/estimated are compared as **calendar dates**, so delivery on deadline day is counted on time.
- `DimState` is about customer states; a seller's state is displayed via DimSeller, not joined to customer-state dimension.
- No COGS, margin or genuine net accounting revenue in this dataset.
