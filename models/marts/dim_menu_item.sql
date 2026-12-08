
{{ config(materialized='table') }}

SELECT
    FARM_FINGERPRINT(
        CAST(item_id AS STRING)
    ) AS menu_item_key,

    item_id,
    restaurant_id,
    item_name,
    item_category,
    base_price

FROM {{ ref('stg_menu_items') }}
