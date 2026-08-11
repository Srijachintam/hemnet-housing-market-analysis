SELECT
    municipality,
    COUNT(*) AS total_sales,

    CAST(AVG(final_price) AS DECIMAL(18,0))
        AS average_sale_price,

    CAST(AVG(price_per_area) AS DECIMAL(18,0))
        AS average_price_per_sqm,

    CAST(MIN(final_price) AS DECIMAL(18,0))
        AS minimum_sale_price,

    CAST(MAX(final_price) AS DECIMAL(18,0))
        AS maximum_sale_price

FROM hemnet_project.dbo.Hemnet_Sales
WHERE municipality IS NOT NULL
  AND final_price IS NOT NULL
GROUP BY municipality
HAVING COUNT(*) >= 5
ORDER BY average_sale_price DESC;