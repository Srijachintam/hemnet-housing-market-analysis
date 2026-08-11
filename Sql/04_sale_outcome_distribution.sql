WITH SaleOutcomes AS (
    SELECT
        CASE
            WHEN asked_price IS NULL
              OR final_price IS NULL
              OR asked_price <= 0
                THEN 'Unknown'
            WHEN final_price > asked_price
                THEN 'Above Asking'
            WHEN final_price < asked_price
                THEN 'Below Asking'
            ELSE 'At Asking'
        END AS sale_outcome
    FROM hemnet_project.dbo.Hemnet_Sales
)
SELECT
    sale_outcome,
    COUNT(*) AS number_of_sales,

    CAST(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS percentage_of_sales

FROM SaleOutcomes
GROUP BY sale_outcome
ORDER BY number_of_sales DESC;