-- Demand forecast + reorder quantity per SKU
WITH demand AS (
    SELECT sku,
        SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '60 days' THEN units ELSE 0 END) AS last_60d,
        SUM(CASE WHEN order_date >= CURRENT_DATE - INTERVAL '180 days' THEN units ELSE 0 END) AS last_180d
    FROM sales GROUP BY sku
), forecast AS (
    SELECT sku, ROUND(0.7*last_60d + 0.3*(last_180d/3.0)) AS forecast_60d FROM demand
)
SELECT f.sku, f.forecast_60d, i.stock, i.wip,
       GREATEST(0, f.forecast_60d - (i.stock + i.wip)) AS reorder_qty
FROM forecast f JOIN inventory i ON i.sku = f.sku
ORDER BY reorder_qty DESC;
