-- Repeat customers and customer value ranking
WITH customer_orders AS (
    SELECT customer_id, COUNT(DISTINCT order_id) AS orders,
           SUM(revenue) AS lifetime_value, MAX(order_date) AS last_order
    FROM orders GROUP BY customer_id
)
SELECT *, RANK() OVER (ORDER BY lifetime_value DESC) AS value_rank,
       CASE WHEN orders > 1 THEN 'Repeat' ELSE 'New' END AS customer_type,
       CASE WHEN last_order < CURRENT_DATE - INTERVAL '90 days' THEN 'At Risk' ELSE 'Active' END AS churn_status
FROM customer_orders ORDER BY lifetime_value DESC;
