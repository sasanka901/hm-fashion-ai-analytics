
{{ config(
    materialized='table'
) }}

WITH transaction_dates AS (

    SELECT DISTINCT
        CAST(t_dat AS DATE) AS FullDate

    FROM {{ source('dbo', 'silver_transactions') }}

    WHERE t_dat IS NOT NULL

)

SELECT
    CAST(
        CONVERT(CHAR(8), FullDate, 112)
        AS INT
    ) AS DateKey,

    FullDate,

    YEAR(FullDate) AS Year,

    DATEPART(QUARTER, FullDate) AS Quarter,

    MONTH(FullDate) AS Month,

    CAST(DATENAME(MONTH, FullDate) AS VARCHAR(20)) AS MonthName,

    DATEPART(ISO_WEEK, FullDate) AS WeekOfYear,

    DAY(FullDate) AS DayOfMonth,

    DATEPART(WEEKDAY, FullDate) AS DayOfWeek,

    CAST(DATENAME(WEEKDAY, FullDate) AS VARCHAR(20)) AS DayName

FROM transaction_dates
