-- Day 4: Customer Analysis
-- Database: database/freshbasket.db (SQLite)

-- Q4.1 [Medium] Find the top 10 customers by revenue.
SELECT c.customer_id, c.name, c.city, COUNT(*) AS orders, ROUND(SUM(t.subtotal-o.discount_amount),2) AS revenue FROM orders o JOIN order_totals t USING(order_id) JOIN clean_customers c ON c.customer_id=o.customer_id WHERE o.status='Delivered' GROUP BY c.customer_id ORDER BY revenue DESC LIMIT 10;

-- Q4.2 [Easy] Count new signups by month.
SELECT strftime('%Y-%m',signup_date) AS month, COUNT(*) AS new_customers FROM clean_customers GROUP BY month ORDER BY month;

-- Q4.3 [Medium] Find customers who have never placed an order.
SELECT c.customer_id, c.name, c.signup_date FROM clean_customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.order_id IS NULL;

-- Q4.4 [Medium] How many one-time vs repeat customers are there?
WITH n AS (SELECT customer_id, COUNT(*) AS cnt FROM orders WHERE status='Delivered' GROUP BY customer_id) SELECT CASE WHEN cnt=1 THEN 'One-time' ELSE 'Repeat' END AS type, COUNT(*) AS customers FROM n GROUP BY type;

-- Q4.5 [Medium] Find revenue by city and acquisition channel.
SELECT c.city, c.channel, ROUND(SUM(t.subtotal-o.discount_amount),2) AS revenue FROM orders o JOIN order_totals t USING(order_id) JOIN clean_customers c ON c.customer_id=o.customer_id WHERE o.status='Delivered' GROUP BY c.city, c.channel ORDER BY c.city, revenue DESC;

