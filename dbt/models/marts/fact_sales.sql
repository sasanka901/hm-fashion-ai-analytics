
{{ config(
    materialized='table'
) }}

SELECT
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    sc.SalesChannelKey,

    t.price AS Price

FROM {{ source('dbo', 'silver_transactions') }} AS t

LEFT JOIN {{ ref('dim_customer') }} AS c
    ON t.customer_id = c.CustomerID

LEFT JOIN {{ ref('dim_product') }} AS p
    ON t.article_id = p.ArticleID

LEFT JOIN {{ ref('dim_date') }} AS d
    ON t.t_dat = d.FullDate

LEFT JOIN {{ ref('dim_sales_channel') }} AS sc
    ON t.sales_channel_id = sc.SalesChannelID
