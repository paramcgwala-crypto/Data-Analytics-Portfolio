# Amazon India Sales Analysis (Tableau)

A Tableau Public workbook built on Amazon India sales data. The project focuses on three core Tableau skills: **table calculations**, **LOD expressions** and **parameters**, combined into one interactive dashboard.

> **Tool:** Tableau Public
> **Data:** 128,975 order lines, 20 columns, 31 Mar 2022 to 29 Jun 2022
> **Live dashboard:** *add your Tableau Public link here*

*(Add a dashboard screenshot here, for example `images/dashboard.png`)*

---

## What's Inside

The workbook has 7 worksheets and 1 dashboard.

| Worksheet | What it shows | Tableau concept |
|-----------|---------------|-----------------|
| **SKU Pareto** | Net sales per SKU (sorted) with a cumulative % line and an 80% reference line | Table calculation (`RUNNING_SUM`, `TOTAL`) |
| **SKU Tier (LOD)** | SKUs grouped into tiers A, B and C by their total net sales | LOD expression (`FIXED`) |
| **Sales by Category (Parameter)** | Category bar chart where the user switches the metric between Net Sales and Units Sold | Parameter + `CASE` calculation |
| **Cancellation Rate by Fulfilment** | Cancellation rate for Amazon vs Merchant fulfilment | Ratio calculated field |
| **Net Sales by State** | Filled map of India coloured by net sales | Geographic role, filled map |
| **Monthly Trend** | Monthly net sales, April to June | Date filter |
| **Top 10 Cities** | Cities with the highest net sales | Top N filter |

The dashboard combines these sheets on one page. The map can be used as a filter for the other charts.

---

## Calculated Fields

Net Sales and Units Sold exclude orders with status **Cancelled** or **Returned**.

```
Net Sales
IF [Status Group] != "Cancelled" AND [Status Group] != "Returned"
THEN [Amount] END

Units Sold
IF [Status Group] != "Cancelled" AND [Status Group] != "Returned"
THEN [Qty] END

Cancellation Rate
SUM(IF [Status Group] = "Cancelled" THEN 1 ELSE 0 END) / COUNT([Order ID])

Cumulative %   (table calculation)
RUNNING_SUM(SUM([Net Sales])) / TOTAL(SUM([Net Sales]))

SKU Net Sales   (LOD)
{ FIXED [SKU] : SUM([Net Sales]) }

SKU Tier
IF [SKU Net Sales] >= 100000 THEN "A: 100K+"
ELSEIF [SKU Net Sales] >= 20000 THEN "B: 20K-100K"
ELSE "C: under 20K"
END

Selected Metric   (uses the Metric Selector parameter)
CASE [Metric Selector]
WHEN "Net Sales" THEN SUM([Net Sales])
WHEN "Units Sold" THEN SUM([Units Sold])
END
```

**Parameter:** `Metric Selector` (string list: Net Sales, Units Sold).

---

## Key Findings

- **Net sales:** about ₹70.29M and **108,855 units sold**. The overall **cancellation rate is 14.2%**.
- **Pareto:** out of 7,107 SKUs with sales, about **1,969 SKUs (27.7%) generate 80% of net sales**.
- **SKU tiers:** only 59 SKUs have ₹100K or more in sales, yet they bring in about 15% of net sales. A very long tail of low-selling SKUs makes up the rest.
- **Category:** Set (about ₹35M) and Kurta (about ₹19M) lead net sales. By units, Kurta and Set are almost equal, so Kurta earns less per unit.
- **Fulfilment:** Merchant-fulfilled orders are cancelled more often (about 17.5%) than Amazon-fulfilled orders (about 12.8%).
- **Geography:** Maharashtra leads state sales (about ₹12.1M). Bengaluru (about ₹6.6M), Hyderabad (about ₹5.0M) and Mumbai (about ₹3.9M) are the top cities.
- **Trend:** net sales declined each month, from about ₹25.7M in April to about ₹23.5M in May and ₹21.1M in June.

---

## Data Notes and Limitations

- The data covers about **3 months** only. 31 March 2022 has just one day of data, so it is excluded from the monthly trend.
- 88 SKUs have no net sales because all of their orders were cancelled or returned. They appear as nulls in the Pareto chart.
- Rows with `ship-state` values such as "Unknown" cannot be placed on the map and show as unknown marks.
- The `Promo Used` column is not used for conclusions because its relationship with cancellations looks unusually extreme and may come from how the dataset was prepared.

---

## How to Use

1. Open the Tableau Public link above, or open the `.twbx` file in Tableau Public or Tableau Desktop.
2. Use the **Metric Selector** dropdown to switch the category chart between Net Sales and Units Sold.
3. Hover over any chart for tooltips.

---

## Skills Demonstrated

- Table calculations (running total, percent of total) for Pareto analysis
- LOD expressions (`FIXED`) to bucket SKUs by their own total
- Parameters driving a calculated field
- Top N filters, date filters, maps and dashboard layout
- Reconciling numbers against another tool (the same dataset in Power BI) and documenting data limitations

---

## Author

**Your Name**
LinkedIn: *add link* | GitHub: *add link*
