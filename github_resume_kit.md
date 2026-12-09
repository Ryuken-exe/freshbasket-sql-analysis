# GitHub + Resume Kit: FreshBasket SQL Project

## 1. Repository
**Repo name:** `freshbasket-sql-analysis`
(alternatives: `sql-business-analysis-freshbasket`, `quick-commerce-sql-project`)

**Short description (About section):**
10-day SQL data analysis project on an online grocery startup: data cleaning, KPIs, window functions, cohort retention, delivery ops, coupon ROI and RFM segmentation.

**Topics (tags):**
`sql` `sqlite` `data-analysis` `data-analyst` `business-analytics` `window-functions` `cohort-analysis` `rfm-analysis` `data-cleaning` `portfolio-project`

**Visibility:** Public | **License:** MIT | **Add:** README.md (already included)

## 2. Upload and Single Final Commit
Extract the zip, then put all the files inside `FreshBasket_SQL_Project` into the repo with **one final commit**.

```bash
cd FreshBasket_SQL_Project
git init
git branch -M main
git remote add origin https://github.com/<your-username>/freshbasket-sql-analysis.git

git add .
git commit -m "feat: FreshBasket 10-day SQL analysis project (schema, data, 50 queries, insights and docs)"

git push -u origin main
```

## 3. Resume Points (pick 2-3 lines)
**Project title:** FreshBasket: SQL Business Analysis (SQL, SQLite)

- Analysed a 4-table relational database (~2,000 orders, 400 customers, 50+ products) using SQL (JOINs, CTEs, window functions) and wrote 50 queries across 10 analysis modules.
- Cleaned messy data (duplicate customers, inconsistent city names, invalid quantities, delivery-time outliers) and built reusable SQL views for downstream analysis.
- Calculated core KPIs: net revenue, AOV, gross margin (26.6%) and monthly trends; found category margins ranging from ~20% (Beverages) to ~34% (Snacks).
- Identified a delivery bottleneck: 42% of Bangalore orders were late vs 1.3% elsewhere, and late orders had a ~3.6x higher return rate (8.5% vs 2.3%).
- Performed cohort retention (58.7% 30-day repeat rate), churn detection, RFM segmentation (NTILE) and coupon profitability analysis to recommend minimum-cart-value discounts.
- Built a reusable dashboard view (`v_monthly_dashboard`) and a business-language insights report with recommendations.

**One-line version:** Built a 10-module SQL analysis on a grocery delivery dataset covering cleaning, KPIs, cohort retention, RFM and delivery ops, surfacing a 42% late-delivery issue in one city.

## 4. LinkedIn Post (copy-paste)
Just finished a 10-day SQL project: FreshBasket, an online grocery startup analysis.

What I covered: data cleaning, KPIs, window functions, cohort retention, RFM and coupon ROI.
Biggest finding: 42% of Bangalore orders were late vs ~1% in other cities, and late orders had a much higher return rate.

50 queries + full documentation on GitHub: <repo link>
#SQL #DataAnalytics #DataAnalyst #Portfolio

## 5. Interview Talking Points
- Why views? So the cleaning logic lives in one place and every query reuses it.
- Why exclude cancelled/returned orders from revenue? That revenue was never realized.
- How did you build the retention matrix? The difference between signup month and order month, with COUNT DISTINCT customers.
- Limitation: the dataset is synthetic (generated for learning).

> **Honesty note:** It is better to write "synthetic dataset" in the README/resume. If the interviewer asks, say it straight; it builds trust.
