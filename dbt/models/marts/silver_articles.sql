SELECT
    *
FROM {{ source('dbo', 'silver_articles') }}
