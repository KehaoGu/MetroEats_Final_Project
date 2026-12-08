
WITH monthly_summary AS (

    SELECT
        DATE_TRUNC(d.full_date, MONTH) AS revenue_month,
        SUM(f.net_revenue) AS monthly_revenue

    FROM ``aly6600-509417.retail.fct_order_line`` AS f

    INNER JOIN ``aly6600-509417.retail.dim_date`` AS d
        ON f.date_key = d.date_key

    GROUP BY revenue_month

),

revenue_comparison AS (

    SELECT
        revenue_month,
        monthly_revenue,

        LAG(monthly_revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_month_revenue

    FROM monthly_summary

)

SELECT
    revenue_month,

    ROUND(monthly_revenue, 2) AS monthly_revenue,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(monthly_revenue - previous_month_revenue, 2)
        AS revenue_change,

    ROUND(
        SAFE_DIVIDE(
            monthly_revenue - previous_month_revenue,
            previous_month_revenue
        ) * 100, 2
    ) AS growth_rate_pct

FROM revenue_comparison

ORDER BY revenue_month


