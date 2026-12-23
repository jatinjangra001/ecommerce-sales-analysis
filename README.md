# E-commerce Sales Analysis

## Problem
A UK online gift retailer needs to know where revenue comes from, which products and countries drive sales, how order value moves by month, and how concentrated revenue is among repeat customers.

## Data source
Real public data: Online Retail dataset, UCI Machine Learning Repository. Creator: Daqing Chen (2015). Source page: https://archive.ics.uci.edu/dataset/352/online+retail . Direct CSV used: https://archive.ics.uci.edu/static/public/352/data.csv . Licence: Creative Commons Attribution 4.0 International (CC BY 4.0), https://creativecommons.org/licenses/by/4.0/ . Attribution: Chen, D. (2015). Online Retail [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33

## Tools
Python (pandas, matplotlib, openpyxl), SQL, Excel.

## Method
Loaded 541,909 raw transaction lines. Removed cancellations (invoice numbers starting with C, 9,288 lines), non-positive quantity or price, and invalid dates. Clean data: 530,104 lines, 1 Dec 2010 to 9 Dec 2011. Revenue equals Quantity multiplied by UnitPrice, in GBP.

## Key findings (computed from the data)
- Total revenue: GBP 10,666,685 across 19,960 orders, 4,338 identified customers, 38 countries, 5,588,376 units.
- Average order value: GBP 534.40. This is high because many customers are wholesalers.
- United Kingdom drives 84.6 percent of revenue, so growth outside the UK is the biggest expansion lever.
- Best month: November 2011 with GBP 1,509,496, showing strong pre-Christmas seasonality.
- Top product line by revenue is DOTCOM POSTAGE at GBP 206,249, a postage charge, not merchandise. Top merchandise item: REGENCY CAKESTAND 3 TIER at GBP 174,485 across 1,988 orders.
- 65.6 percent of identified customers ordered more than once. Top 10 customers contribute 17.3 percent of identified-customer revenue, a concentration risk.
- 24.9 percent of clean lines have no CustomerID, limiting customer-level analysis.

## Files
- data/monthly_summary.csv, data/country_summary.csv, data/top_products.csv, data/customer_summary_top100.csv
- charts/monthly_revenue.png, charts/top_countries.png
- ecommerce_sales_dashboard.xlsx (KPI, monthly, country and product sheets with charts)
- queries.sql (10 business questions)
- kpis.json
Raw data is not committed because of size. Download it from the UCI link above into data/online_retail_uci.csv.

## How to run
1. Download the CSV from the UCI direct link into data/online_retail_uci.csv.
2. Install pandas, matplotlib, openpyxl.
3. Run the shared build script from the parent projects folder: python build_projects.py
