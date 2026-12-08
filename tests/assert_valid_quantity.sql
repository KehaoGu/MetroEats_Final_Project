{{ config(severity='warn') }}

SELECT
    order_line_key,
    order_id,
    quantity
FROM {{ ref('fct_order_line') }}
WHERE quantity IS NULL
   OR quantity <= 0
   OR quantity = 99