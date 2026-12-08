WITH expected AS (
    SELECT
        order_line_key,
        COUNT(*) AS row_count
    FROM {{ ref('int_order_lines') }}
    GROUP BY order_line_key
),

actual AS (
    SELECT
        order_line_key,
        COUNT(*) AS row_count
    FROM {{ ref('fct_order_line') }}
    GROUP BY order_line_key
)

SELECT
    COALESCE(e.order_line_key, a.order_line_key)
        AS order_line_key,
    e.row_count AS expected_count,
    a.row_count AS actual_count
FROM expected AS e
FULL OUTER JOIN actual AS a
    ON e.order_line_key = a.order_line_key
WHERE e.row_count IS DISTINCT FROM a.row_count
   OR a.row_count != 1