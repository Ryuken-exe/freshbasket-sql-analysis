# Day 6: Window Functions and Advanced SQL

**Goal:** Use RANK, LAG and running totals for deeper insights.

## Problem (what went wrong)
Simple GROUP BY can't answer these: the top 3 products in each category, month-on-month growth, and how many days a customer waited between two orders.

## What happened
The analyst wrote subqueries inside subqueries, and the query was slow and hard to understand. Window functions did the same job in 5 lines.

## Data Analyst / SQL Developer's Task
1. Ranking with RANK / ROW_NUMBER
2. Running total (cumulative revenue)
3. Month-over-month growth with LAG
4. Gap between a customer's consecutive orders
5. Make queries readable with CTEs

## Deliverable
Advanced query set (CTE + window functions)

## Files
- `queries.sql`: solutions to all questions for this day
- Question list: see the Day 6 section in `../../questions.md`
