-- Day 7: Cohort and Retention Analysis
-- Database: database/freshbasket.db (SQLite)

-- Q7.1 [Easy] Find the size of each signup-month cohort.
SELECT strftime('%Y-%m',signup_date) AS cohort, COUNT(*) AS size FROM clean_customers GROUP BY cohort ORDER BY cohort;

-- Q7.2 [Hard] How many customers reordered within 30 days of their first order?
WITH f AS (SELECT customer_id, MIN(order_date) AS first_d FROM orders WHERE status='Delivered' GROUP BY customer_id) SELECT COUNT(DISTINCT f.customer_id) AS customers, COUNT(DISTINCT o.customer_id) AS repeated_30d, ROUND(100.0*COUNT(DISTINCT o.customer_id)/COUNT(DISTINCT f.customer_id),2) AS repeat_pct FROM f LEFT JOIN orders o ON o.customer_id=f.customer_id AND o.status='Delivered' AND o.order_date>f.first_d AND julianday(o.order_date)-julianday(f.first_d)<=30;

-- Q7.3 [Hard] Build a retention matrix: cohort month x months since signup (active customers).
SELECT strftime('%Y-%m',c.signup_date) AS cohort, (CAST(strftime('%Y',o.order_date) AS INT)-CAST(strftime('%Y',c.signup_date) AS INT))*12+CAST(strftime('%m',o.order_date) AS INT)-CAST(strftime('%m',c.signup_date) AS INT) AS month_no, COUNT(DISTINCT o.customer_id) AS active_customers FROM clean_customers c JOIN orders o ON o.customer_id=c.customer_id AND o.status='Delivered' GROUP BY cohort, month_no ORDER BY cohort, month_no;

-- Q7.4 [Hard] Find the average gap (in days) between the first and second order.
WITH r AS (SELECT customer_id, order_date, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS rn FROM orders WHERE status='Delivered') SELECT ROUND(AVG(julianday(b.order_date)-julianday(a.order_date)),1) AS avg_days FROM r a JOIN r b ON a.customer_id=b.customer_id AND a.rn=1 AND b.rn=2;

-- Q7.5 [Medium] Find churned customers: those whose last order was 60+ days before the dataset's last date.
SELECT customer_id, MAX(order_date) AS last_order FROM orders WHERE status='Delivered' GROUP BY customer_id HAVING julianday((SELECT MAX(order_date) FROM orders))-julianday(MAX(order_date))>60 ORDER BY last_order;

