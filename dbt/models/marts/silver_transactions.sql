
{{ config(
    materialized='table'
) }}

SELECT
    *
FROM {{ source('dbo', 'silver_transactions') }}
