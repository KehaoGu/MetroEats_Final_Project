SELECT
    order_line_key,
    line_total,
    discount,
    net_revenue
FROM {{ ref('fct_order_line') }}
WHERE net_revenue IS DISTINCT FROM
      (line_total - discount)