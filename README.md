# Retail Sales & Profitability Analysis

End-to-end analysis of Superstore retail data using Python, SQL, and Power BI
to identify what's driving — and eroding — profitability.

## Business Question
Where is discounting hurting profit margin, and which regions/categories
should we invest in vs. pull back on?

## Tools
Python (pandas) · SQL (SQLite) · Power BI

## Process
1. **Data Cleaning (Python)** — loaded 9,994 orders, verified zero duplicates
   and zero missing values in key fields, converted date columns, engineered
   Profit Margin and Shipping Days features.
2. **Analysis (SQL)** — grouped and aggregated sales/profit by category,
   sub-category, region, and discount tier to trace the source of margin loss.
   See `sql_queries.sql` for all queries.
3. **Dashboard (Power BI)** — interactive dashboard with KPI cards, a monthly
   trend line, a discount-vs-margin matrix, a sub-category profit chart, and
   a sales-by-state map. See `superstore_dashboard.pbix`.

## Key Findings
- **Furniture generated $741,999 in sales — nearly matching Office Supplies'
  $719,047 — but converted only 2.49% to profit, vs. 17%+ margins in the
  other two categories.**
- **Discount is the root cause**: profit margin averages 34% with no
  discount, drops to -16.7% at 20-40% discount, and falls to -108.9% above
  40% discount. The tipping point into unprofitability is ~20% discount.
- **Tables is the single biggest problem sub-category**: -$17,725 lost on
  $206,965 in sales, driven by a 26% average discount rate. Bookcases is
  also net-negative (-$3,472 on $114,880 in sales).
- The same discount-margin pattern holds regionally: **Central** discounts
  hardest (24% avg) and has the weakest margin (7.92%), while **West**
  discounts least (11% avg) and has the strongest margin (14.94%).
- Sales are strongly seasonal, peaking every Nov-Dec (holiday season, Nov
  2017 peak: $118,447) and dipping every Jan-Feb.
- Top customer by revenue is Sean Miller ($25,043 across just 5 orders —
  a high-value, low-frequency profile).

## Recommendation
Cap discounts on Tables and Bookcases at 15-20%, and review discounting
policy in the Central region, where margin erosion mirrors the pattern
seen in the Furniture category.

## Repo Structure


analysis/
├── superstore_data.csv # raw dataset
├── superstore_clean.csv # cleaned dataset (Python/pandas)
├── superstore.db # SQLite database
├── sql_queries.sql # all SQL analysis queries
├── superstore_dashboard.pbix # Power BI dashboard
├── images/
│ └── dashboard_overview.png
└── README.md