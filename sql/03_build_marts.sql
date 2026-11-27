-- PostgreSQL 14+ | Semantic-model ready SQL views.
-- Grain: fact_orders = one row per order; fact_order_items = one row per order line.
-- Tables are designed to be imported as individual queries into Power BI.
CREATE SCHEMA IF NOT EXISTS mart;

CREATE OR REPLACE VIEW mart.dim_date AS
SELECT d::date AS date,
       EXTRACT(YEAR FROM d)::int AS year,
       EXTRACT(QUARTER FROM d)::int AS quarter,
       EXTRACT(MONTH FROM d)::int AS month_number,
       TO_CHAR(d, 'Mon') AS month_name,
       TO_CHAR(d, 'YYYY-MM') AS year_month,
       DATE_TRUNC('month', d)::date AS month_start
FROM GENERATE_SERIES(DATE '2016-01-01', DATE '2019-12-31', INTERVAL '1 day') AS gs(d);

CREATE OR REPLACE VIEW mart.dim_customer AS
SELECT DISTINCT customer_unique_id
FROM raw.customers
WHERE NULLIF(customer_unique_id, '') IS NOT NULL;

CREATE OR REPLACE VIEW mart.dim_state AS
SELECT DISTINCT customer_state AS state_code
FROM raw.customers
WHERE NULLIF(customer_state, '') IS NOT NULL;

CREATE OR REPLACE VIEW mart.dim_product AS
SELECT p.product_id,
       COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category
FROM raw.products AS p
LEFT JOIN raw.category_translation AS t
    ON p.product_category_name = t.product_category_name;

CREATE OR REPLACE VIEW mart.dim_seller AS
SELECT seller_id, seller_city, seller_state
FROM raw.sellers;

CREATE OR REPLACE VIEW mart.fact_orders AS
WITH payments_by_order AS (
    SELECT order_id, SUM(NULLIF(payment_value, '')::numeric(18,2)) AS payment_value_brl
    FROM raw.payments
    GROUP BY order_id
),
ranked_reviews AS (
    SELECT order_id, NULLIF(review_score, '')::integer AS review_score,
           ROW_NUMBER() OVER (
               PARTITION BY order_id
               ORDER BY NULLIF(review_answer_timestamp, '')::timestamp DESC NULLS LAST,
                        review_id DESC
           ) AS rn
    FROM raw.reviews
)
SELECT o.order_id,
       c.customer_unique_id,
       c.customer_state AS state_code,
       NULLIF(o.order_purchase_timestamp, '')::date AS order_date,
       o.order_status,
       NULLIF(o.order_delivered_customer_date, '')::date AS delivered_date,
       NULLIF(o.order_estimated_delivery_date, '')::date AS estimated_delivery_date,
       CASE
           WHEN NULLIF(o.order_delivered_customer_date, '') IS NOT NULL
            AND NULLIF(o.order_purchase_timestamp, '') IS NOT NULL
           THEN ROUND((EXTRACT(EPOCH FROM (
               NULLIF(o.order_delivered_customer_date, '')::timestamp
               - NULLIF(o.order_purchase_timestamp, '')::timestamp
           )) / 86400.0)::numeric, 2)
       END AS delivery_days,
       p.payment_value_brl,
       r.review_score
FROM raw.orders AS o
LEFT JOIN raw.customers AS c ON o.customer_id = c.customer_id
LEFT JOIN payments_by_order AS p ON o.order_id = p.order_id
LEFT JOIN ranked_reviews AS r ON o.order_id = r.order_id AND r.rn = 1;

CREATE OR REPLACE VIEW mart.fact_order_items AS
SELECT oi.order_id,
       NULLIF(oi.order_item_id, '')::integer AS order_item_id,
       oi.product_id,
       oi.seller_id,
       c.customer_unique_id,
       c.customer_state AS state_code,
       NULLIF(o.order_purchase_timestamp, '')::date AS order_date,
       o.order_status,
       NULLIF(oi.price, '')::numeric(18,2) AS item_price_brl,
       NULLIF(oi.freight_value, '')::numeric(18,2) AS freight_value_brl
FROM raw.order_items AS oi
INNER JOIN raw.orders AS o ON oi.order_id = o.order_id
LEFT JOIN raw.customers AS c ON o.customer_id = c.customer_id;
