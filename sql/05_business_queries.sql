-- 1. Monthly merchandise GMV (delivered orders; excludes freight and payment value)
SELECT DATE_TRUNC('month', order_date)::date AS sales_month,
       COUNT(DISTINCT order_id) AS delivered_orders,
       ROUND(SUM(item_price_brl), 2) AS gmv_brl,
       ROUND(SUM(item_price_brl) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS aov_brl
FROM mart.fact_order_items
WHERE order_status = 'delivered'
GROUP BY 1 ORDER BY 1;

-- 2. Top product categories (delivered item value)
SELECT p.category, COUNT(DISTINCT i.order_id) AS delivered_orders,
       ROUND(SUM(i.item_price_brl), 2) AS gmv_brl,
       DENSE_RANK() OVER (ORDER BY SUM(i.item_price_brl) DESC) AS category_rank
FROM mart.fact_order_items i
LEFT JOIN mart.dim_product p ON i.product_id = p.product_id
WHERE i.order_status = 'delivered'
GROUP BY p.category ORDER BY gmv_brl DESC LIMIT 15;

-- 3. Delay vs rating: order grain prevents multiplication by multiple order items.
SELECT
    CASE WHEN delivered_date <= estimated_delivery_date THEN 'On time' ELSE 'Late' END AS delivery_group,
    COUNT(*) AS rated_delivered_orders,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM mart.fact_orders
WHERE order_status = 'delivered'
  AND delivered_date IS NOT NULL AND estimated_delivery_date IS NOT NULL
  AND review_score IS NOT NULL
GROUP BY 1 ORDER BY 1;

-- 4. Repeat purchasers across the full historical dataset, delivered orders only.
WITH delivered_by_customer AS (
    SELECT customer_unique_id, COUNT(DISTINCT order_id) AS n_orders
    FROM mart.fact_orders
    WHERE order_status = 'delivered' AND customer_unique_id IS NOT NULL
    GROUP BY customer_unique_id
)
SELECT COUNT(*) AS customers_with_delivered_orders,
       COUNT(*) FILTER (WHERE n_orders >= 2) AS repeat_customers,
       ROUND(COUNT(*) FILTER (WHERE n_orders >= 2)::numeric / NULLIF(COUNT(*), 0), 4)
         AS repeat_customer_rate
FROM delivered_by_customer;
