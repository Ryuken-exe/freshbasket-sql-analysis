# Day 1: Database Setup and Data Understanding

**Goal:** Load the database and understand every table.

## Problem (what went wrong)
The manager sent 4 CSV files with no documentation and no data dictionary. It was unclear what each column meant or how the tables were connected.

## What happened
On day one, the analyst tried to calculate revenue without understanding the data and got a wrong number, because cancelled orders were also counted.

## Data Analyst / SQL Developer's Task
1. Create the tables from schema.sql and import the CSVs
2. Note the rows, columns and primary/foreign keys of each table
3. Check the order status values and the date range
4. Write the ER relationship in one line (customers -> orders -> order_items -> products)

## Deliverable
A small data dictionary (table, column, meaning)

## Files
- `queries.sql`: solutions to all questions for this day
- Question list: see the Day 1 section in `../../questions.md`
