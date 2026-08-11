WITH PropertySegments AS (
    SELECT
        CASE
            WHEN area < 60
                THEN 'Small: below 60 sqm'
            WHEN area < 120
                THEN 'Medium: 60–119 sqm'
            WHEN area < 180
                THEN 'Large: 120–179 sqm'
            ELSE 'Very large: 180+ sqm'
        END AS size_segment,

        final_price,
        price_per_area,
        asked_price

    FROM hemnet_project.dbo.Hemnet_Sales
    WHERE area > 0
      AND final_price IS NOT NULL
)
SELECT
    size_segment,
    COUNT(*) AS total_sales,

    CAST(AVG(final_price) AS DECIMAL(18,0))
        AS average_sale_price,

    CAST(AVG(price_per_area) AS DECIMAL(18,0))
        AS average_price_per_sqm,

    CAST(
        AVG(
            CASE
                WHEN asked_price > 0
                THEN 100.0 * (final_price - asked_price) / asked_price
            END
        )
        AS DECIMAL(10,2)
    ) AS average_bid_difference_pct

FROM PropertySegments
GROUP BY size_segment
ORDER BY average_price_per_sqm DESC;