
{{ config(materialized='table') }}

SELECT
    FARM_FINGERPRINT(s.dbt_scd_id) AS customer_key,

    s.customer_id,

    c.customer_name,
    c.customer_email,
    c.customer_phone,

    s.customer_city,
    s.customer_state,
    s.customer_zip,
    s.loyalty_tier,
    s.signup_date,

    s.dbt_valid_from AS effective_date,

    COALESCE(
        s.dbt_valid_to,
        TIMESTAMP('9999-12-31 00:00:00 UTC')
    ) AS expiration_date,

    s.dbt_valid_to IS NULL AS is_current

FROM {{ ref('snap_customers') }} AS s

LEFT JOIN {{ ref('stg_customers') }} AS c
    ON s.customer_id = c.customer_id
