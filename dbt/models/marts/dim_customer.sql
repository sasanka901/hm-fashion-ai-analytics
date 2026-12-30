
{{ config(
    materialized='table'
) }}

SELECT
    ROW_NUMBER() OVER (
        ORDER BY customer_id
    ) AS CustomerKey,

    customer_id AS CustomerID,
    FN AS FashionNews,
    Active AS ActiveStatus,
    club_member_status AS ClubMembershipStatus,
    fashion_news_frequency AS FashionNewsFrequency,
    age AS Age,
    postal_code AS PostalCode,

    CASE
        WHEN age IS NULL THEN 'Unknown'
        WHEN age < 18 THEN 'Under 18'
        WHEN age <= 24 THEN '18-24'
        WHEN age <= 34 THEN '25-34'
        WHEN age <= 44 THEN '35-44'
        WHEN age <= 54 THEN '45-54'
        ELSE '55+'
    END AS AgeGroup,

    CASE
        WHEN age IS NULL THEN 0
        WHEN age < 18 THEN 1
        WHEN age <= 24 THEN 2
        WHEN age <= 34 THEN 3
        WHEN age <= 44 THEN 4
        WHEN age <= 54 THEN 5
        ELSE 6
    END AS AgeGroupSort

FROM {{ source('dbo', 'silver_customers') }}
