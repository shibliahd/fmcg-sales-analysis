-- 04_analysis.sql
-- Answer the business questions.

USE fmcg;

-- Q1. Which 10 SKUs bring in the most revenue, and what share of the total?
WITH sku_revenue AS (
    SELECT sku, brand, category, SUM(revenue) AS revenue
    FROM fmcg_clean
    GROUP BY sku, brand, category
)
SELECT
    RANK() OVER (ORDER BY revenue DESC)                              AS revenue_rank,
    sku,
    brand,
    category,
    ROUND(revenue, 0)                                                AS revenue,
    ROUND(100 * revenue / SUM(revenue) OVER (), 1)                   AS pct_of_total,
    ROUND(100 * SUM(revenue) OVER (ORDER BY revenue DESC)
              / SUM(revenue) OVER (), 1)                             AS running_pct
FROM sku_revenue
ORDER BY revenue DESC
LIMIT 10;

-- Q2. Which categories drive revenue, and how did they do in 2024 vs 2023?
--     (2022 is left out of the growth number because it's a part year.)
WITH cat_year AS (
    SELECT
        category,
        SUM(revenue)                                                   AS revenue_all,
        SUM(CASE WHEN YEAR(sale_date) = 2023 THEN revenue ELSE 0 END)  AS rev_2023,
        SUM(CASE WHEN YEAR(sale_date) = 2024 THEN revenue ELSE 0 END)  AS rev_2024
    FROM fmcg_clean
    GROUP BY category
)
SELECT
    category,
    ROUND(revenue_all, 0)                                    AS revenue_2022_2024,
    ROUND(100 * revenue_all / SUM(revenue_all) OVER (), 1)   AS pct_of_total,
    ROUND(rev_2023, 0)                                       AS revenue_2023,
    ROUND(rev_2024, 0)                                       AS revenue_2024,
    ROUND(100 * (rev_2024 - rev_2023) / rev_2023, 1)         AS change_pct
FROM cat_year
ORDER BY revenue_all DESC;

-- Q3. How does revenue change month to month? (2023-2024, full years)
WITH monthly AS (
    SELECT
        DATE_FORMAT(sale_date, '%Y-%m')  AS sale_month,
        SUM(revenue)                     AS revenue
    FROM fmcg_clean
    WHERE YEAR(sale_date) IN (2023, 2024)
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)
SELECT
    sale_month,
    ROUND(revenue, 0)                                                      AS revenue,
    ROUND(100 * (revenue - LAG(revenue) OVER (ORDER BY sale_month))
              / LAG(revenue) OVER (ORDER BY sale_month), 1)               AS mom_change_pct
FROM monthly
ORDER BY sale_month;

-- Q4. Seasonality: average units sold per listing by calendar month.
--     Using units per listing takes out the effect of SKUs being added.
SELECT
    MONTH(sale_date)                        AS month_num,
    ROUND(SUM(units_sold) * 1.0 / COUNT(*), 1)    AS units_per_listing
FROM fmcg_clean
GROUP BY MONTH(sale_date)
ORDER BY month_num;

-- Q5. Do promotions work? Units per listing with and without a promotion.
SELECT
    category,
    ROUND(AVG(CASE WHEN promotion_flag = 0 THEN units_sold END), 1)  AS units_no_promo,
    ROUND(AVG(CASE WHEN promotion_flag = 1 THEN units_sold END), 1)  AS units_promo,
    ROUND(100 * (AVG(CASE WHEN promotion_flag = 1 THEN units_sold END)
               / AVG(CASE WHEN promotion_flag = 0 THEN units_sold END) - 1), 0) AS lift_pct,
    ROUND(100 * AVG(promotion_flag), 1)                              AS pct_listings_on_promo
FROM fmcg_clean
GROUP BY category
UNION ALL
SELECT
    'All categories',
    ROUND(AVG(CASE WHEN promotion_flag = 0 THEN units_sold END), 1),
    ROUND(AVG(CASE WHEN promotion_flag = 1 THEN units_sold END), 1),
    ROUND(100 * (AVG(CASE WHEN promotion_flag = 1 THEN units_sold END)
               / AVG(CASE WHEN promotion_flag = 0 THEN units_sold END) - 1), 0),
    ROUND(100 * AVG(promotion_flag), 1)
FROM fmcg_clean;

-- Q6. Channel and region mix: is any one much bigger?
SELECT 'channel' AS split_by, channel AS name,
       ROUND(SUM(revenue), 0) AS revenue,
       ROUND(100 * SUM(revenue) / (SELECT SUM(revenue) FROM fmcg_clean), 1) AS pct_of_total
FROM fmcg_clean
GROUP BY channel
UNION ALL
SELECT 'region', region,
       ROUND(SUM(revenue), 0),
       ROUND(100 * SUM(revenue) / (SELECT SUM(revenue) FROM fmcg_clean), 1)
FROM fmcg_clean
GROUP BY region
ORDER BY split_by, revenue DESC;

-- Q7. Stockouts: how often is a product out of stock, and in which category?
SELECT
    category,
    SUM(stock_available = 0)                         AS stockout_listings,
    ROUND(100 * AVG(stock_available = 0), 1)         AS stockout_pct,
    SUM(CASE WHEN stock_available = 0 THEN units_sold ELSE 0 END) AS units_sold_when_out
FROM fmcg_clean
GROUP BY category
ORDER BY stockout_pct DESC;
