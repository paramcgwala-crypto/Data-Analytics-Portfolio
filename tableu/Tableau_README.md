# Sales Performance Dashboard (Tableau)

🔗 **[View the live dashboard on Tableau Public](https://public.tableau.com/app/profile/parmeet.singh2235/viz/SalesDatadashboardintableu/SalesDashboard)**

![Sales Dashboard](dashboard.png)

## Problem

How are sales spread across time, product category, region and products, and where should a business focus?

## Data

Sales order data for 2025: **600 orders** from **257 customers**, with order date, region, category, product, payment mode and sales amount.

## What I built

- **KPI cards:** Total orders, total customers, average order value (₹66,708)
- **Monthly sales:** line chart showing the trend across the year
- **Category sales:** bar chart (Accessories, Electronics, Furniture)
- **Region sales:** share of sales by region
- **Top products:** product-wise sales table
- **Filters:** year, region, category, payment mode and a total-sales range

## Process

1. Loaded the data into Tableau and checked it for blanks and duplicate names (for example the same product written with different spacing).
2. Cleaned the fields so every product and region appears only once.
3. Built each view as a separate worksheet, then combined them in one dashboard.
4. Added filters so a viewer can slice by region, category and payment mode.
5. Published to Tableau Public.

## Insights

1. **Electronics drives most of the sales**, about 80% of the total. Furniture is second and Accessories is very small.
2. **Sales are seasonal:** high in January and again from September to November, and lower from February to July.
3. **Laptops are the top product** by sales (about ₹1.28 crore), ahead of every other product.
4. Average order value is high (₹66,708) because most revenue comes from high-priced electronics.

## Recommendation

- Keep stock of electronics (especially laptops) high before the festive months (Sep-Nov) and January.
- Run offers or bundles in Feb-Jul to lift the slow months, for example accessories with laptops.
- Grow Accessories and Furniture, since sales depend too much on one category.

## Limitations

- Data covers one year (2025), so a yearly trend cannot be checked.
- Insights come from sales amounts only. Profit and returns are not in the data.

## Files

- `Sales_Dashboard.twbx`: packaged Tableau workbook (opens with the data)
- `dashboard.png`: dashboard screenshot
