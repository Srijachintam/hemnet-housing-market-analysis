SELECT
    municipality,
    COUNT(*) AS valid_sales,

    CAST(
        AVG(
            100.0 * (final_price - asked_price)
            / NULLIF(asked_price, 0)
        )
        AS DECIMAL(10,2)
    ) AS average_bid_difference_pct,

    CAST(
        100.0 *
        SUM(CASE WHEN final_price > asked_price THEN 1 ELSE 0 END)
        / COUNT(*)
        AS DECIMAL(10,2)
    ) AS pct_sold_above_asking,

    CAST(
        AVG(final_price - asked_price)
        AS DECIMAL(18,0)
    ) AS average_price_difference

FROM hemnet_project.dbo.Hemnet_Sales
WHERE municipality IS NOT NULL
  AND asked_price > 0
  AND final_price IS NOT NULL
GROUP BY municipality
HAVING COUNT(*) >= 10
ORDER BY average_bid_difference_pct DESC;