# FMCG Sales Analysis

Which products, regions and months drive revenue for a fast-moving consumer goods (FMCG) business, and where is growth slowing?

**Tools:** MySQL · Excel · Power BI
**Status:** In progress

---

## Key findings

_Coming soon. Each finding will have a number behind it._

1. _Top products: what share of revenue comes from the top 10 SKUs?_
2. _Regions: which region grew fastest, and which fell behind?_
3. _Timing: which months peak, and which slow down?_

![Dashboard overview](images/dashboard-overview.png)

---

## Business questions

1. Which 10 SKUs bring in the most revenue?
2. Which regions are growing, and which are shrinking?
3. How does revenue change month over month?
4. Which product categories have the best average price and margin?
5. Which products sell a lot of units but bring in little revenue?

## Data

| | |
|---|---|
| Source | _To add_ |
| Rows | _To add_ |
| Period | _To add_ |
| Main fields | _To add_ |

Full field list: [docs/data-dictionary.md](docs/data-dictionary.md)

## How I did it

1. **Clean** – Loaded the raw data into MySQL. Fixed data types, blanks and duplicates. ([sql/01_clean.sql](sql/01_clean.sql))
2. **Explore** – Checked row counts, date range and totals. ([sql/02_explore.sql](sql/02_explore.sql))
3. **Analyze** – Answered each business question in SQL using JOINs, CTEs and window functions. ([sql/03_analysis.sql](sql/03_analysis.sql))
4. **Summarize** – Built pivot tables and charts in Excel. ([excel/](excel/))
5. **Visualize** – Built an interactive Power BI dashboard with a star schema and DAX measures. ([powerbi/](powerbi/))

## Project files

```
fmcg-sales-analysis/
├── data/
│   ├── raw/          original data
│   └── clean/        cleaned data
├── sql/              cleaning, exploring and analysis queries
├── excel/            pivot tables and charts
├── powerbi/          Power BI dashboard (.pbix)
├── images/           dashboard screenshots
└── docs/             data dictionary and notes
```

## What I'd do next

- Add a forecast for next quarter's sales.
- Test whether price changes affected units sold.

---

**About me:** I'm Shibli Ahmed. I worked 7+ years in brand and sales for brands like KTM, Royal Enfield and JTI, and I'm finishing an MBA in MIS. I built this project to turn that business experience into data skills.
