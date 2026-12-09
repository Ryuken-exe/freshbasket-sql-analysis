-- Day 9: Coupon, Marketing and RFM Analysis
-- Database: database/freshbasket.db (SQLite)

-- Q9.1 [Easy] What % of orders used a coupon?
SELECT ROUND(100.0*SUM(CASE WHEN coupon_code IS NOT NULL THEN 1 ELSE 0 END)/COUNT(*),2) AS coupon_usage_pct FROM orders WHERE status='Delivered';

-- Q9.2 [Hard] Find orders, AOV and gross profit by coupon (include NO COUPON too).
SELECT COALESCE(o.coupon_code,'NO COUPON') AS coupon, COUNT(*) AS orders, ROUND(AVG(t.subtotal-o.discount_amount),2) AS aov, ROUND(SUM(t.subtotal-o.discount_amount-t.cogs),2) AS gross_profit FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY coupon ORDER BY gross_profit;

-- Q9.3 [Medium] Find revenue per customer by acquisition channel.
SELECT c.channel, COUNT(DISTINCT c.customer_id) AS customers, ROUND(SUM(t.subtotal-o.discount_amount),2) AS revenue, ROUND(SUM(t.subtotal-o.discount_amount)/COUNT(DISTINCT c.customer_id),2) AS revenue_per_customer FROM clean_customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Delivered' LEFT JOIN order_totals t ON t.order_id=o.order_id GROUP BY c.channel ORDER BY revenue_per_customer DESC;

-- Q9.4 [Hard] Calculate RFM scores (using NTILE(4)) and assign each customer a segment.
WITH base AS (SELECT o.customer_id, julianday((SELECT MAX(order_date) FROM orders))-julianday(MAX(o.order_date)) AS recency, COUNT(*) AS frequency, SUM(t.subtotal-o.discount_amount) AS monetary FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY o.customer_id), s AS (SELECT *, NTILE(4) OVER (ORDER BY recency DESC) AS r, NTILE(4) OVER (ORDER BY frequency) AS f, NTILE(4) OVER (ORDER BY monetary) AS m FROM base) SELECT customer_id, r, f, m, CASE WHEN r>=3 AND f>=3 AND m>=3 THEN 'Champion' WHEN r<=2 AND f>=3 THEN 'At Risk' WHEN f<=1 THEN 'New/One-time' ELSE 'Regular' END AS segment FROM s ORDER BY r+f+m DESC LIMIT 25;

-- Q9.5 [Easy] Find the orders and revenue split by payment method.
SELECT o.payment_method, COUNT(*) AS orders, ROUND(SUM(t.subtotal-o.discount_amount),2) AS revenue FROM orders o JOIN order_totals t USING(order_id) WHERE o.status='Delivered' GROUP BY o.payment_method ORDER BY revenue DESC;

