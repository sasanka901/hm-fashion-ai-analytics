
{{ config(
    materialized='table'
) }}

SELECT
    ROW_NUMBER() OVER (
        ORDER BY article_id
    ) AS ProductKey,

    article_id AS ArticleID,
    prod_name AS ProductName,

    product_type_name AS ProductType,
    product_group_name AS ProductGroup,

    graphical_appearance_name AS GraphicalAppearance,

    colour_group_name AS ColourGroupName,

    perceived_colour_value_name AS PerceivedColour,
    perceived_colour_master_name AS PerceivedColourMaster,

    department_name AS Department,

    index_name AS IndexName,
    index_group_name AS IndexGroup,

    section_name AS Section,

    garment_group_name AS GarmentGroup,

    detail_desc AS ProductDescription

FROM {{ source('dbo', 'silver_articles') }}
