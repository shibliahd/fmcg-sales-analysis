-- 02_clean.sql
-- Check data quality, then build a clean table with a revenue column.

USE fmcg;

-- 1. Blanks: count NULLs in every column (expect 0 everywhere).
SELECT
    SUM(sale_date IS NULL)       AS null_date,
    SUM(sku IS NULL)             AS null_sku,
    SUM(price_unit IS NULL)      AS null_price,
    SUM(units_sold IS NULL)      AS null_units,
    SUM(stock_available IS NULL) AS null_stock
FROM fmcg_raw;

-- 2. Duplicates: the same SKU, day, channel and region should appear once.
SELECT sale_date, sku, channel, region, COUNT(*) AS copies
FROM fmcg_raw
GROUP BY sale_date, sku, channel, region
HAVING COUNT(*) > 1;

-- 3. Impossible values: sales, stock and deliveries can't be negative.
SELECT
    SUM(units_sold < 0)      AS neg_units,
    SUM(stock_available < 0) AS neg_stock,
    SUM(delivered_qty < 0)   AS neg_delivered
FROM fmcg_raw;

SELECT *
FROM fmcg_raw
WHERE units_sold < 0 OR stock_available < 0 OR delivered_qty < 0;

-- 4. Clean table: drop the negative rows, add revenue.
DROP TABLE IF EXISTS fmcg_clean;

CREATE TABLE fmcg_clean AS
SELECT
    sale_date,
    sku,
    brand,
    segment,
    category,
    channel,
    region,
    pack_type,
    price_unit,
    promotion_flag,
    delivery_days,
    stock_available,
    delivered_qty,
    units_sold,
    ROUND(price_unit * units_sold, 2) AS revenue
FROM fmcg_raw
WHERE units_sold >= 0
  AND stock_available >= 0
  AND delivered_qty >= 0;

-- Expect 190,754 rows (3 removed).
SELECT COUNT(*) AS clean_rows FROM fmcg_clean;
