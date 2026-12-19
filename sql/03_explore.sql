-- 03_explore.sql
-- Get to know the data: size, date range, and how many of each thing.

USE fmcg;

-- Date range and size.
SELECT
    MIN(sale_date)            AS first_day,
    MAX(sale_date)            AS last_day,
    COUNT(*)                  AS total_rows,
    COUNT(DISTINCT sku)       AS skus,
    COUNT(DISTINCT brand)     AS brands,
    COUNT(DISTINCT category)  AS categories,
    COUNT(DISTINCT channel)   AS channels,
    COUNT(DISTINCT region)    AS regions
FROM fmcg_clean;

-- Totals by year. Note: 2022 starts on Jan 21 and has fewer SKUs.
SELECT
    YEAR(sale_date)                          AS sale_year,
    COUNT(DISTINCT sku)                      AS active_skus,
    COUNT(*)                                 AS listings,
    SUM(units_sold)                          AS units,
    ROUND(SUM(revenue), 0)                   AS revenue,
    ROUND(SUM(units_sold) * 1.0 / COUNT(*), 2)     AS units_per_listing,
    ROUND(AVG(price_unit), 2)                AS avg_price
FROM fmcg_clean
GROUP BY YEAR(sale_date)
ORDER BY sale_year;

-- When each SKU first appears.
SELECT sku, category, MIN(sale_date) AS first_sale
FROM fmcg_clean
GROUP BY sku, category
ORDER BY first_sale, sku;
