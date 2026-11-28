-- SQLite: import outputs/orders_clean.csv as orders and items_clean.csv as items.
-- Count unique orders (already one row per order).
SELECT COUNT(*) AS total_orders FROM orders;
-- Average binary flag gives the proportion of late orders.
SELECT ROUND(100.0 * AVG(late), 2) AS late_pct FROM orders;
-- Compare shipping modes. COUNT measures exposure, SUM counts late orders.
SELECT shipping_mode, COUNT(*) AS orders, SUM(late) AS late_orders,
       ROUND(100.0 * AVG(late), 2) AS late_pct
FROM orders GROUP BY shipping_mode ORDER BY late_orders DESC;
-- Filter destination markets, not customer nationality.
SELECT country, COUNT(*) AS orders, ROUND(100.0 * AVG(late), 2) AS late_pct
FROM orders WHERE country IN ('Germany','France','Ireland') GROUP BY country;
-- Sum monetary values at item grain, not order grain.
SELECT ROUND(SUM(net_sales),2) AS recorded_sales, ROUND(SUM(profit),2) AS recorded_profit FROM items;
-- Group by calendar month to identify trends.
SELECT SUBSTR(order_date,1,7) AS month, COUNT(*) AS orders, ROUND(AVG(late)*100,2) AS late_pct
FROM orders GROUP BY month ORDER BY month;
