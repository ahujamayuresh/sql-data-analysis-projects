-- Validation checks before any report goes out
SELECT 'missing_sku' AS check_name, COUNT(*) AS bad_rows FROM sales WHERE sku IS NULL
UNION ALL SELECT 'negative_revenue', COUNT(*) FROM sales WHERE revenue < 0
UNION ALL SELECT 'future_dates', COUNT(*) FROM sales WHERE order_date > CURRENT_DATE
UNION ALL SELECT 'duplicate_lines', COUNT(*) FROM (
    SELECT order_id, sku FROM sales GROUP BY order_id, sku HAVING COUNT(*) > 1) d;
