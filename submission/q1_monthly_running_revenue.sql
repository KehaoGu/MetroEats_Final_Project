
WITH monthly_summary AS (

    SELECT
        DATE_TRUNC(d.full_date, MONTH) AS revenue_month,
        SUM(f.net_revenue) AS monthly_revenue

    FROM ``aly6600-509417.retail.fct_order_line`` AS f

    INNER JOIN ``aly6600-509417.retail.dim_date`` AS d
        ON f.date_key = d.date_key

    GROUP BY revenue_month

)

SELECT
    revenue_month,

    ROUND(monthly_revenue, 2) AS monthly_revenue,

    ROUND(
        SUM(monthly_revenue) OVER (
            ORDER BY revenue_month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue

FROM monthly_summary

ORDER BY revenue_month


