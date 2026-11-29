# NEET Marks Analysis: End-to-End Project

An end-to-end data analysis project on **23.3 lakh NEET candidate records** across 38 states/UTs, built with **Python (pandas)** for cleaning and **Power BI (DAX)** for analysis and dashboards.

## Objective

Understand how NEET marks are distributed across states, cities and exam centers, and identify which regions and centers perform best.

## Tech Stack

| Tool | Used for |
|---|---|
| Python (pandas) | Data validation and cleaning |
| Power BI Desktop | Data modeling, dashboards |
| DAX | Measures, calculated columns, ranking |

## Dataset

- **Rows:** 23,33,162
- **Columns:** `state`, `city`, `center_name`, `center_num`, `srlno`, `marks`
- **Coverage:** 38 states/UTs (includes an `OUTSIDE-INDIA` category)
- **Source:** <add your source link here>
- No candidate names are present; all analysis is at aggregate level.

## Data Cleaning (Python)

Cleaning was kept minimal and every step was logged (rows before and after):

1. Renamed columns to simple names (`srlno`, `marks`).
2. Trimmed spaces in text columns (`state`, `city`, `center_name`).
3. Converted `marks` to numeric and counted invalid/null values.
4. Checked the valid NEET range (-180 to 720) and counted out-of-range rows.
5. Checked duplicates on (`state`, `center_num`, `srlno`).
6. Stored `center_num` as text, since it is an ID and should never be summed.

Result: the row count stayed at **23,33,162** and the state count at **38**, so the raw data was already clean.

Script: `python/clean_neet_marks.py`

## Data Model and DAX

Calculated column:
- `Marks Band`: Negative, 0-200, 201-400, 401-600, 601-720
- `Center Key`: state + city + center_num (a unique center ID, since `center_num` can repeat across states)

Measures:
- `Total Candidates`, `Avg Marks`, `Median Marks`, `Max Marks`, `Min Marks`
- `Candidates Above 600`, `% Above 600`, `Candidates Above 700`
- `Total Centers`, `Total Cities`
- `State Rank` (RANKX on Avg Marks)

## Dashboard (5 pages)

| Page | What it shows |
|---|---|
| 1. Overview | KPI cards, candidates by marks band, state-wise average marks |
| 2. State Analysis | State slicer, state summary table with rank, top cities by average marks |
| 3. Map View | Filled map of India shaded by average marks |
| 4. Center Leaderboard | Centers ranked by average marks (minimum 100 candidates) |
| 5. Insights | Key findings |

### Screenshots

![Overview](screenshots/01_overview.png)
![State Analysis](screenshots/02_state_analysis.png)
![Map View](screenshots/03_map_view.png)
![Center Leaderboard](screenshots/04_center_leaderboard.png)
![Insights](screenshots/05_insights.png)

## Key Insights

- **23.3 lakh candidates** across 38 states/UTs.
- **Average marks 217.2 vs median 163**: the distribution is right-skewed, with a smaller group of high scorers pulling the average up.
- Only **3.43%** of candidates scored above 600.
- **Chandigarh (UT)** ranks #1 by average marks (304.8), followed by Rajasthan and Haryana.
- **Bihar** has the most candidates (1,36,193) but ranks 25th by average marks.
- Among centers with 100+ candidates, the top of the leaderboard is dominated by **Sikar (Rajasthan)**, which is a well-known coaching hub.
- Small states/UTs (e.g. Lakshadweep, 167 candidates) have very few candidates, so their averages are less reliable.

## Limitations

- Average marks for small cities, centers and UTs can be misleading due to low candidate counts, so filters on minimum candidates were applied.
- The dataset has no demographic columns (category, gender, coaching), so the reasons behind the patterns are interpretations, not proven causes.

## Repository Structure

```
├── README.md
├── python/
│   └── clean_neet_marks.py
├── powerbi/
│   └── Neet_Marks_End_End_Project.pbix
└── screenshots/
    ├── 01_overview.png
    ├── 02_state_analysis.png
    ├── 03_map_view.png
    ├── 04_center_leaderboard.png
    └── 05_insights.png
```

## Future Work

- Load data into MySQL/PostgreSQL and add SQL aggregation queries
- EDA notebook in Python (distribution, outliers)
- Percentile analysis by state

## Author

<Your Name> | <LinkedIn link> | <Email>
