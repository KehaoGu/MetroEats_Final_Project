
{{ config(materialized='table') }}

WITH date_range AS (

    SELECT
        MIN(DATE(order_datetime)) AS start_date,
        MAX(DATE(order_datetime)) AS end_date

    FROM {{ ref('stg_orders') }}

),

date_spine AS (

    SELECT full_date

    FROM date_range,
    UNNEST(
        GENERATE_DATE_ARRAY(start_date, end_date)
    ) AS full_date

)

SELECT
    CAST(
        FORMAT_DATE('%Y%m%d', full_date) AS INT64
    ) AS date_key,

    full_date,

    FORMAT_DATE('%A', full_date) AS day_of_week,

    EXTRACT(DAY FROM full_date) AS day_of_month,

    EXTRACT(MONTH FROM full_date) AS month_number,

    FORMAT_DATE('%B', full_date) AS month_name,

    EXTRACT(QUARTER FROM full_date) AS quarter,

    EXTRACT(YEAR FROM full_date) AS year

FROM date_spine
