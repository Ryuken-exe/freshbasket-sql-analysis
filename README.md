# FreshBasket: 10-Day SQL Data Analyst Project

A real-life style SQL project on an online grocery startup: dirty data, business problems, 50 questions and solutions.

## Structure
```
FreshBasket_SQL_Project/
├── README.md               <- this file
├── 01_problem_statement.md <- company, problem, analyst's role
├── questions.md            <- all 50 questions (day-wise, organized)
├── final_insights.md       <- Day 10 findings and recommendations
├── database/
│   ├── schema.sql          <- table definitions
│   ├── freshbasket.db      <- ready-to-use SQLite database
│   └── data/*.csv          <- raw CSV files
└── days/
    ├── day01_.../ README.md + queries.sql
    └── ... day10
```

## 10-Day Plan
| Day | Topic |
|---|---|
| 1 | Database Setup and Data Understanding |
| 2 | Data Cleaning |
| 3 | Business KPIs |
| 4 | Customer Analysis |
| 5 | Product and Category Analysis |
| 6 | Window Functions and Advanced SQL |
| 7 | Cohort and Retention Analysis |
| 8 | Delivery and Operations Problem |
| 9 | Coupon, Marketing and RFM Analysis |
| 10 | Final Insights and Dashboard |

## How to Start
1. Open `database/freshbasket.db` in DB Browser for SQLite (or run `sqlite3 database/freshbasket.db`)
2. Read `01_problem_statement.md`
3. Read each day's `days/dayXX/README.md` and try to solve the questions from `questions.md` yourself
4. Then compare with the solutions in `queries.sql`
5. **Create the Day 2 views first**, because later days depend on them

## Skills You Will Learn
JOINs, GROUP BY, CASE, CTE, window functions (RANK, LAG, NTILE), cohort/retention, RFM, data cleaning, KPI analysis
