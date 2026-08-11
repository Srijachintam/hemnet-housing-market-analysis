SELECT TOP 50
    address,
    final_price,
    area,

    price_per_area
        AS stored_price_per_sqm,

    CAST(
        final_price / NULLIF(area, 0)
        AS DECIMAL(18,2)
    ) AS calculated_price_per_sqm,

    CAST(
        price_per_area -
        final_price / NULLIF(area, 0)
        AS DECIMAL(18,2)
    ) AS calculation_difference

FROM hemnet_project.dbo.Hemnet_Sales
WHERE final_price IS NOT NULL
  AND area > 0
  AND price_per_area IS NOT NULL
  AND ABS(
        price_per_area -
        final_price / NULLIF(area, 0)
      ) > 1

ORDER BY ABS(
    price_per_area -
    final_price / NULLIF(area, 0)
) DESC;