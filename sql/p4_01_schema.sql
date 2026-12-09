-- =====================================================================
-- Project 4: Sales Data Warehouse | Script 1 of 3: STAR SCHEMA (DDL)
-- Grain of fact_sales: ONE ROW PER SALE LINE (one sale_id).
-- Staging tables (stg_*) are created by the notebook when it loads the CSVs.
-- =====================================================================
DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_date;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_branch;
DROP TABLE IF EXISTS etl_rejected_sales;

CREATE TABLE dim_date (
    date_key      INTEGER PRIMARY KEY,      -- YYYYMMDD, e.g. 20260522
    full_date     TEXT    NOT NULL UNIQUE,  -- ISO date 'YYYY-MM-DD'
    day_of_month  INTEGER NOT NULL,
    month_number  INTEGER NOT NULL,
    month_name    TEXT    NOT NULL,
    year_month    TEXT    NOT NULL,         -- 'YYYY-MM' for monthly reporting
    quarter       INTEGER NOT NULL,
    year          INTEGER NOT NULL,
    day_name      TEXT    NOT NULL
);

CREATE TABLE dim_product (
    product_key     INTEGER PRIMARY KEY AUTOINCREMENT,  -- surrogate key
    product_id      TEXT NOT NULL UNIQUE,               -- business (natural) key
    product_name    TEXT NOT NULL,
    category        TEXT NOT NULL,
    list_price_ugx  INTEGER                             -- current reference price (NOT used for revenue)
);

CREATE TABLE dim_branch (
    branch_key   INTEGER PRIMARY KEY AUTOINCREMENT,     -- surrogate key
    branch_id    TEXT NOT NULL UNIQUE,                  -- business (natural) key
    branch_name  TEXT NOT NULL,
    region       TEXT NOT NULL
);

CREATE TABLE fact_sales (
    sale_id         TEXT    PRIMARY KEY,                -- degenerate dimension
    date_key        INTEGER NOT NULL REFERENCES dim_date(date_key),
    product_key     INTEGER NOT NULL REFERENCES dim_product(product_key),
    branch_key      INTEGER NOT NULL REFERENCES dim_branch(branch_key),
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_ugx  INTEGER NOT NULL CHECK (unit_price_ugx > 0),   -- historical transaction price
    revenue_ugx     INTEGER NOT NULL                               -- quantity * unit_price_ugx
);

CREATE TABLE etl_rejected_sales (
    sale_id     TEXT,
    reason      TEXT
);
