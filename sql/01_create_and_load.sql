-- 01_create_and_load.sql
-- Create the raw table and load the Kaggle CSV into MySQL 8.
-- Source: FMCG Daily Sales Data (2022-2024), Beata Faron, Kaggle (CC0).

CREATE DATABASE IF NOT EXISTS fmcg;
USE fmcg;

DROP TABLE IF EXISTS fmcg_raw;

CREATE TABLE fmcg_raw (
    sale_date        DATE          NOT NULL,
    sku              VARCHAR(10)   NOT NULL,
    brand            VARCHAR(20)   NOT NULL,
    segment          VARCHAR(30)   NOT NULL,
    category         VARCHAR(20)   NOT NULL,
    channel          VARCHAR(20)   NOT NULL,
    region           VARCHAR(20)   NOT NULL,
    pack_type        VARCHAR(20)   NOT NULL,
    price_unit       DECIMAL(6,2)  NOT NULL,
    promotion_flag   TINYINT       NOT NULL,
    delivery_days    TINYINT       NOT NULL,
    stock_available  INT           NOT NULL,
    delivered_qty    INT           NOT NULL,
    units_sold       INT           NOT NULL
);

-- Put FMCG_2022_2024.csv in data/raw/ and run from the repo folder.
-- In MySQL Workbench, turn on local_infile first:  SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'data/raw/FMCG_2022_2024.csv'
INTO TABLE fmcg_raw
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- Expect 190,757 rows.
SELECT COUNT(*) AS rows_loaded FROM fmcg_raw;
