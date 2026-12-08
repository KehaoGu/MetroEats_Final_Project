
{{ config(materialized='view') }}

-- Standardize order-line transactions
SELECT
    CAST(order_id AS INT64) AS order_id,

    SAFE_CAST(order_datetime AS TIMESTAMP)
        AS order_datetime,

    CAST(customer_id AS INT64) AS customer_id,

    CAST(restaurant_id AS INT64) AS restaurant_id,

    CAST(item_id AS INT64) AS item_id,

    CAST(driver_id AS INT64) AS driver_id,

    LOWER(TRIM(order_status)) AS order_status,

    LOWER(TRIM(payment_method)) AS payment_method,

    SAFE_CAST(quantity AS INT64) AS quantity,

    SAFE_CAST(unit_price AS NUMERIC) AS unit_price,

    SAFE_CAST(line_total AS NUMERIC) AS line_total,

    COALESCE(SAFE_CAST(discount AS NUMERIC), 0)
        AS discount,

    SAFE_CAST(tip AS NUMERIC) AS tip,

    SAFE_CAST(line_total AS NUMERIC)
        - COALESCE(SAFE_CAST(discount AS NUMERIC), 0)
        AS net_revenue

FROM {{ source('metroeats_raw', 'fp_orders') }}
