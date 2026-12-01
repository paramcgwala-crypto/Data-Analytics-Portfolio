# Online Retail – End-to-End Excel Sales Dashboard

An end-to-end analytics project: raw transactional data → cleaning in Python → pivot-based analysis and dashboard in Excel (Data Model + PivotCharts).

![Dashboard](dashboard.png)

> Built as a hands-on practice project to learn the full workflow from messy data to a finished dashboard.

---

## Dataset

- **Source:** UCI Machine Learning Repository – *Online Retail* dataset (UK-based online gift store)
- **Size:** 541,909 rows × 8 columns
- **Period:** 1 Dec 2010 – 9 Dec 2011
- **Columns:** InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country

The raw file is not included in this repo. Download it from UCI and save it as `Online Retail.xlsx` next to the notebook to reproduce the cleaning.

---

## Tools

| Stage | Tool |
|---|---|
| Cleaning | Python (pandas), Google Colab |
| Analysis | Excel PivotTables on the **Data Model** (Distinct Count) |
| Visualisation | Excel PivotCharts, dashboard layout |

---

## Data Cleaning (`online_retail_xlsx.ipynb`)

| Issue found | Decision |
|---|---|
| 5,268 exact duplicate rows | Removed |
| ~25% rows with blank `CustomerID` | **Kept** and labelled `Guest` (they are real sales; only excluded from customer-level analysis) |
| Cancelled invoices (InvoiceNo starts with `C`) | Separated into a returns file instead of deleting |
| `Quantity ≤ 0` or `UnitPrice ≤ 0` | Removed from sales (adjustments / free items) |
| Non-product StockCodes (POST, DOT, M, BANK CHARGES, AMAZONFEE, CRUK, etc.) | Removed (postage, fees, manual entries) |
| Extreme outliers (quantity > 10,000) | Removed |
| Missing context columns | Added `Revenue`, `Year`, `Month`, `MonthName`, `YearMonth`, `Weekday`, `Hour`, `Date`, `CustomerType` |

**Result:** ~522.5K clean sales rows. Revenue basis is **gross** (returns are not netted off).

> **Dec 2011 is excluded from trend and summary views** because the data ends on 9 Dec (partial month).

---

## Dashboard Contents

1. **Monthly Revenue Trend** (with trendline)
2. **Top 10 Products** by revenue
3. **Top 10 Countries** by revenue (excluding the UK, which dominates)
4. **Revenue by Day of Week**
5. **Revenue by Hour of Day**
6. **Registered vs Guest** revenue split

Supporting KPI pivot (Customers, Orders, Units Sold, Revenue) built with Distinct Count on the Data Model.

---

## Key Insights (Dec 2010 – Nov 2011)

- **Total revenue ≈ £9.56M** from **18,956 orders** and **4,292 registered customers**; average order value ≈ **£504**.
- **Strong seasonality:** revenue climbs sharply from September and peaks in **November 2011 (~£1.45M)**.
- **UK drives ~84% of revenue.** Among export markets: Netherlands, Ireland (EIRE), Germany, France and Australia lead.
- **Thursday is the strongest day**, Sunday the weakest. No transactions are recorded on **Saturdays**.
- **Peak trading hours are 10 AM – 3 PM**, with the highest point around noon; sales fall sharply after 4 PM.
- **Guest checkouts (no CustomerID) contribute ~15% of revenue**, which cannot be tracked at customer level.

---

## Challenges & Learnings

| What went wrong | Cause | Lesson |
|---|---|---|
| **Distinct Count option missing** in pivot | Pivot was built from a normal range, not the Data Model | Build pivots from the **Data Model** when counting distinct orders/customers |
| **Slicer connected to only 3 pivots** | Other pivots were created without "Add to Data Model", so they had a different source | For interactive slicers, create **every** pivot from the same Data Model from the start |
| **`Formula1…Formula6` items appeared** in the weekday pivot | Dragging items to reorder inside a Data Model pivot | Don't manually reorder in Data Model pivots; use a helper sort column |
| A whole pivot got pasted on the dashboard | Copied the table instead of the chart | Copy only the **chart** onto the dashboard |
| Sharp drop at the end of the trend line | Dec 2011 has only 9 days of data | Filter or flag partial periods |
| Layout broke after inserting columns | Charts don't move with cell insertions | Fix the layout structure before placing charts |

---

## Known Limitations / Next Steps

- Slicers (CustomerType, Country) are connected only to Data Model pivots, so they do not filter every chart. Fix: rebuild the remaining pivots from the Data Model.
- KPI cards (Total Revenue, Orders, Customers, AOV) are not yet placed on the dashboard header.
- Return/cancellation analysis (return rate by product) is a possible extension using the separated returns data.
- RFM customer segmentation and cohort retention are natural next analyses.

---

## Files

```
├── README.md
├── dashboard.png                # dashboard screenshot
├── online_retail_xlsx.ipynb     # cleaning notebook
└── sales_clean.xlsb             # cleaned data + pivots + dashboard (Excel)
```
