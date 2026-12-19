# Data dictionary

Table `fmcg_clean` (built in `sql/02_clean.sql`). One row = one SKU, on one day, in one channel and region.

| Field | Type | Example | Meaning |
|---|---|---|---|
| sale_date | DATE | 2022-01-21 | Day of the sales |
| sku | VARCHAR | MI-006 | Product code. The first two letters show the category (MI = Milk, YO = Yogurt, RE = Ready meal, SN = Snack bar, JU = Juice) |
| brand | VARCHAR | MiBrand1 | Brand name (14 brands) |
| segment | VARCHAR | Milk-Seg3 | Segment within the category |
| category | VARCHAR | Milk | Product category (5 categories) |
| channel | VARCHAR | Retail | Sales channel: Retail, Discount or E-commerce |
| region | VARCHAR | PL-Central | Region in Poland: PL-Central, PL-North or PL-South |
| pack_type | VARCHAR | Multipack | Pack: Single, Multipack or Carton |
| price_unit | DECIMAL | 2.38 | Average price per unit that day (1.50 to 9.00) |
| promotion_flag | TINYINT | 0 | 1 if a promotion ran that day, 0 if not |
| delivery_days | TINYINT | 1 | Days from order to delivery (1 to 5) |
| stock_available | INT | 141 | Units in stock that day |
| delivered_qty | INT | 128 | Units delivered that day |
| units_sold | INT | 9 | Units sold that day |
| revenue | DECIMAL | 21.42 | Added in cleaning: price_unit × units_sold |

**Removed in cleaning:** 3 rows where units_sold, stock_available and delivered_qty were all negative.
