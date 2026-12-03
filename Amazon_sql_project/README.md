# Amazon India Sales Analysis (SQL)

SQL analysis of 128,975 Amazon.in clothing sales records (31 March to 29 June 2022), done in **SQLite using DBeaver**.

**Data source:** [E-Commerce Sales Dataset (Kaggle)](https://www.kaggle.com/datasets/thedevastator/unlock-profits-with-e-commerce-sales-data), file `Amazon Sale Report.csv`. The CSV is not included in this repository.

## What I did
1. **Understood the data:** row count, unique orders, order status
2. **Checked quality:** missing values, duplicates, inconsistent state names
3. **Cleaned the data:** converted dates to `YYYY-MM-DD`, grouped order status into simple groups, fixed state spellings (for example `Orissa` to `ODISHA`, `Rajshthan` to `RAJASTHAN`), and replaced missing amounts with 0. A new `sales_clean` table was created and the original table was left untouched.
4. **Answered 20 business questions** using `GROUP BY`, `HAVING`, `CASE WHEN`, `COALESCE` and `LIKE`

**Sales definition:** only Delivered and Shipped orders count as revenue. Cancelled, Pending, Returned and Lost/Damaged orders are excluded.

## Key results
- Revenue of about **₹6.97 crore** from **100,350 orders** (107,915 units); average order value about ₹694
- **Set** (49.9%) and **kurta** (27.2%) together bring 77.1% of revenue
- **Maharashtra and Karnataka** contribute about 31% of revenue; Telangana, Uttar Pradesh and Tamil Nadu follow
- Monthly revenue fell from April (₹2.57 cr) to May (₹2.35 cr) and June (₹2.04 cr)
- **14.21%** of all records were cancelled
- Merchant-fulfilled records were cancelled more often than Amazon-fulfilled ones (**17.47% vs 12.79%**)
- Standard shipping had more cancellations than Expedited (**17.12% vs 12.89%**)
- Sizes **M, L and XL** sell the most units
- Almost all revenue comes from B2C customers (99,632 B2C orders vs 718 B2B orders)
- The ₹400-699 price range gives the highest revenue (₹2.52 cr)

## Suggestions
- Look into why Merchant-fulfilled and Standard-shipping orders get cancelled more often
- Keep Set and kurta well stocked, especially sizes M, L and XL
- Focus marketing on Maharashtra and Karnataka, the top two states

## Limitations
- Only about three months of data; March has just one day, and June ends on the 29th
- No cost data, so profit cannot be calculated
- "Shipped" does not confirm that the order was delivered
- 6 exact duplicate records were found but not removed (very small effect)
- City names are in mixed capital and small letters, so city-level analysis was left out
- The cancellation difference between Merchant and Amazon is an association, not proof of cause

## SQL concepts used
`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, `COUNT`, `SUM`, `ROUND`, `DISTINCT`, `CASE WHEN`, `COALESCE`, `LIKE`, `SUBSTR`

## How to run (DBeaver + SQLite)
1. Download `Amazon Sale Report.csv` from the Kaggle link above
2. In DBeaver, create a SQLite database, then right-click **Tables > Import Data** and import the CSV as a table named `Amazon_Sale_Report` (keep the column names the same as in the CSV)
3. Open `Amazon_Sales_20_Queries.sql` and run it from top to bottom. Query 8 creates the `sales_clean` table, which the analysis queries use.

## Files
- `Amazon_Sales_20_Queries.sql`: all 20 queries with Hinglish comments
- `README.md`: this file
