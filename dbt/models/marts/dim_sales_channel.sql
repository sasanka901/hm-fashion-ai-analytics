
{{ config(
    materialized='table'
) }}

SELECT
    ROW_NUMBER() OVER (
        ORDER BY sales_channel_id
    ) AS SalesChannelKey,

    sales_channel_id AS SalesChannelID,

    CASE
        WHEN sales_channel_id = 1 THEN 'Online'
        WHEN sales_channel_id = 2 THEN 'Physical'
        ELSE 'Unknown'
    END AS SalesChannelName

FROM (
    SELECT DISTINCT
        sales_channel_id
    FROM {{ source('dbo', 'silver_transactions') }}
    WHERE sales_channel_id IS NOT NULL
) AS channels
