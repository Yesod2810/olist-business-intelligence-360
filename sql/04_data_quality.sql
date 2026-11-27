-- Run after building marts. No values are hard-coded; inspect each result.
-- 1. One-to-one row count matching after joins (expected differences: 0).
SELECT 'orders' AS check_name,
       (SELECT COUNT(*) FROM raw.orders) - (SELECT COUNT(*) FROM mart.fact_orders) AS difference
UNION ALL
SELECT 'order_items',
       (SELECT COUNT(*) FROM raw.order_items) - (SELECT COUNT(*) FROM mart.fact_order_items);

-- 2. Duplicate natural keys (expected: zero rows).
SELECT order_id, COUNT(*) AS n
FROM raw.orders GROUP BY order_id HAVING COUNT(*) > 1;
SELECT order_id, order_item_id, COUNT(*) AS n
FROM raw.order_items GROUP BY order_id, order_item_id HAVING COUNT(*) > 1;

-- 3. Orphans (expected: zero or documented exceptions).
SELECT COUNT(*) AS item_orders_missing
FROM raw.order_items i LEFT JOIN raw.orders o ON i.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS orders_customers_missing
FROM raw.orders o LEFT JOIN raw.customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 4. Missing crucial business fields (document observed results).
SELECT
  COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_dates,
  COUNT(*) FILTER (WHERE customer_unique_id IS NULL) AS missing_customer_ids,
  COUNT(*) FILTER (WHERE order_status = 'delivered' AND delivered_date IS NULL) AS missing_delivered_dates,
  COUNT(*) FILTER (WHERE review_score IS NULL) AS missing_reviews
FROM mart.fact_orders;

-- 5. Temporal anomalies and outliers; review but do not silently delete.
SELECT
  COUNT(*) FILTER (WHERE delivery_days < 0) AS negative_delivery_days,
  COUNT(*) FILTER (WHERE delivery_days > 180) AS very_long_delivery_days,
  COUNT(*) FILTER (WHERE delivered_date > estimated_delivery_date
                  AND order_status = 'delivered') AS late_deliveries
FROM mart.fact_orders;

-- 6. Non-unique dimensions (expected: zero rows).
SELECT product_id, COUNT(*) FROM mart.dim_product GROUP BY product_id HAVING COUNT(*) > 1;
SELECT seller_id, COUNT(*) FROM mart.dim_seller GROUP BY seller_id HAVING COUNT(*) > 1;
SELECT customer_unique_id, COUNT(*) FROM mart.dim_customer GROUP BY customer_unique_id HAVING COUNT(*) > 1;

-- 7. Diagnostic only: payments and item subtotals are NOT necessarily identical.
-- Do not label all differences as errors or equate payment_value with merchandise GMV.
SELECT o.order_id, o.payment_value_brl,
       SUM(i.item_price_brl + i.freight_value_brl) AS item_plus_freight_brl
FROM mart.fact_orders o JOIN mart.fact_order_items i USING (order_id)
GROUP BY o.order_id, o.payment_value_brl
HAVING ABS(COALESCE(o.payment_value_brl, 0) -
           COALESCE(SUM(i.item_price_brl + i.freight_value_brl), 0)) > 0.01
ORDER BY o.order_id LIMIT 30;
