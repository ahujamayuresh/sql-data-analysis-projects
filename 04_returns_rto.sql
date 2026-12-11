-- Return rate by channel and payment type
SELECT channel, payment_type, COUNT(*) AS orders,
       SUM(returned) AS returned_orders,
       ROUND(AVG(returned)*100,1) AS return_rate_pct,
       SUM(CASE WHEN returned=1 THEN revenue ELSE 0 END) AS returned_value
FROM orders GROUP BY channel, payment_type ORDER BY return_rate_pct DESC;
