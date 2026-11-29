# NEET Marks Analysis: SQL Part (MySQL)

SQL analysis of **23.3 lakh NEET candidate records** across 38 states/UTs. The data was cleaned in Python first, then loaded into MySQL for validation, KPIs and ranking analysis.

## Objective

Answer key questions about NEET marks using SQL:
- How are marks distributed across score bands?
- Which states, cities and centers have the highest average marks?
- Does a high number of candidates mean a high average score?

## Table

**Name:** `all_neet_marks`

| Column | Type | Description |
|---|---|---|
| state | VARCHAR | State/UT name |
| city | VARCHAR | City name |
| center_name | VARCHAR | Exam center name |
| center_num | VARCHAR | Center ID (text, never summed) |
| srlno | INT | Serial number |
| marks | INT | Candidate marks (-180 to 720) |

## What the SQL file covers

| Section | What it does | SQL concepts |
|---|---|---|
| Indexes | Speeds up state, city and center queries | `CREATE INDEX` |
| Validation | Row count, state count, null check, marks range | `COUNT`, `DISTINCT`, `MIN`, `MAX` |
| KPIs | Total candidates, average, median, % above 600 | `AVG`, `ROW_NUMBER`, window functions |
| Q1 | Candidates by marks band | `CASE WHEN`, `GROUP BY` |
| Q2 | State summary with rank | `DENSE_RANK` |
| Q3 | Top 10 cities (min 500 candidates) | `HAVING`, `ORDER BY`, `LIMIT` |
| Q4 | Top 10 centers (min 100 candidates) | `HAVING`, `ORDER BY`, `LIMIT` |
| Q5 | Candidate count rank vs average marks rank | `RANK`, subquery |
| Q6 | Top 3 centers per state | CTE, `ROW_NUMBER`, `PARTITION BY` |
| Q7 | States with most candidates above 600 | `SUM` with condition |
| View | Reusable state summary | `CREATE VIEW` |

## Design choices

- **Minimum candidate filters:** cities need more than 500 candidates and centers more than 100. Small groups give misleading averages.
- **Unique center:** a center is identified by state + city + center_num + center_name, because `center_num` alone can repeat across states.
- **Median:** MySQL has no `MEDIAN` function, so it is calculated with `ROW_NUMBER` and `COUNT` window functions.
- **center_num as text:** it is an ID, so it is stored as `VARCHAR`.

## Validation against Power BI

The KPI query results were compared with the Power BI dashboard:

| Metric | Value |
|---|---|
| Total candidates | 23,33,162 |
| Average marks | 217.2 |
| Median marks | 163 |
| % above 600 | 3.43% |
| Top state by average | Chandigarh (UT), 304.8 |

## Key Insights

- 23,33,162 candidates across 38 states/UTs.
- Average marks 217.2 vs median 163: the distribution is right-skewed.
- Only 3.43% of candidates scored above 600.
- Chandigarh (UT) ranks #1 by average marks, followed by Rajasthan and Haryana.
- Bihar has 1,36,193 candidates but ranks 25th by average marks.
- Top centers (100+ candidates) are dominated by Sikar (Rajasthan), a known coaching hub. The dataset has no coaching column, so this is an interpretation, not proof.
- Small states/UTs (e.g. Lakshadweep, 167 candidates) have averages that are less reliable.

## How to Run

1. Clean the raw data with the Python script (`python/clean_neet_marks.py`). It creates `neet_marks_clean.csv`.
2. Create the table `all_neet_marks` and load the clean CSV (`LOAD DATA LOCAL INFILE`).
3. Run `neet_analysis.sql` section by section and compare the KPI output with the table above.

CSV files are not included in this repository because of their size.

## File

- `neet_analysis.sql`: all queries with line-by-line comments

## Author

<Your Name> | <LinkedIn link> | <Email>
