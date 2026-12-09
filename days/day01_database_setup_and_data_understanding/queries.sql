-- Day 1: Database Setup and Data Understanding
-- Database: database/freshbasket.db (SQLite)

-- Q1.1 [Easy] How many rows are in each table?
SELECT 'customers' tbl, COUNT(*) FROM customers UNION ALL SELECT 'products',COUNT(*) FROM products UNION ALL SELECT 'orders',COUNT(*) FROM orders UNION ALL SELECT 'order_items',COUNT(*) FROM order_items;

-- Q1.2 [Easy] What are the first and last order dates?
SELECT MIN(order_date) first_order, MAX(order_date) last_order FROM orders;

-- Q1.3 [Easy] Find the distinct order statuses and their counts.
SELECT status, COUNT(*) AS orders FROM orders GROUP BY status;

-- Q1.4 [Easy] Count customers by city in the raw data. Do you notice anything odd?
SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC;

-- Q1.5 [Medium] Show the latest 10 orders with the customer's name.
SELECT o.order_id, c.name, o.order_date, o.status FROM orders o JOIN customers c ON c.customer_id=o.customer_id ORDER BY o.order_date DESC, o.order_id DESC LIMIT 10;

