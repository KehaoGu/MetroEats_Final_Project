
{{ config(materialized='view') }}

-- Standardize menu item information
SELECT
    CAST(item_id AS INT64) AS item_id,

    CAST(restaurant_id AS INT64) AS restaurant_id,

    TRIM(item_name) AS item_name,

    LOWER(TRIM(item_category)) AS item_category,

    SAFE_CAST(base_price AS NUMERIC) AS base_price

FROM {{ source('metroeats_raw', 'fp_menu_items') }}
