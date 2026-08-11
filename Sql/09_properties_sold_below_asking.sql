SELECT DISTINCT TOP 10
    address,
    municipality,
    district,
    asked_price,
    final_price,

    final_price - asked_price
        AS price_difference,

    CAST(
        100.0 * (final_price - asked_price)
        / NULLIF(asked_price, 0)
        AS DECIMAL(10,2)
    ) AS bid_difference_pct,

    area,
    rooms

FROM hemnet_project.dbo.Hemnet_Sales
WHERE asked_price > 0
  AND final_price < asked_price
ORDER BY
    bid_difference_pct ASC,
    price_difference ASC;