-- Running revenue, growth %, top SKU per category
WITH daily AS (SELECT order_date, SUM(revenue) AS revenue FROM sales GROUP BY order_date)
SELECT order_date, revenue,
       SUM(revenue) OVER (ORDER BY order_date) AS running_revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY order_date))*100.0
             / NULLIF(LAG(revenue) OVER (ORDER BY order_date),0),1) AS growth_pct
FROM daily ORDER BY order_date;

WITH sku_cat AS (
    SELECT category, sku, SUM(revenue) AS revenue,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY SUM(revenue) DESC) AS rn
    FROM sales GROUP BY category, sku
)
SELECT category, sku, revenue FROM sku_cat WHERE rn <= 5 ORDER BY category, rn;
