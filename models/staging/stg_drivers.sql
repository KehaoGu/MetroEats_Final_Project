
{{ config(materialized='view') }}

-- Standardize driver information
SELECT
    CAST(driver_id AS INT64) AS driver_id,

    TRIM(driver_name) AS driver_name,

    LOWER(TRIM(vehicle_type)) AS vehicle_type,

    INITCAP(TRIM(region)) AS region,

    SAFE_CAST(hire_date AS DATE) AS hire_date,

    LOWER(TRIM(status)) AS driver_status

FROM {{ source('metroeats_raw', 'fp_drivers') }}
