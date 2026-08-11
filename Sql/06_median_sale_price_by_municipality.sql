WITH MunicipalityMedian AS (
    SELECT DISTINCT
        municipality,

        COUNT(*) OVER (
            PARTITION BY municipality
        ) AS total_sales,

        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY final_price)
        OVER (PARTITION BY municipality)
        AS median_sale_price,

        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY price_per_area)
        OVER (PARTITION BY municipality)
        AS median_price_per_sqm

    FROM hemnet_project.dbo.Hemnet_Sales
    WHERE municipality IS NOT NULL
      AND final_price IS NOT NULL
      AND price_per_area > 0
)
SELECT
    municipality,
    total_sales,

    CAST(median_sale_price AS DECIMAL(18,0))
        AS median_sale_price,

    CAST(median_price_per_sqm AS DECIMAL(18,0))
        AS median_price_per_sqm

FROM MunicipalityMedian
WHERE total_sales >= 5
ORDER BY median_sale_price DESC;