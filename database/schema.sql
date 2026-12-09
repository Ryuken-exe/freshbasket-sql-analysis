-- FreshBasket Database Schema (SQLite; MySQL/PostgreSQL need minor syntax changes)
CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name TEXT, email TEXT, city TEXT,
  signup_date TEXT, channel TEXT
);
CREATE TABLE products (
  product_id INTEGER PRIMARY KEY,
  product_name TEXT, category TEXT,
  price REAL, cost REAL
);
CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(customer_id),
  order_date TEXT, order_hour INTEGER,
  status TEXT,              -- Delivered / Cancelled / Returned
  coupon_code TEXT,         -- NULL = no coupon
  discount_amount REAL,
  payment_method TEXT,
  delivery_minutes INTEGER  -- NULL for cancelled orders
);
CREATE TABLE order_items (
  item_id INTEGER PRIMARY KEY,
  order_id INTEGER REFERENCES orders(order_id),
  product_id INTEGER REFERENCES products(product_id),
  quantity INTEGER, unit_price REAL
);
