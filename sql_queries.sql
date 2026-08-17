-- ============================================
-- Retail Sales & Profitability Analysis
-- SQL Analysis Queries (SQLite)
-- ============================================

-- Setup: fix sub-category column name (dash breaks SQL parsing)
ALTER TABLE orders RENAME COLUMN "sub-category" TO sub_category;

-- 1. Sales & profit by category
SELECT category,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 2. Profit margin by discount bucket (core finding)
SELECT
  CASE
    WHEN discount = 0 THEN 'No Discount'
    WHEN discount <= 0.2 THEN 'Low (0-20%)'
    WHEN discount <= 0.4 THEN 'Medium (20-40%)'
    ELSE 'High (40%+)'
  END AS discount_bucket,
  ROUND(AVG(profit_margin) * 100, 2) AS avg_profit_margin_pct,
  COUNT(*) AS num_orders
FROM orders
GROUP BY discount_bucket
ORDER BY avg_profit_margin_pct DESC;

-- 3. Avg discount vs avg margin by category
SELECT category,
       ROUND(AVG(discount) * 100, 2) AS avg_discount_pct,
       ROUND(AVG(profit_margin) * 100, 2) AS avg_profit_margin_pct
FROM orders
GROUP BY category
ORDER BY avg_discount_pct DESC;

-- 4. Furniture sub-category drill-down (finds the exact problem: Tables)
SELECT category, sub_category,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM orders
WHERE category = 'Furniture'
GROUP BY sub_category
ORDER BY total_profit ASC;

-- 5. Monthly sales trend (seasonality)
SELECT order_month, ROUND(SUM(sales), 2) AS monthly_sales
FROM orders
GROUP BY order_month
ORDER BY order_month;

-- 6. Top 10 customers by revenue
SELECT customer_name,
       ROUND(SUM(sales), 2) AS total_sales,
       COUNT(DISTINCT order_id) AS num_orders
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 7. Region performance
SELECT region,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- 8. Avg discount by region
SELECT region, ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM orders
GROUP BY region
ORDER BY avg_discount_pct DESC;