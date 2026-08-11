SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN asked_price IS NULL THEN 1 ELSE 0 END) AS missing_asked_price,
    SUM(CASE WHEN final_price IS NULL THEN 1 ELSE 0 END) AS missing_final_price,
    SUM(CASE WHEN area IS NULL OR area <= 0 THEN 1 ELSE 0 END)
        AS invalid_or_missing_area,
    SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS missing_sale_date
FROM hemnet_project.dbo.Hemnet_Sales;
