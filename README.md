# 🛒 FreshBasket: SQL Business Analysis

![SQL](https://img.shields.io/badge/SQL-SQLite-003B57?logo=sqlite&logoColor=white)
![Queries](https://img.shields.io/badge/queries-50-blue)
![Modules](https://img.shields.io/badge/modules-10-green)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

A 10-day SQL project that analyzes an online grocery delivery startup: dirty data, real business problems, 50 solved queries and a CEO-ready recommendation report.

> **Note:** The dataset is synthetic, generated for learning purposes.

## 📌 Business Problem

**FreshBasket** delivers groceries in 30 minutes across Mumbai, Pune, Bangalore, Delhi and Hyderabad. Between Jan and Jun 2026 orders grew, but profit stayed below expectations. Management wanted to know:

1. Why is revenue growing but profit is not?
2. Why are customers not coming back?
3. Why are complaints (late delivery, cancellations) increasing?

## 🔑 Key Findings

| Area | Finding |
|---|---|
| **Profitability** | Net revenue **Rs 2,531,966**, gross profit **Rs 672,713**, margin **26.57%** |
| **Delivery** | **42.06%** of Bangalore orders were late (>45 min) vs **1.34%** in other cities |
| **Returns** | Late orders had a **8.5%** return rate vs **2.33%** for on-time orders (~3.6x higher) |
| **Retention** | **58.66%** of customers reordered within 30 days of their first order |
| **Coupons** | Flat-discount coupons (WELCOME50, FREEDEL) pushed many small-cart orders into a loss |
| **Categories** | Margins range from **20.02%** (Beverages) to **33.6%** (Snacks) |

**Recommendations:** add delivery capacity in Bangalore (especially 7-9 PM), set a minimum cart value on flat coupons, and promote high-margin categories. Full details in [`final_insights.md`](final_insights.md).

## 🗂️ Database

Four tables: `customers 1-N orders 1-N order_items N-1 products`

| Table | Description |
|---|---|
| `customers` | Customer details, city, signup date, acquisition channel |
| `products` | Product name, category, price, cost |
| `orders` | Status, coupon, discount, payment method, delivery time |
| `order_items` | Products and quantities within each order |

The data is intentionally dirty: duplicate customers, inconsistent city spellings, NULLs, invalid quantities and delivery-time outliers. Cleaning is done with reusable SQL views.

## 📅 10-Day Plan

| Day | Topic | Highlights |
|---|---|---|
| 1 | Database Setup and Data Understanding | Row counts, date range, status values |
| 2 | Data Cleaning | Dedup, city standardization, clean views |
| 3 | Business KPIs | Net revenue, AOV, gross margin, monthly trend |
| 4 | Customer Analysis | Top customers, one-time vs repeat, channel revenue |
| 5 | Product and Category Analysis | Revenue share, margins, dead stock, return rate |
| 6 | Window Functions and Advanced SQL | RANK, LAG, running totals, CTEs |
| 7 | Cohort and Retention Analysis | Retention matrix, 30-day repeat rate, churn |
| 8 | Delivery and Operations Problem | Late % by city and hour, cancellations |
| 9 | Coupon, Marketing and RFM Analysis | Coupon ROI, channel value, NTILE-based RFM |
| 10 | Final Insights and Dashboard | Executive summary, loss orders, `v_monthly_dashboard` |

## 📁 Repository Structure

```
FreshBasket_SQL_Project/
├── README.md
├── 01_problem_statement.md   # company, problem, analyst's role
├── questions.md              # all 50 questions with difficulty levels
├── final_insights.md         # findings and recommendations
├── github_resume_kit.md      # resume points and LinkedIn post
├── database/
│   ├── schema.sql            # table definitions
│   ├── freshbasket.db        # ready-to-use SQLite database
│   └── data/*.csv            # raw data files
└── days/
    ├── day01_.../            # README.md + queries.sql
    └── ... day10_...
```

## 🚀 Getting Started

1. Clone the repo:
   ```bash
   git clone https://github.com/<your-username>/freshbasket-sql-analysis.git
   cd freshbasket-sql-analysis
   ```
2. Open the database:
   ```bash
   sqlite3 database/freshbasket.db
   ```
   (or open it in DB Browser for SQLite / the VS Code SQLite extension)
3. Read [`01_problem_statement.md`](01_problem_statement.md).
4. Try each day's questions from [`questions.md`](questions.md), then compare with `days/dayXX_*/queries.sql`.
5. **Run the Day 2 views first**, since later days depend on them.

## 🧠 SQL Skills Demonstrated

- JOINs, GROUP BY, HAVING, CASE, subqueries
- CTEs and views
- Window functions: `RANK`, `ROW_NUMBER`, `LAG`, `NTILE`, running totals
- Cohort and retention analysis
- RFM segmentation
- Data cleaning and outlier handling
- KPI design and business storytelling

## ⚠️ Limitations

- The dataset is synthetic, so findings illustrate the analysis approach rather than a real company.
- Queries are written for SQLite; MySQL/PostgreSQL need minor syntax changes (e.g. `strftime`, `julianday`).

## 🔮 Next Steps

- Build a Power BI / Tableau dashboard on top of `v_monthly_dashboard`
- Set up a weekly delivery-time alert
- A/B test coupons with vs without a minimum cart value

## 📄 License

MIT
