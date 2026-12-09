-- =====================================================================
-- Project 4: Sales Data Warehouse | Script 2 of 3: TRANSFORM & LOAD
-- Reads the staging tables (stg_sales, stg_products, stg_branches),
-- validates them and populates the star schema.
-- =====================================================================

-- 1) Record sales lines that fail validation (they are NOT loaded into the fact table)
INSERT INTO etl_rejected_sales (sale_id, reason)
SELECT s.sale_id,
       CASE
         WHEN s.sale_id IS NULL OR TRIM(s.sale_id) = ''              THEN 'missing sale_id'
         WHEN s.sale_id IN (SELECT sale_id FROM stg_sales
                            GROUP BY sale_id HAVING COUNT(*) > 1)    THEN 'duplicate sale_id'
         WHEN date(s.sale_date) IS NULL                              THEN 'invalid sale_date'
         WHEN s.quantity IS NULL OR s.quantity <= 0                  THEN 'invalid quantity'
         WHEN s.unit_price_ugx IS NULL OR s.unit_price_ugx <= 0      THEN 'invalid unit price'
         WHEN s.product_id NOT IN (SELECT product_id FROM stg_products) THEN 'unknown product_id'
         WHEN s.branch_id  NOT IN (SELECT branch_id  FROM stg_branches) THEN 'unknown branch_id'
       END AS reason
FROM stg_sales s
WHERE s.sale_id IS NULL OR TRIM(s.sale_id) = ''
   OR s.sale_id IN (SELECT sale_id FROM stg_sales GROUP BY sale_id HAVING COUNT(*) > 1)
   OR date(s.sale_date) IS NULL
   OR s.quantity IS NULL OR s.quantity <= 0
   OR s.unit_price_ugx IS NULL OR s.unit_price_ugx <= 0
   OR s.product_id NOT IN (SELECT product_id FROM stg_products)
   OR s.branch_id  NOT IN (SELECT branch_id  FROM stg_branches);

-- 2) A view of the valid sales lines (everything not rejected)
DROP VIEW IF EXISTS v_valid_sales;
CREATE VIEW v_valid_sales AS
SELECT * FROM stg_sales
WHERE sale_id NOT IN (SELECT sale_id FROM etl_rejected_sales WHERE sale_id IS NOT NULL);

-- 3) Date dimension: one row for every calendar day between the first and last sale
WITH RECURSIVE days(d) AS (
    SELECT MIN(date(sale_date)) FROM v_valid_sales
    UNION ALL
    SELECT date(d, '+1 day') FROM days WHERE d < (SELECT MAX(date(sale_date)) FROM v_valid_sales)
)
INSERT INTO dim_date (date_key, full_date, day_of_month, month_number, month_name, year_month, quarter, year, day_name)
SELECT CAST(strftime('%Y%m%d', d) AS INTEGER),
       d,
       CAST(strftime('%d', d) AS INTEGER),
       CAST(strftime('%m', d) AS INTEGER),
       CASE strftime('%m', d) WHEN '01' THEN 'January' WHEN '02' THEN 'February' WHEN '03' THEN 'March'
                              WHEN '04' THEN 'April'   WHEN '05' THEN 'May'      WHEN '06' THEN 'June'
                              WHEN '07' THEN 'July'    WHEN '08' THEN 'August'   WHEN '09' THEN 'September'
                              WHEN '10' THEN 'October' WHEN '11' THEN 'November' ELSE 'December' END,
       strftime('%Y-%m', d),
       (CAST(strftime('%m', d) AS INTEGER) + 2) / 3,
       CAST(strftime('%Y', d) AS INTEGER),
       CASE strftime('%w', d) WHEN '0' THEN 'Sunday' WHEN '1' THEN 'Monday' WHEN '2' THEN 'Tuesday'
                              WHEN '3' THEN 'Wednesday' WHEN '4' THEN 'Thursday' WHEN '5' THEN 'Friday'
                              ELSE 'Saturday' END
FROM days;

-- 4) Product and branch dimensions (trim text, one row per business key)
INSERT INTO dim_product (product_id, product_name, category, list_price_ugx)
SELECT TRIM(product_id), TRIM(product_name), TRIM(category), unit_price_ugx
FROM stg_products
GROUP BY TRIM(product_id);

INSERT INTO dim_branch (branch_id, branch_name, region)
SELECT TRIM(branch_id), TRIM(branch_name), TRIM(region)
FROM stg_branches
GROUP BY TRIM(branch_id);

-- 5) Fact table: look up surrogate keys; revenue uses the HISTORICAL unit price on the sales line
INSERT INTO fact_sales (sale_id, date_key, product_key, branch_key, quantity, unit_price_ugx, revenue_ugx)
SELECT v.sale_id,
       CAST(strftime('%Y%m%d', v.sale_date) AS INTEGER),
       p.product_key,
       b.branch_key,
       v.quantity,
       v.unit_price_ugx,
       v.quantity * v.unit_price_ugx
FROM v_valid_sales v
JOIN dim_product p ON p.product_id = TRIM(v.product_id)
JOIN dim_branch  b ON b.branch_id  = TRIM(v.branch_id);
