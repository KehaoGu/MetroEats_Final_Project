
{% snapshot snap_customers %}

{{
    config(
        target_schema='retail',
        unique_key='customer_id',
        strategy='check',
        check_cols=[
            'customer_city',
            'customer_state',
            'customer_zip',
            'loyalty_tier'
        ]
    )
}}

SELECT
    customer_id,
    customer_name,
    customer_email,
    customer_phone,
    customer_city,
    customer_state,
    customer_zip,
    loyalty_tier,
    signup_date

FROM {{ ref('stg_customers') }}

{% endsnapshot %}
