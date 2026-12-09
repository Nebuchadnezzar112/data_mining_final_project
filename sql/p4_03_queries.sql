-- =====================================================================
-- Project 4: Sales Data Warehouse | Script 3 of 3: REPORTING QUERIES
-- Revenue = SUM(quantity * historical unit_price_ugx), stored as fact_sales.revenue_ugx
-- Each query is preceded by a "name" marker line so the notebook can run them one by one.
-- =====================================================================

-- name: total_revenue
SELECT COUNT(*)              AS sale_lines,
       SUM(quantity)         AS units_sold,
       SUM(revenue_ugx)      AS total_revenue_ugx
FROM fact_sales;

-- name: revenue_by_month
SELECT d.year_month,
       d.month_name,
       COUNT(*)              AS sale_lines,
       SUM(f.quantity)       AS units_sold,
       SUM(f.revenue_ugx)    AS revenue_ugx
FROM fact_sales f
JOIN dim_date d ON d.date_key = f.date_key
GROUP BY d.year_month, d.month_name
ORDER BY d.year_month;

-- name: revenue_by_branch
SELECT b.branch_name,
       b.region,
       COUNT(*)              AS sale_lines,
       SUM(f.revenue_ugx)    AS revenue_ugx,
       ROUND(100.0 * SUM(f.revenue_ugx) / (SELECT SUM(revenue_ugx) FROM fact_sales), 1) AS pct_of_total
FROM fact_sales f
JOIN dim_branch b ON b.branch_key = f.branch_key
GROUP BY b.branch_name, b.region
ORDER BY revenue_ugx DESC;

-- name: revenue_by_category
SELECT p.category,
       SUM(f.quantity)       AS units_sold,
       SUM(f.revenue_ugx)    AS revenue_ugx,
       ROUND(100.0 * SUM(f.revenue_ugx) / (SELECT SUM(revenue_ugx) FROM fact_sales), 1) AS pct_of_total
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY p.category
ORDER BY revenue_ugx DESC;

-- name: top5_products
SELECT p.product_id,
       p.product_name,
       p.category,
       SUM(f.quantity)       AS units_sold,
       SUM(f.revenue_ugx)    AS revenue_ugx
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue_ugx DESC
LIMIT 5;

-- name: revenue_by_month_and_branch
SELECT d.year_month,
       b.branch_name,
       SUM(f.revenue_ugx)    AS revenue_ugx
FROM fact_sales f
JOIN dim_date   d ON d.date_key   = f.date_key
JOIN dim_branch b ON b.branch_key = f.branch_key
GROUP BY d.year_month, b.branch_name
ORDER BY d.year_month, b.branch_name;

-- name: revenue_by_branch_and_category
SELECT b.branch_name,
       p.category,
       SUM(f.revenue_ugx)    AS revenue_ugx
FROM fact_sales f
JOIN dim_branch  b ON b.branch_key  = f.branch_key
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY b.branch_name, p.category
ORDER BY b.branch_name, p.category;
