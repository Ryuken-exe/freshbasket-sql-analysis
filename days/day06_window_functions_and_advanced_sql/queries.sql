-- Day 6: Window Functions and Advanced SQL
-- Database: database/freshbasket.db (SQLite)

-- Q6.1 [Medium] Rank products within each category by revenue.
WITH r AS (SELECT p.category, p.product_name, SUM(i.quantity*i.unit_price) AS revenue FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY p.product_id) SELECT category, product_name, ROUND(revenue,2) AS revenue, RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rnk FROM r ORDER BY category, rnk;

-- Q6.2 [Medium] Calculate the running total of daily revenue.
WITH d AS (SELECT o.order_date, SUM(t.subtotal-o.discount_amount) AS rev FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY o.order_date) SELECT order_date, ROUND(rev,2) AS daily_rev, ROUND(SUM(rev) OVER (ORDER BY order_date),2) AS running_total FROM d;

-- Q6.3 [Hard] Calculate month-over-month revenue growth % (LAG).
WITH m AS (SELECT strftime('%Y-%m',o.order_date) AS month, SUM(t.subtotal-o.discount_amount) AS rev FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY month) SELECT month, ROUND(rev,2) AS revenue, ROUND(100.0*(rev-LAG(rev) OVER (ORDER BY month))/LAG(rev) OVER (ORDER BY month),2) AS mom_growth_pct FROM m;

-- Q6.4 [Hard] When was each customer's previous order, and what was the gap in days?
SELECT customer_id, order_id, order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_order, CAST(julianday(order_date)-julianday(LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id)) AS INT) AS gap_days FROM orders WHERE status='Delivered' ORDER BY customer_id, order_date LIMIT 50;

-- Q6.5 [Hard] Find the top 3 products in each category.
WITH r AS (SELECT p.category, p.product_name, SUM(i.quantity*i.unit_price) AS revenue, ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(i.quantity*i.unit_price) DESC) AS rn FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY p.product_id) SELECT category, product_name, ROUND(revenue,2) AS revenue FROM r WHERE rn<=3 ORDER BY category, rn;

