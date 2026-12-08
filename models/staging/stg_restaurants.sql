
{{ config(materialized='view') }}

-- Standardize restaurant information
SELECT
    CAST(restaurant_id AS INT64) AS restaurant_id,

    INITCAP(TRIM(restaurant_name))
        AS restaurant_name,

    LOWER(TRIM(cuisine))
        AS cuisine_type,

    INITCAP(TRIM(city))
        AS restaurant_city,

    UPPER(TRIM(state))
        AS restaurant_state,

    LPAD(CAST(zip AS STRING), 5, '0')
        AS restaurant_zip,

    SAFE_CAST(commission_rate AS NUMERIC)
        AS commission_rate,

    CASE
        WHEN LOWER(TRIM(CAST(is_active AS STRING)))
            IN ('1', 'true') THEN TRUE
        WHEN LOWER(TRIM(CAST(is_active AS STRING)))
            IN ('0', 'false') THEN FALSE
        ELSE NULL
    END AS is_active

FROM {{ source('metroeats_raw', 'fp_restaurants') }}
