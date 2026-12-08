
{{ config(materialized='table') }}

SELECT
    FARM_FINGERPRINT(
        CAST(restaurant_id AS STRING)
    ) AS restaurant_key,

    restaurant_id,
    restaurant_name,
    cuisine_type,
    restaurant_city,
    restaurant_state,
    restaurant_zip,
    commission_rate,
    is_active

FROM {{ ref('stg_restaurants') }}
