# Amazon India Sales Dashboard (Power BI)

An interactive 5-page Power BI dashboard built on Amazon India sales data. It covers overall performance, monthly trend, product mix, order cancellations, and geography.

> **Tools:** Power BI Desktop, DAX
> **Data:** 128,975 order lines, 20 columns, 31 Mar 2022 to 29 Jun 2022

---

## Dashboard Pages

| # | Page | What it answers |
|---|------|-----------------|
| 1 | **Executive Overview** | How is the business doing overall? KPIs, sales by category and ship-state |
| 2 | **Sales Trend** | Is the business growing or declining? Monthly trend, weekday pattern, MoM growth |
| 3 | **Product Analysis** | What sells? Top 10 SKUs, units by size, category share |
| 4 | **Cancellation Analysis** | Where are cancellations coming from? By fulfilment, by category, by status |
| 5 | **Geography & Customers** | Where do sales come from? Top cities, states, promo vs non-promo |

*(Add screenshots here, for example `images/01_executive_overview.png`)*

---

## Key Findings

- **Net sales are ₹70.29M** across about 101K orders, with an average order value of ₹694.55.
- **Sales declined from April to June.** June net sales were about 10.3% lower than May.
- **Weekday sales are fairly even.** Sunday is the strongest day and Thursday the weakest.
- **Set and Kurta drive the business.** Set is about 50% of net sales and Kurta about 27%.
- **M, L and XL are the best-selling sizes.** 4XL to 6XL and Free size sell very little.
- **Overall cancellation rate is 14.2%.** Merchant-fulfilled orders are cancelled more often (about 17.5%) than Amazon-fulfilled orders (about 12.8%).
- **Cancellation rates are similar across categories** (roughly 12% to 15%), which points to fulfilment rather than product type as the bigger factor.
- **Maharashtra is the top state** (about ₹12.1M), followed by Karnataka and Telangana. **Bengaluru is the top city.**
- **B2B orders are under 1% of sales.** Nearly all revenue is B2C.

---

## Data Notes and Limitations

- The data covers **only about 3 months** (April to June 2022). The single day of 31 March 2022 is excluded from trend charts, so the trend shows 3 data points.
- Some categories have very few orders (for example, Dupatta has only 3 orders), so no conclusions are drawn for them.
- In this dataset, orders with **Promo Used = Yes** show a very low cancellation rate compared with orders without a promo. The gap is unusually large, so it may be a property of how the data was prepared rather than a real business effect. It is shown in the dashboard but **not used for conclusions**.
- Some `ship-state` values such as "Unknown" are excluded from state visuals.

---

## Data Model and DAX

**Tables:** `Sales` (fact table) and `Calendar` (date table, created in DAX), connected on `Date` (one-to-many, single direction).

**Calendar table**

```DAX
Calendar =
ADDCOLUMNS(
    CALENDAR(DATE(2022,3,31), DATE(2022,6,29)),
    "Month", FORMAT([Date], "MMM-YY"),
    "Month No", YEAR([Date]) * 100 + MONTH([Date]),
    "Weekday", FORMAT([Date], "ddd"),
    "Weekday No", WEEKDAY([Date], 2),
    "Day Type", IF(WEEKDAY([Date], 2) >= 6, "Weekend", "Weekday")
)
```

`Month` is sorted by `Month No` and `Weekday` by `Weekday No`.

**Measures written for the trend, cancellation and geography pages**

```DAX
Prev Month Sales =
CALCULATE([Net Sales], DATEADD('Calendar'[Date], -1, MONTH))

MoM Growth % =
DIVIDE([Net Sales] - [Prev Month Sales], [Prev Month Sales])

Jun MoM Growth % =
CALCULATE([MoM Growth %], 'Calendar'[Month No] = 202206)

Avg Daily Sales =
DIVIDE([Net Sales], DISTINCTCOUNT('Calendar'[Date]))

Cancelled Orders =
CALCULATE(COUNTROWS(Sales), Sales[Status Group] = "Cancelled")

Order Lines =
COUNTROWS(Sales)
```

Other measures used: `Net Sales`, `Total Orders`, `Units Sold`, `Avg Order value`, `Cancellation Rate`.

---

## How to Use

1. Download `Amazon_Sales_Dashboard.pbix`.
2. Open it in **Power BI Desktop**.
3. Use the slicers on the left (Category, Size) to filter. Use **Clear all slicers** to reset.

---

## Skills Demonstrated

- Data modeling with a custom date table
- DAX measures: time intelligence (MoM), conditional measures, ratios
- Dashboard design: KPI cards, bar, column, line, donut and treemap visuals, Top N filters
- Data quality checks and honest reporting of limitations

---

## Author

**Your Name**
LinkedIn: *add link* | GitHub: *add link*
