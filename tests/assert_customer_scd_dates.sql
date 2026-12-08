SELECT
    customer_key,
    customer_id,
    effective_date,
    expiration_date
FROM {{ ref('dim_customer') }}
WHERE effective_date >= expiration_date