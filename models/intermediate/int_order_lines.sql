
{{ config(materialized='view') }}

WITH order_lines AS (

    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY order_id
        ) AS order_line_count,

        MAX(tip) OVER (
            PARTITION BY order_id
        ) AS order_tip,

        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY item_id, quantity, unit_price,
                     line_total, discount, tip
        ) AS line_number

    FROM {{ ref('stg_orders') }}

),

transformed AS (

    SELECT
        FARM_FINGERPRINT(
            CONCAT(
                CAST(order_id AS STRING),
                '-',
                CAST(line_number AS STRING)
            )
        ) AS order_line_key,

        order_id,
        order_datetime,
        customer_id,
        restaurant_id,
        item_id,
        driver_id,
        order_status,
        payment_method,

        quantity,
        unit_price,
        line_total,
        discount,

        ROUND(
            SAFE_DIVIDE(order_tip, order_line_count),
            6
        ) AS tip,

        net_revenue,

        CASE
            WHEN quantity IS NULL
              OR quantity <= 0
              OR quantity = 99
            THEN TRUE
            ELSE FALSE
        END AS is_quantity_anomaly

    FROM order_lines

)

SELECT *
FROM transformed
