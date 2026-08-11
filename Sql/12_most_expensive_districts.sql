WITH DistrictPerformance AS (
    SELECT
        municipality,
        district,
        COUNT(*) AS total_sales,
        AVG(price_per_area) AS average_price_per_sqm,

        DENSE_RANK() OVER (
            PARTITION BY municipality
            ORDER BY AVG(price_per_area) DESC
        ) AS district_rank

    FROM hemnet_project.dbo.Hemnet_Sales
    WHERE municipality IS NOT NULL
      AND district IS NOT NULL
      AND price_per_area > 0
    GROUP BY municipality, district
    HAVING COUNT(*) >= 3
)
SELECT
    municipality,
    district,
    total_sales,

    CAST(
        average_price_per_sqm AS DECIMAL(18,0)
    ) AS average_price_per_sqm,

    district_rank

FROM DistrictPerformance
WHERE district_rank <= 3
ORDER BY municipality, district_rank;