CREATE OR ALTER VIEW dbo.dim_customer_ai AS

SELECT
    c.*,
    s.SegmentKey

FROM dbo.dim_customer c

LEFT JOIN dbo.fact_customer_segmentation s
    ON c.CustomerKey = s.CustomerKey;

SELECT TOP 10 *
FROM dbo.dim_customer_ai;