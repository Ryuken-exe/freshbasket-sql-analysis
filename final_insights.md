# Final Insights and Recommendations (Day 10)

## State of the Business (numbers)
- Net revenue (Delivered, after discount): **Rs 2,531,966**
- Gross profit: **Rs 672,713** | Margin: **26.57%**
- Customers who reordered within 30 days of their first order: **58.66%** (customers: 358)

## Problem 1: Delivery in Bangalore
- Late orders (>45 min) in Bangalore: **42.06%**, versus only **1.34%** in other cities
- Average delivery time: Bangalore **44.5 min** vs others **30.1 min**
- Return rate of late orders **8.5%** vs on-time **2.33%**
- **Recommendation:** Add a new dark store / more delivery partners in Bangalore, and plan separate capacity for the 7-9 PM peak.

## Problem 2: Losses from Coupons
- Many WELCOME50 and FREEDEL orders went into a loss after discount (see Day 10, Q3)
- **Recommendation:** Set a minimum cart value on flat discounts (e.g. Rs 299+), or use percentage-based discounts with a cap.

## Problem 3: Low-Margin Categories
- Lowest margin: **Beverages (20.02%)**, highest: **Snacks (33.6%)**
- **Recommendation:** Review pricing in low-margin categories and promote high-margin categories (Snacks, Dairy).

## Data Quality
- Found duplicate customers, inconsistent city names and invalid quantities/outliers. Add validation at entry level (unique email, city dropdown, quantity > 0).
- Remove `Dummy Test Product` from the production catalog.

## Next Steps
1. Build a Power BI / Tableau dashboard from the `v_monthly_dashboard` view
2. Set up a weekly alert for delivery time
3. A/B test: coupon with minimum cart value vs without a minimum
