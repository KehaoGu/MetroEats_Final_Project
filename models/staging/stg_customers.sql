
{{ config(materialized='view') }}

-- Standardize customer information
SELECT
    CAST(customer_id AS INT64) AS customer_id,

    TRIM(CONCAT(first_name, ' ', last_name))
        AS customer_name,

    LOWER(TRIM(email)) AS customer_email,

    TRIM(CAST(phone AS STRING)) AS customer_phone,

    INITCAP(TRIM(city)) AS customer_city,

    UPPER(TRIM(state)) AS customer_state,

    LPAD(CAST(zip AS STRING), 5, '0')
        AS customer_zip,

    INITCAP(TRIM(loyalty_tier)) AS loyalty_tier,

    SAFE_CAST(signup_date AS DATE) AS signup_date

FROM {{ source('metroeats_raw', 'fp_customers') }}
