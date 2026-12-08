
{{ config(materialized='table') }}

SELECT
    o.order_line_key,
    o.order_id,

    COALESCE(ch.customer_key, cc.customer_key)
        AS customer_key,

    r.restaurant_key,
    m.menu_item_key,
    d.driver_key,
    dt.date_key,

    o.order_datetime,
    o.order_status,
    o.payment_method,

    o.quantity,
    o.unit_price,
    o.line_total,
    o.discount,
    o.tip,
    o.net_revenue

FROM {{ ref('int_order_lines') }} AS o

LEFT JOIN {{ ref('dim_customer') }} AS ch
    ON o.customer_id = ch.customer_id
    AND o.order_datetime >= ch.effective_date
    AND o.order_datetime < ch.expiration_date

LEFT JOIN {{ ref('dim_customer') }} AS cc
    ON o.customer_id = cc.customer_id
    AND cc.is_current = TRUE

LEFT JOIN {{ ref('dim_restaurant') }} AS r
    ON o.restaurant_id = r.restaurant_id

LEFT JOIN {{ ref('dim_menu_item') }} AS m
    ON o.item_id = m.item_id

LEFT JOIN {{ ref('dim_driver') }} AS d
    ON o.driver_id = d.driver_id

LEFT JOIN {{ ref('dim_date') }} AS dt
    ON DATE(o.order_datetime) = dt.full_date
