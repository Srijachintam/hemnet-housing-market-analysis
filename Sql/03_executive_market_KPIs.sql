SELECT
    COUNT(*) AS total_properties_sold,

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
        ) AS DECIMAL(10,2)
    ) AS average_bid_difference_pct,

    CAST(
        100.0 *
        SUM(CASE WHEN final_price > asked_price THEN 1 ELSE 0 END)
        /
        NULLIF(
            SUM(
                CASE
                    WHEN asked_price > 0 AND final_price IS NOT NULL
                    THEN 1
                    ELSE 0
                END
            ),
            0
        )
        AS DECIMAL(10,2)
    ) AS pct_sold_above_asking,

    MIN(sale_date) AS first_sale_date,
    MAX(sale_date) AS last_sale_date

FROM hemnet_project.dbo.Hemnet_Sales;