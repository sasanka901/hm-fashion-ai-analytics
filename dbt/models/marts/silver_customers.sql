SELECT
    *
FROM {{ source('dbo', 'silver_customers') }}
