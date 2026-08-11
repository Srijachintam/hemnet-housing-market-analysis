SELECT
    rooms,
    COUNT(*) AS total_sales,

    CAST(AVG(final_price) AS DECIMAL(18,0))
        AS average_sale_price,

    CAST(AVG(price_per_area) AS DECIMAL(18,0))
        AS average_price_per_sqm,

    CAST(
        AVG(
            100.0 * (final_price - asked_price)
            / NULLIF(asked_price, 0)
        )
        AS DECIMAL(10,2)
    ) AS average_bid_difference_pct

FROM hemnet_project.dbo.Hemnet_Sales
WHERE rooms IS NOT NULL
  AND rooms > 0
  AND final_price IS NOT NULL
GROUP BY rooms
HAVING COUNT(*) >= 5
ORDER BY rooms;