
{{ config(severity='warn') }}

SELECT
    o.order_line_key,
    o.order_id,
    o.item_id,
    o.restaurant_id AS order_restaurant_id,
    m.restaurant_id AS menu_restaurant_id

FROM {{ ref('int_order_lines') }} AS o

INNER JOIN {{ ref('dim_menu_item') }} AS m
    ON o.item_id = m.item_id

WHERE o.restaurant_id IS DISTINCT FROM m.restaurant_id
