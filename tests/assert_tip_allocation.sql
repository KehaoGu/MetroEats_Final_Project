WITH original_tips AS (
    SELECT
        order_id,
        MAX(tip) AS original_tip
    FROM {{ ref('stg_orders') }}
    GROUP BY order_id
),

allocated_tips AS (
    SELECT
        order_id,
        SUM(tip) AS allocated_tip
    FROM {{ ref('fct_order_line') }}
    GROUP BY order_id
)

SELECT
    o.order_id,
    o.original_tip,
    a.allocated_tip
FROM original_tips AS o
LEFT JOIN allocated_tips AS a
    ON o.order_id = a.order_id
WHERE ABS(o.original_tip - a.allocated_tip) > 0.01
   OR (o.original_tip IS NULL
       AND a.allocated_tip IS NOT NULL)
   OR (o.original_tip IS NOT NULL
       AND a.allocated_tip IS NULL)