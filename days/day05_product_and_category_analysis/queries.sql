-- Day 5: Product and Category Analysis
-- Database: database/freshbasket.db (SQLite)

-- Q5.1 [Easy] Find the top 5 products by revenue.
SELECT p.product_name, p.category, SUM(i.quantity) AS units, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY p.product_id ORDER BY revenue DESC LIMIT 5;

-- Q5.2 [Medium] Find revenue by category and its % share.
SELECT p.category, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue, ROUND(100.0*SUM(i.quantity*i.unit_price)/SUM(SUM(i.quantity*i.unit_price)) OVER (),2) AS share_pct FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY p.category ORDER BY revenue DESC;

-- Q5.3 [Medium] Find margin % by category.
SELECT p.category, ROUND(100.0*SUM(i.quantity*(i.unit_price-p.cost))/SUM(i.quantity*i.unit_price),2) AS margin_pct FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status='Delivered' GROUP BY p.category ORDER BY margin_pct;

-- Q5.4 [Easy] Find products that have never been sold.
SELECT p.product_id, p.product_name FROM products p LEFT JOIN order_items i ON i.product_id=p.product_id WHERE i.item_id IS NULL;

-- Q5.5 [Hard] Find return rate by category (out of Delivered + Returned items).
SELECT p.category, ROUND(100.0*SUM(CASE WHEN o.status='Returned' THEN 1 ELSE 0 END)/COUNT(*),2) AS return_rate_pct FROM clean_items i JOIN orders o USING(order_id) JOIN products p USING(product_id) WHERE o.status IN ('Delivered','Returned') GROUP BY p.category ORDER BY return_rate_pct DESC;

