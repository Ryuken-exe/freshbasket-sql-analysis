# Problem Statement: FreshBasket

## Company
**FreshBasket** is an online grocery delivery startup (Mumbai, Pune, Bangalore, Delhi, Hyderabad). Customers order groceries through the app and get delivery in 30 minutes.

## Business Problem
Over the last 6 months (Jan-Jun 2026) orders have grown, but **profit is below expectations**. Management cannot understand three things:
1. Why is revenue growing but profit is not?
2. Why are customers not ordering again?
3. Why are customer complaints (late delivery, cancellations) increasing?

## Your Role
You are the company's **Data Analyst / SQL Developer**. You have 10 days to analyze the database and give recommendations to the CEO.

## Challenges
- The data is dirty: duplicate customers, different city spellings, NULL values, invalid quantities, delivery time outliers
- There is no documentation, so you must work out the table relationships yourself
- Different teams (marketing, ops, finance) need different answers

## Impact
Because of the dirty data, earlier reports were wrong. Late deliveries in Bangalore, loss-making coupon orders and low-margin categories were dragging profit down.

## The Data Analyst's Job
1. Understand and clean the data (Day 1-2)
2. Analyze business KPIs, customers and products (Day 3-5)
3. Dig deeper with advanced SQL (window functions, cohorts) (Day 6-7)
4. Find operations and marketing problems (Day 8-9)
5. Give final recommendations to the CEO (Day 10)

## Database
| Table | Description |
|---|---|
| customers | Customer details, city, signup date, acquisition channel |
| products | Product name, category, price, cost |
| orders | Order status, coupon, discount, payment method, delivery time |
| order_items | Products and quantities within an order |

Relationship: `customers 1-N orders 1-N order_items N-1 products`

## Tools
SQL (SQLite; also works in MySQL/PostgreSQL with minor changes). You can use DB Browser for SQLite or the VS Code SQLite extension.
