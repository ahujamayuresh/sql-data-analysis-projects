-- Channel revenue, orders, units, AOV (last 30 days)
SELECT channel, COUNT(DISTINCT order_id) AS orders, SUM(units) AS units,
       SUM(revenue) AS revenue,
       ROUND(SUM(revenue)*1.0/NULLIF(COUNT(DISTINCT order_id),0),2) AS aov
FROM sales
WHERE order_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY channel ORDER BY revenue DESC;

-- Month-wise revenue trend
SELECT DATE_TRUNC('month', order_date) AS month, SUM(revenue) AS revenue
FROM sales GROUP BY 1 ORDER BY 1;
