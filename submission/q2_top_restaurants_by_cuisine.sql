
WITH restaurant_summary AS (

    SELECT
        r.cuisine_type,
        r.restaurant_id,
        r.restaurant_name,
        COUNT(DISTINCT f.order_id) AS total_orders,
        SUM(f.net_revenue) AS total_revenue

    FROM ``aly6600-509417.retail.fct_order_line`` AS f

    INNER JOIN ``aly6600-509417.retail.dim_restaurant`` AS r
        ON f.restaurant_key = r.restaurant_key

    GROUP BY
        r.cuisine_type,
        r.restaurant_id,
        r.restaurant_name

),

ranked_restaurants AS (

    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY cuisine_type
            ORDER BY total_revenue DESC
        ) AS revenue_rank

    FROM restaurant_summary

)

SELECT
    cuisine_type,
    restaurant_id,
    restaurant_name,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,
    revenue_rank

FROM ranked_restaurants

WHERE revenue_rank <= 3

ORDER BY cuisine_type, revenue_rank, restaurant_id

