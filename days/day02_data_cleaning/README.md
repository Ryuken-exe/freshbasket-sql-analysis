# Day 2: Data Cleaning

**Goal:** Make dirty data fit for analysis.

## Problem (what went wrong)
The customers table had duplicate emails, inconsistent city spellings (mumbai, MUMBAI, " Pune ") and some NULL cities. Order items had quantity 0 and negative values. Delivery times had outliers like 999 minutes.

## What happened
Because of duplicate customers, the customer count showed 412 when the real number was 400. Inconsistent city spellings split each city into 3 groups, so the city report was wrong.

## Data Analyst / SQL Developer's Task
1. Identify NULL and duplicate records
2. Standardize city names (TRIM + proper case)
3. Filter out rows with invalid quantity
4. Identify outliers and exclude them from analysis
5. Create clean VIEWS so every later day uses the same cleaned data

## Deliverable
Clean views: clean_customers, clean_items, order_totals

## Files
- `queries.sql`: solutions to all questions for this day
- Question list: see the Day 2 section in `../../questions.md`
