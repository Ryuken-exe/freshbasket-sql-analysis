-- Day 10: Final Insights and Dashboard
-- Database: database/freshbasket.db (SQLite)

-- Q10.1 [Hard] Build an executive summary in a single query (orders, customers, revenue, profit, AOV, late%).
WITH x AS (SELECT o.*, t.subtotal, t.cogs FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered') SELECT COUNT(*) AS delivered_orders, COUNT(DISTINCT customer_id) AS active_customers, ROUND(SUM(subtotal-discount_amount),2) AS net_revenue, ROUND(SUM(subtotal-discount_amount-cogs),2) AS gross_profit, ROUND(AVG(subtotal-discount_amount),2) AS aov, ROUND(100.0*SUM(CASE WHEN delivery_minutes BETWEEN 46 AND 179 THEN 1 ELSE 0 END)/COUNT(*),2) AS late_pct FROM x;

-- Q10.2 [Medium] Find the top 5 city x category combinations by revenue.
SELECT c.city, p.category, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM clean_items i JOIN orders o USING(order_id) JOIN clean_customers c ON c.customer_id=o.customer_id JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY c.city, p.category ORDER BY revenue DESC LIMIT 5;

-- Q10.3 [Hard] How many orders ran at a loss (negative profit after discount)? Break down by coupon.
SELECT COALESCE(o.coupon_code,'NO COUPON') AS coupon, COUNT(*) AS loss_orders, ROUND(SUM(t.subtotal-o.discount_amount-t.cogs),2) AS total_loss FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' AND (t.subtotal-o.discount_amount-t.cogs)<0 GROUP BY coupon ORDER BY total_loss;

-- Q10.4 [Medium] Bangalore vs other cities: compare late %.
SELECT CASE WHEN c.city='Bangalore' THEN 'Bangalore' ELSE 'Other cities' END AS region, COUNT(*) AS orders, ROUND(AVG(o.delivery_minutes),1) AS avg_minutes, ROUND(100.0*SUM(CASE WHEN o.delivery_minutes>45 THEN 1 ELSE 0 END)/COUNT(*),2) AS late_pct FROM orders o JOIN clean_customers c ON c.customer_id=o.customer_id WHERE o.status IN ('Delivered','Returned') AND o.delivery_minutes<180 GROUP BY region;

-- Q10.5 [Hard] Create a v_monthly_dashboard VIEW for the dashboard (month, orders, revenue, profit, cancel %).
DROP VIEW IF EXISTS v_monthly_dashboard;
CREATE VIEW v_monthly_dashboard AS
SELECT strftime('%Y-%m',o.order_date) AS month, COUNT(*) AS total_orders,
  ROUND(SUM(CASE WHEN o.status='Delivered' THEN t.subtotal-o.discount_amount ELSE 0 END),2) AS net_revenue,
  ROUND(SUM(CASE WHEN o.status='Delivered' THEN t.subtotal-o.discount_amount-t.cogs ELSE 0 END),2) AS gross_profit,
  ROUND(100.0*SUM(CASE WHEN o.status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*),2) AS cancel_pct
FROM orders o JOIN order_totals t USING(order_id) GROUP BY month;
SELECT * FROM v_monthly_dashboard;

