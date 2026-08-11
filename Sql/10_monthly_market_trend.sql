SELECT
    DATEFROMPARTS(
        YEAR(sale_date),
        MONTH(sale_date),
        1
    ) AS sale_month,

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
WHERE sale_date IS NOT NULL
  AND final_price IS NOT NULL
GROUP BY
    DATEFROMPARTS(
        YEAR(sale_date),
        MONTH(sale_date),
        1
    )
ORDER BY sale_month;