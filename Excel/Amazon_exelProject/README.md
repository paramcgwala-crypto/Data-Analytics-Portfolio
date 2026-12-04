# Amazon India Sales Dashboard (Excel)

An interactive, end-to-end Excel dashboard built on 1.29 lakh Amazon India sales orders (31 Mar - 29 Jun 2022). Data cleaning was done in Python (pandas); analysis and visualisation were built in Excel using PivotTables, PivotCharts and Slicers.

![Dashboard](dashboard.png)

## Business Questions Answered
- How much revenue did we actually earn after removing cancelled and returned orders?
- Which product categories, styles and sizes drive sales?
- Which states bring the most revenue?
- How are orders split across Delivered, Shipped, Pending, Returned and Cancelled?
- Is daily revenue growing or falling?

## Key Metrics (full dataset)
| Metric | Value |
|---|---|
| Net Sales | Rs 7,02,85,702 (about Rs 7.03 crore) |
| Total Orders (unique, excluding cancelled/returned) | 1,01,196 |
| Units Sold | 1,08,855 |
| Average Order Value | Rs 694.55 |

## Key Insights
1. **Two categories carry the business.** Set (Rs 3.50 cr, ~50%) and Kurta (Rs 1.90 cr, ~27%) together make up about 77% of net sales. Western Dress adds another ~14%.
2. **Maharashtra is the top state** (Rs 1.21 cr), followed by Karnataka (Rs 95 lakh) and Telangana (Rs 62 lakh).
3. **Mid-range sizes sell most.** M, L and XL are the top three sizes (about 19k, 18.7k and 17.7k units). Sizes 4XL to 6XL and Free size are under 700 units each.
4. **Order status:** 61% of order lines are Shipped, 22% Delivered, 14% Cancelled and about 2% Returned. Roughly one in seven order lines never turned into revenue.
5. **Sales are trending down month over month.** April ~Rs 2.57 cr, May ~Rs 2.35 cr, June ~Rs 2.11 cr (data till 29 June).
6. **Amazon-fulfilled orders drive ~72% of net sales**, with Merchant (Easy Ship) at ~28%.

## Tools Used
- **Python (pandas, Google Colab):** data cleaning
- **Excel:** Tables, calculated columns, PivotTables, PivotCharts, Slicers, Data Model (Distinct Count), GETPIVOTDATA, KPI cards

## Data Cleaning Steps (Python)
1. Dropped 6 columns that added no information: `index`, `ASIN`, `currency` (all INR), `ship-country` (all IN), `fulfilled-by` (duplicate of Fulfilment) and an empty unnamed column.
2. Converted the text date (`04-30-22`) into a real date.
3. Filled missing `Amount` (7,795 blanks, mostly cancelled orders) with 0.
4. Standardised state names (spelling variants, abbreviations and casing, for example `PB` to `Punjab`, `Orissa` to `Odisha`, `New Delhi` to `Delhi`). Missing states set to `Unknown`.
5. Grouped 13 raw order statuses into 5: Delivered, Shipped, Pending, Returned, Cancelled.
6. Created `Customer Type` (B2B / B2C) and `Promo Used` (Yes / No) columns.

## Metric Definitions
- **Net Amount / Net Sales:** order amount excluding Cancelled and Returned lines (calculated column in Excel).
- **Total Orders:** distinct Order IDs after excluding Cancelled and Returned lines (Data Model Distinct Count).
- **Average Order Value:** Net Sales divided by Total Orders.

## How to Use the Dashboard
Open `Amazon_Sales_Dashboard.xlsx` and go to the **Dashboard** sheet. Use the slicers (Category, Fulfilment, Customer Type) on the left. Every chart and KPI card updates together.

## Limitations
- The dataset has **no cost or profit column**, so profit and margin were not calculated. Average Order Value is used as the KPI instead.
- Data covers only 31 Mar to 29 Jun 2022, and March has just one day, so daily trend is used instead of monthly comparison.
- Amount is in INR; the dataset does not state whether tax is included.

## Dataset
Amazon Sale Report (add the link to your Kaggle dataset source here).

## Files
| File | Purpose |
|---|---|
| `Amazon_Sales_Dashboard.xlsx` | Final Excel workbook with the dashboard |
| `cleaning_notebook.ipynb` | Python data cleaning notebook |
| `dashboard.png` | Dashboard screenshot |
