# Questions: FreshBasket SQL Project

Total **50 questions** (10 days x 5 questions). The solution to each question is in `days/dayXX_*/queries.sql`. Try them yourself first.

**Level guide:** Easy = basic SELECT/GROUP BY | Medium = JOIN, CASE, subquery | Hard = CTE, window functions, cohort logic

> Tip: Create the **views** from Day 2 first, because the later days depend on them.

## Quick Index
| Day | Topic | Easy | Medium | Hard |
|---|---|---|---|---|
| 1 | Database Setup and Data Understanding | 4 | 1 | 0 |
| 2 | Data Cleaning | 3 | 1 | 1 |
| 3 | Business KPIs | 3 | 2 | 0 |
| 4 | Customer Analysis | 1 | 4 | 0 |
| 5 | Product and Category Analysis | 2 | 2 | 1 |
| 6 | Window Functions and Advanced SQL | 0 | 2 | 3 |
| 7 | Cohort and Retention Analysis | 1 | 1 | 3 |
| 8 | Delivery and Operations Problem | 0 | 4 | 1 |
| 9 | Coupon, Marketing and RFM Analysis | 2 | 1 | 2 |
| 10 | Final Insights and Dashboard | 0 | 2 | 3 |

---

## Day 1: Database Setup and Data Understanding
*Load the database and understand every table.*

| # | Question | Level |
|---|---|---|
| Q1.1 | How many rows are in each table? | Easy |
| Q1.2 | What are the first and last order dates? | Easy |
| Q1.3 | Find the distinct order statuses and their counts. | Easy |
| Q1.4 | Count customers by city in the raw data. Do you notice anything odd? | Easy |
| Q1.5 | Show the latest 10 orders with the customer's name. | Medium |

## Day 2: Data Cleaning
*Make dirty data fit for analysis.*

| # | Question | Level |
|---|---|---|
| Q2.1 | How many customers have a NULL city? | Easy |
| Q2.2 | Find duplicate emails (one email, more than one customer_id). | Medium |
| Q2.3 | Create clean views: clean_customers (dedup + standardized city), clean_items (quantity>0), order_totals (per-order subtotal & cogs). | Hard |
| Q2.4 | Show order_items rows with quantity 0 or negative. | Easy |
| Q2.5 | Show delivered orders with delivery_minutes > 180 (outliers). | Easy |

## Day 3: Business KPIs
*Calculate the basic numbers the CEO asks for first.*

| # | Question | Level |
|---|---|---|
| Q3.1 | What is the total net revenue (Delivered orders only, after discount)? | Easy |
| Q3.2 | Find orders by status and their percentage. | Easy |
| Q3.3 | What is the Average Order Value (AOV)? | Easy |
| Q3.4 | Find monthly orders and net revenue. | Medium |
| Q3.5 | Find gross profit and profit margin %. | Medium |

## Day 4: Customer Analysis
*Understand which customers drive the business.*

| # | Question | Level |
|---|---|---|
| Q4.1 | Find the top 10 customers by revenue. | Medium |
| Q4.2 | Count new signups by month. | Easy |
| Q4.3 | Find customers who have never placed an order. | Medium |
| Q4.4 | How many one-time vs repeat customers are there? | Medium |
| Q4.5 | Find revenue by city and acquisition channel. | Medium |

## Day 5: Product and Category Analysis
*Find which products make money and which lose it.*

| # | Question | Level |
|---|---|---|
| Q5.1 | Find the top 5 products by revenue. | Easy |
| Q5.2 | Find revenue by category and its % share. | Medium |
| Q5.3 | Find margin % by category. | Medium |
| Q5.4 | Find products that have never been sold. | Easy |
| Q5.5 | Find return rate by category (out of Delivered + Returned items). | Hard |

## Day 6: Window Functions and Advanced SQL
*Use RANK, LAG and running totals for deeper insights.*

| # | Question | Level |
|---|---|---|
| Q6.1 | Rank products within each category by revenue. | Medium |
| Q6.2 | Calculate the running total of daily revenue. | Medium |
| Q6.3 | Calculate month-over-month revenue growth % (LAG). | Hard |
| Q6.4 | When was each customer's previous order, and what was the gap in days? | Hard |
| Q6.5 | Find the top 3 products in each category. | Hard |

## Day 7: Cohort and Retention Analysis
*See whether customers come back after signing up.*

| # | Question | Level |
|---|---|---|
| Q7.1 | Find the size of each signup-month cohort. | Easy |
| Q7.2 | How many customers reordered within 30 days of their first order? | Hard |
| Q7.3 | Build a retention matrix: cohort month x months since signup (active customers). | Hard |
| Q7.4 | Find the average gap (in days) between the first and second order. | Hard |
| Q7.5 | Find churned customers: those whose last order was 60+ days before the dataset's last date. | Medium |

## Day 8: Delivery and Operations Problem
*Find the real cause of late deliveries and cancellations.*

| # | Question | Level |
|---|---|---|
| Q8.1 | Find average delivery time by city (excluding outliers). | Medium |
| Q8.2 | Find late order % by city (late = more than 45 minutes). | Medium |
| Q8.3 | Find late % by order hour. When is the peak problem? | Medium |
| Q8.4 | Find cancellation rate by city. | Medium |
| Q8.5 | Compare the return rate of late vs on-time orders. | Hard |

## Day 9: Coupon, Marketing and RFM Analysis
*Find the real ROI of discounts and marketing.*

| # | Question | Level |
|---|---|---|
| Q9.1 | What % of orders used a coupon? | Easy |
| Q9.2 | Find orders, AOV and gross profit by coupon (include NO COUPON too). | Hard |
| Q9.3 | Find revenue per customer by acquisition channel. | Medium |
| Q9.4 | Calculate RFM scores (using NTILE(4)) and assign each customer a segment. | Hard |
| Q9.5 | Find the orders and revenue split by payment method. | Easy |

## Day 10: Final Insights and Dashboard
*Turn all learnings into one business recommendation.*

| # | Question | Level |
|---|---|---|
| Q10.1 | Build an executive summary in a single query (orders, customers, revenue, profit, AOV, late%). | Hard |
| Q10.2 | Find the top 5 city x category combinations by revenue. | Medium |
| Q10.3 | How many orders ran at a loss (negative profit after discount)? Break down by coupon. | Hard |
| Q10.4 | Bangalore vs other cities: compare late %. | Medium |
| Q10.5 | Create a v_monthly_dashboard VIEW for the dashboard (month, orders, revenue, profit, cancel %). | Hard |
