-- Day 2: Data Cleaning
-- Database: database/freshbasket.db (SQLite)

-- Q2.1 [Easy] How many customers have a NULL city?
SELECT COUNT(*) AS null_city FROM customers WHERE city IS NULL;

-- Q2.2 [Medium] Find duplicate emails (one email, more than one customer_id).
SELECT email, COUNT(*) AS cnt, GROUP_CONCAT(customer_id) AS ids FROM customers GROUP BY email HAVING COUNT(*)>1;

-- Q2.3 [Hard] Create clean views: clean_customers (dedup + standardized city), clean_items (quantity>0), order_totals (per-order subtotal & cogs).
DROP VIEW IF EXISTS clean_customers; DROP VIEW IF EXISTS clean_items; DROP VIEW IF EXISTS order_totals;
CREATE VIEW clean_customers AS
SELECT customer_id, name, email,
       COALESCE(UPPER(SUBSTR(TRIM(city),1,1))||LOWER(SUBSTR(TRIM(city),2)),'Unknown') AS city,
       signup_date, channel
FROM customers
WHERE customer_id IN (SELECT MIN(customer_id) FROM customers GROUP BY email);
CREATE VIEW clean_items AS SELECT * FROM order_items WHERE quantity > 0;
CREATE VIEW order_totals AS
SELECT i.order_id, SUM(i.quantity*i.unit_price) AS subtotal, SUM(i.quantity*p.cost) AS cogs
FROM clean_items i JOIN products p ON p.product_id=i.product_id
GROUP BY i.order_id;

-- Q2.4 [Easy] Show order_items rows with quantity 0 or negative.
SELECT * FROM order_items WHERE quantity <= 0;

-- Q2.5 [Easy] Show delivered orders with delivery_minutes > 180 (outliers).
SELECT order_id, delivery_minutes FROM orders WHERE status='Delivered' AND delivery_minutes>180;

