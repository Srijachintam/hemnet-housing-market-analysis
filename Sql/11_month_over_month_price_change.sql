WITH MonthlyPerformance AS (
    SELECT
        DATEFROMPARTS(
            YEAR(sale_date),
            MONTH(sale_date),
            1
        ) AS sale_month,

        COUNT(*) AS total_sales,
        AVG(final_price) AS average_sale_price

    FROM hemnet_project.dbo.Hemnet_Sales
    WHERE sale_date IS NOT NULL
      AND final_price IS NOT NULL
    GROUP BY
        DATEFROMPARTS(
            YEAR(sale_date),
            MONTH(sale_date),
            1
        )
),
Trend AS (
    SELECT
        sale_month,
        total_sales,
        average_sale_price,

        LAG(average_sale_price)
            OVER (ORDER BY sale_month)
            AS previous_month_price

    FROM MonthlyPerformance
)
SELECT
    sale_month,
    total_sales,

    CAST(average_sale_price AS DECIMAL(18,0))
        AS average_sale_price,

    CAST(previous_month_price AS DECIMAL(18,0))
        AS previous_month_price,

    CAST(
        100.0 *
        (average_sale_price - previous_month_price)
        / NULLIF(previous_month_price, 0)
        AS DECIMAL(10,2)
    ) AS month_over_month_change_pct

FROM Trend
ORDER BY sale_month;