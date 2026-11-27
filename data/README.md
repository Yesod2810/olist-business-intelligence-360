# Data sourcing

Get the **Brazilian E-Commerce Public Dataset by Olist** from:
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

License listed by source: **CC BY-NC-SA 4.0**. This starter ZIP does not redistribute CSV data.

Extract these eight files into `data/raw/`:

- `olist_customers_dataset.csv`
- `olist_orders_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_products_dataset.csv`
- `olist_sellers_dataset.csv`
- `product_category_name_translation.csv`
- `olist_order_payments_dataset.csv`
- `olist_order_reviews_dataset.csv`

The ninth original file, `olist_geolocation_dataset.csv`, is intentionally omitted from this MVP. ZIP-code prefixes can have many latitude/longitude rows; joining raw geolocation directly to customers multiplies rows. Implement a stable aggregated geography dimension only in a documented extension.

Source is historical, 2016–2018, not real-time. Avoid sharing account-specific data or private employer/customer records.
