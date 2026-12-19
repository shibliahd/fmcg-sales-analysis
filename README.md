# FMCG Sales Analysis

**📊 [Live interactive dashboard](https://shibliahd.github.io/dashboards/fmcg/)**: filter the data and hover any chart.

Which products drive revenue for a fast-moving consumer goods (FMCG) business, when do people buy, and do promotions pay off?

**Tools:** MySQL (window functions, CTEs) · Python for charts · Power BI dashboard coming next

**Data:** 190,754 daily sales records, Jan 2022 – Dec 2024, 30 products, 3 channels, 3 regions

---

## Key findings

1. **A few products carry the business.** The top 10 of 30 SKUs bring in **41%** of revenue. Six of those ten are yogurt.
2. **Yogurt is the engine.** It makes up **41.2%** of all revenue. It's also the only category that grew in 2024 (**+1.8%**). Juice fell the most (**−11.8%**).
3. **Promotions almost double sales.** A listing on promotion sells **34.1** units a day on average, against **17.4** without. That's a **+95%** lift, and it holds in every category. Only **14.9%** of listings are on promotion, so there's room to use them more.
4. **Summer is peak season.** Units per listing climb from **16.6** in December to **23.1** in July, a **39%** swing. Stock and promotions should follow that curve.
5. **2024 was flat even with more listings.** Revenue slipped **1.0%** (8.44M → 8.35M) while listings grew **8.3%**. Each listing sold less: **20.7 → 18.9** units. More shelf space didn't bring more sales.

![Top 10 SKUs](images/top10_skus.png)

![Category revenue](images/category_revenue.png)

![Monthly revenue](images/monthly_revenue.png)

![Promotion lift](images/promo_lift.png)

## What I'd recommend

- **Protect the top 10 SKUs.** They earn 41% of revenue, so they come first for stock and shelf space.
- **Run more promotions in spring and summer.** The lift is large everywhere, and demand is already rising then.
- **Review Juice.** It's one SKU, 3.3% of revenue, and falling fast.
- **Look at why sales per listing fell in 2024** before adding more listings.

---

## Business questions

1. Which 10 SKUs bring in the most revenue, and what share of the total?
2. Which categories drive revenue, and how did they do in 2024 vs 2023?
3. How does revenue change month to month?
4. Which months sell the most?
5. Do promotions work, and by how much?
6. Does any channel or region stand out?
7. How often are products out of stock?

## Data

| | |
|---|---|
| Source | [FMCG Daily Sales Data (2022–2024)](https://www.kaggle.com/datasets/beatafaron/fmcg-daily-sales-data-to-2022-2024) by Beata Faron, Kaggle |
| License | CC0: Public Domain |
| Type | Synthetic (simulated) sales, modeled on real FMCG companies |
| Rows | 190,757 raw, 190,754 after cleaning |
| Period | Jan 21, 2022 – Dec 31, 2024 |
| One row is | One SKU, on one day, in one channel and region |

Full field list: [docs/data-dictionary.md](docs/data-dictionary.md)

**Revenue** = unit price × units sold. The source doesn't name a currency, so revenue is shown as plain numbers.

## How I did it

1. **Load** – Created the table and loaded the CSV into MySQL. ([sql/01_create_and_load.sql](sql/01_create_and_load.sql))
2. **Clean** – Checked for blanks (none) and duplicates (none). Found **3 rows** with negative sales, stock and deliveries, which can't happen, and removed them. Added a revenue column. ([sql/02_clean.sql](sql/02_clean.sql))
3. **Explore** – Checked the date range, totals by year, and when each SKU first appears. ([sql/03_explore.sql](sql/03_explore.sql))
4. **Analyze** – Answered each question with CTEs and window functions such as `RANK`, running totals with `SUM() OVER`, and `LAG` for month-over-month change. ([sql/04_analysis.sql](sql/04_analysis.sql))

## Things I checked and noted

- **2022 is a part year with fewer products.** It starts on Jan 21, and SKUs were added over time (20 in 2022, 30 by May 2023). So I compared growth on 2023 vs 2024 only, and used units per listing where the product count would skew things.
- **Channels and regions are almost exactly even** (each about 33%). That's likely because the data is simulated, so I didn't draw conclusions from them.
- **The dataset notes say prices rise each year and new SKUs launch in 2024.** The data doesn't show that: average price stays at **5.25** every year, and every SKU first appears in 2022 or 2023. I worked from what the data shows.
- **Stockouts:** about **2%** of listings had zero stock and zero sales, at about the same rate in every category.

## Project files

```
fmcg-sales-analysis/
├── data/raw/          original Kaggle CSV
├── sql/               load, clean, explore and analysis queries (MySQL 8)
├── images/            charts used in this README
└── docs/              data dictionary
```

## What's next

- An interactive Power BI dashboard with a star schema and DAX measures.
- An estimate of sales lost to stockouts.
- A forecast for next year's demand by month.

---

**About me:** I'm Shibli Ahmed. I worked 7+ years in brand and sales for brands like KTM, Royal Enfield and JTI, and I'm finishing an MBA in MIS. This project turns that business experience into data skills.
