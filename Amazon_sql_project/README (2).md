# 🛒 Amazon India Sales Analysis (SQL End-to-End Project)

Amazon India ke sales data ka end-to-end SQL analysis: data understanding se lekar data cleaning, business analysis, advanced SQL aur final business summary tak.

| | |
|---|---|
| **Role** | Fresher Data Analyst |
| **Database** | SQLite |
| **Tool** | DBeaver |
| **Dataset** | `Amazon_Sale_Report` (~128,975 rows) |
| **SQL File** | `END-To-END-Project-of-Amazon.sql` |
| **Total Queries** | 48 |

---

## 🎯 Objective

Amazon sales data ko SQL se analyze karke ye samajhna:

- Total revenue, orders aur units sold
- Kaun si category aur state sabse zyada revenue la rahi hai
- Cancellation aur return ki problem kitni badi hai
- Monthly trends, fulfilment performance aur customer type (B2B vs B2C)
- Inventory aur marketing ke liye actionable recommendations

---

## 🗂️ Project Flow

| Part | Topic | Queries | Key Concepts |
|------|-------|---------|--------------|
| 1 | Data Understanding | Q1 – Q8 | `SELECT`, `COUNT`, `DISTINCT`, `LIMIT`, `GROUP BY`, `ORDER BY` |
| 2 | Data Quality Check | Q9 – Q13 | `IS NULL`, `CASE WHEN`, `WHERE`, `HAVING`, `TRIM`, `UPPER` |
| 3 | Data Cleaning | Q14 – Q19 | `CREATE TABLE AS`, CTE, `ROW_NUMBER`, `COALESCE`, `SUBSTR`, `CAST` |
| 4 | Indexes & Views | Q20 – Q25 | `CREATE INDEX`, `CREATE VIEW`, `DROP VIEW` |
| 5 | Business Analysis | Q26 – Q38 | `SUM`, `AVG`, `COUNT`, conditional aggregation |
| 6 | Advanced SQL | Q39 – Q47 | CTE, Subquery, `RANK`, `LAG`, running total, moving average |
| 7 | Final Business Summary | Q48 | Final KPIs for management |

---

## 🧹 Data Cleaning Highlights

Original table `Amazon_Sale_Report` ko touch nahi kiya gaya. Cleaned data ek alag table **`sales_clean`** mein banaya gaya:

- **Duplicates removed**: `ROW_NUMBER()` se `Order ID + SKU + Date + Status + Qty + Amount` ke duplicate combinations hataye.
- **Date format fix**: `MM-DD-YY` → `YYYY-MM-DD`, aur alag `order_month` column (`YYYY-MM`).
- **Status grouping**: Multiple statuses ko 6 groups mein convert kiya: `Delivered`, `Cancelled`, `Returned`, `Lost/Damaged`, `Pending`, `In Transit`.
- **State standardization**: `RJ`, `RAJSHTHAN` → `RAJASTHAN`; `ORISSA` → `ODISHA`; `NEW DELHI` → `DELHI`; `PONDICHERRY` → `PUDUCHERRY`, etc.
- **Category fix**: lowercase `kurta` → `Kurta`.
- **Missing values**: NULL `Amount` ko `0` se replace kiya (`COALESCE`).
- **Text cleanup**: City/State par `TRIM` + `UPPER`.
- **Customer type**: `B2B` flag ko `B2B` / `B2C` label mein convert kiya.
- **Column renaming**: Simple snake_case names (`order_id`, `ship_service_level`, `pin_code`, ...).

### Views & Indexes

- **View `vw_valid_sales`**: sirf `Delivered`, `In Transit` aur `Pending` records (Cancelled, Returned, Lost/Damaged exclude).
- **Indexes** on `order_date`, `state`, `category`, `status_group` for faster queries.

---

## 📊 Business Questions Covered

**Business Analysis (Part 5)**
- Overall KPIs (orders, units, revenue)
- Order status percentage distribution
- Category-wise revenue, cancellation aur return %
- Monthly revenue trend
- Top 10 states aur top 10 cities by revenue
- Amazon vs Merchant fulfilment comparison
- B2B vs B2C revenue
- Expedited vs Standard shipping
- Popular product sizes
- Day-of-week order pattern
- Price range wise sales

**Advanced SQL (Part 6)**
- Month-over-month revenue growth (`LAG`)
- Daily running total (window function)
- Top category per state (`ROW_NUMBER` / CTE)
- Top 3 products per category
- Average items per order (subquery)
- Category-wise monthly comparison (conditional aggregation)
- Monthly cancellation trend
- Product revenue ranking (`RANK`)
- 7-day moving average

**Final Summary (Part 7)**
- Total orders, revenue, units
- Top category aur top state
- Overall cancellation rate aur return rate

---

## 🛠️ SQL Concepts Used

`SELECT` · `WHERE` · `GROUP BY` · `HAVING` · `ORDER BY` · `LIMIT` · `DISTINCT` · `CASE WHEN` · `COALESCE` · `SUBSTR` · `CAST` · `TRIM` / `UPPER` · `CTE (WITH)` · `Subqueries` · `ROW_NUMBER()` · `RANK()` · `LAG()` · `AVG() OVER()` · `Running Total` · `Moving Average` · `Indexes` · `Views`

---

## 🚀 How to Run

1. **DBeaver** mein ek SQLite database banao (ya open karo).
2. `Amazon_Sale_Report` CSV ko table ke roop mein import karo (table name exactly `Amazon_Sale_Report` hona chahiye).
3. `END-To-End-Project-of-Amazon.sql` file DBeaver mein open karo.
4. Script ko **upar se neeche order mein** run karo (kyunki `sales_clean` table aur `vw_valid_sales` view aage ki queries ke liye zaroori hain).
   - Single query run: `Ctrl + Enter`
   - Poora script run: `Alt + X`

> ⚠️ **Note:** `PRAGMA table_info(...)` aur `SUM(status_group = 'Cancelled')` jaisi syntax SQLite-specific hain. MySQL / PostgreSQL / SQL Server par thode changes karne padenge.

---

## 📁 Repository Structure

```
.
├── END-To-End-Project-of-Amazon.sql   # Complete SQL analysis (48 queries)
└── README.md                          # Project documentation
```

---

## 💡 Key Takeaways

- Zyada records ka matlab zyada revenue nahi hota, isliye record count aur revenue dono alag dekhne chahiye.
- Raw data ko directly use karne ke bajay hamesha alag `clean` table banao.
- Cancelled / Returned orders ko revenue analysis se exclude karna zaroori hai (`vw_valid_sales`).
- State aur category standardization ke bina grouping galat results deti hai.
- Window functions (`LAG`, `RANK`, `ROW_NUMBER`) trend aur ranking analysis ke liye bahut powerful hain.

---

## 🙋 Author

**[Apna Naam]**
Fresher Data Analyst | SQL · Data Analysis

📧 your.email@example.com
🔗 [LinkedIn](https://linkedin.com/in/your-profile) · [GitHub](https://github.com/your-username)

---

⭐ Agar project pasand aaya ho toh repo ko star kar dena!
