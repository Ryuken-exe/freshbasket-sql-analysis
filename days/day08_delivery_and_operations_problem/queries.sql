-- Day 8: Delivery and Operations Problem
-- Database: database/freshbasket.db (SQLite)

-- Q8.1 [Medium] Find average delivery time by city (excluding outliers).
SELECT c.city, COUNT(*) AS orders, ROUND(AVG(o.delivery_minutes),1) AS avg_minutes FROM orders o JOIN clean_customers c ON c.customer_id=o.customer_id WHERE o.status IN ('Delivered','Returned') AND o.delivery_minutes<180 GROUP BY c.city ORDER BY avg_minutes DESC;

-- Q8.2 [Medium] Find late order % by city (late = more than 45 minutes).
SELECT c.city, ROUND(100.0*SUM(CASE WHEN o.delivery_minutes>45 THEN 1 ELSE 0 END)/COUNT(*),2) AS late_pct FROM orders o JOIN clean_customers c ON c.customer_id=o.customer_id WHERE o.status IN ('Delivered','Returned') AND o.delivery_minutes<180 GROUP BY c.city ORDER BY late_pct DESC;

-- Q8.3 [Medium] Find late % by order hour. When is the peak problem?
SELECT order_hour, COUNT(*) AS orders, ROUND(100.0*SUM(CASE WHEN delivery_minutes>45 THEN 1 ELSE 0 END)/COUNT(*),2) AS late_pct FROM orders WHERE status IN ('Delivered','Returned') AND delivery_minutes<180 GROUP BY order_hour ORDER BY order_hour;

-- Q8.4 [Medium] Find cancellation rate by city.
SELECT c.city, COUNT(*) AS orders, ROUND(100.0*SUM(CASE WHEN o.status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*),2) AS cancel_pct FROM orders o JOIN clean_customers c ON c.customer_id=o.customer_id GROUP BY c.city ORDER BY cancel_pct DESC;

-- Q8.5 [Hard] Compare the return rate of late vs on-time orders.
SELECT CASE WHEN delivery_minutes>45 THEN 'Late' ELSE 'On-time' END AS delivery, COUNT(*) AS orders, ROUND(100.0*SUM(CASE WHEN status='Returned' THEN 1 ELSE 0 END)/COUNT(*),2) AS return_pct FROM orders WHERE status IN ('Delivered','Returned') AND delivery_minutes<180 GROUP BY delivery;

