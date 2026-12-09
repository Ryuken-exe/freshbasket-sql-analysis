-- Day 3: Business KPIs
-- Database: database/freshbasket.db (SQLite)

-- Q3.1 [Easy] What is the total net revenue (Delivered orders only, after discount)?
SELECT ROUND(SUM(t.subtotal-o.discount_amount),2) AS net_revenue FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered';

-- Q3.2 [Easy] Find orders by status and their percentage.
SELECT status, COUNT(*) AS orders, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM orders),2) AS pct FROM orders GROUP BY status;

-- Q3.3 [Easy] What is the Average Order Value (AOV)?
SELECT ROUND(AVG(t.subtotal-o.discount_amount),2) AS aov FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered';

-- Q3.4 [Medium] Find monthly orders and net revenue.
SELECT strftime('%Y-%m',o.order_date) AS month, COUNT(*) AS orders, ROUND(SUM(t.subtotal-o.discount_amount),2) AS net_revenue FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY month ORDER BY month;

-- Q3.5 [Medium] Find gross profit and profit margin %.
SELECT ROUND(SUM(t.subtotal-o.discount_amount-t.cogs),2) AS gross_profit, ROUND(100.0*SUM(t.subtotal-o.discount_amount-t.cogs)/SUM(t.subtotal-o.discount_amount),2) AS margin_pct FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered';

