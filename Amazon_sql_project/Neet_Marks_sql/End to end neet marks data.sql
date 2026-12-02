-- NEET MARKS ANALYSIS PROJECT
-- Tool: MySQL | Table: all_neet_marks


-- 1. INDEXES

CREATE INDEX idx_state
ON all_neet_marks(state); -- State search fast

CREATE INDEX idx_city
ON all_neet_marks(state, city); -- City analysis fast

CREATE INDEX idx_center
ON all_neet_marks(state, city, center_num); -- Center search fast


-- 2. DATA VALIDATION

SELECT COUNT(*) AS total_rows
FROM all_neet_marks; -- Total records

SELECT COUNT(DISTINCT state) AS total_states
FROM all_neet_marks; -- Unique states

SELECT
    SUM(state IS NULL) AS null_state,
    SUM(city IS NULL) AS null_city,
    SUM(center_name IS NULL) AS null_center,
    SUM(marks IS NULL) AS null_marks
FROM all_neet_marks; -- Missing values check

SELECT
    MIN(marks) AS min_marks,
    MAX(marks) AS max_marks
FROM all_neet_marks; -- Marks range

-- 3. OVERALL KPIs

SELECT
    COUNT(*) AS total_candidates,
    ROUND(AVG(marks), 1) AS avg_marks,
    ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600
FROM all_neet_marks; -- Overall performance

select 
    count(*) as total_candidates,
    Round(AVG(marks),1) as avg_marks,
    Round(100 * Sum(marks > 600) / Count(*),2) as pct_above_600
from all_neet_marks;

-- MEDIAN MARKS

WITH ranked AS (
    SELECT
        marks,
        ROW_NUMBER() OVER (ORDER BY marks) AS rn,
        COUNT(*) OVER () AS cnt
    FROM all_neet_marks
)

SELECT AVG(marks) AS median_marks
FROM ranked
WHERE rn IN (
    (cnt + 1) / 2,
    (cnt + 2) / 2
); -- Middle value of marks


-- 4. ANALYSIS QUERIES

-- Q1. MARKS DISTRIBUTION

SELECT
    CASE
        WHEN marks < 0 THEN 'Negative'
        WHEN marks <= 200 THEN '0-200'
        WHEN marks <= 400 THEN '201-400'
        WHEN marks <= 600 THEN '401-600'
        ELSE '601-720'
    END AS marks_band,

    COUNT(*) AS candidates,

    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct

FROM all_neet_marks
GROUP BY marks_band
ORDER BY MIN(marks); -- Marks range wise count


-- Q2. STATE-WISE RANKING

SELECT
    state,
    COUNT(*) AS candidates,
    ROUND(AVG(marks), 1) AS avg_marks,
    ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600,

    DENSE_RANK() OVER (
        ORDER BY AVG(marks) DESC
    ) AS state_rank -- Average marks ranking

FROM all_neet_marks
GROUP BY state
ORDER BY state_rank;

-- Q2. STATE-WISE RANKING

select 
    state,
    count(*) as candidates,
    Round(AVG(marks),1) AS avg_marks,
    Round(100 * SUM(marks > 600) / Count(*), 2) AS pct_above_600,
    
    Dense_Rank() over(order by AVG(marks) Desc) As state_rank -- Average marks ranking

From all_neet_marks
Group by state
order by state_rank;
  
-- Q3. TOP 10 CITIES

SELECT
    state,
    city,
    COUNT(*) AS candidates,
    ROUND(AVG(marks), 1) AS avg_marks

FROM all_neet_marks
GROUP BY state, city
HAVING COUNT(*) > 500 -- Minimum candidates
ORDER BY avg_marks DESC
LIMIT 10; -- Top 10 cities


-- Q4. TOP 10 CENTERS

SELECT
    center_name,
    city,
    state,
    COUNT(*) AS candidates,
    ROUND(AVG(marks), 1) AS avg_marks

FROM all_neet_marks
GROUP BY state, city, center_num, center_name
HAVING COUNT(*) > 100 -- Remove small centers
ORDER BY avg_marks DESC
LIMIT 10;

-- Q5. CANDIDATES VS AVG MARKS

SELECT
    state,candidates,avg_marks,

 RANK() OVER (
        ORDER BY candidates DESC
    ) AS candidate_rank, -- Candidate ranking

 RANK() OVER (
        ORDER BY avg_marks DESC
    ) AS avg_rank -- Average marks ranking

FROM (
    SELECT
        state,
        COUNT(*) AS candidates,
        ROUND(AVG(marks), 1) AS avg_marks
    FROM all_neet_marks
    GROUP BY state
) s

ORDER BY candidate_rank
LIMIT 10;

-- Q6. TOP 3 CENTERS PER STATE

WITH center_stats AS (

    SELECT
        state,
        city,
        center_name,
        center_num,
        COUNT(*) AS candidates,
        ROUND(AVG(marks), 1) AS avg_marks

    FROM all_neet_marks
    GROUP BY state, city, center_num, center_name
    HAVING COUNT(*) > 100

),



ranked AS (

    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY state
            ORDER BY avg_marks DESC
        ) AS rn -- Rank within each state

    FROM center_stats

)

SELECT
    state,
    center_name,
    city,
    candidates,
    avg_marks

FROM ranked
WHERE rn <= 3 -- Top 3 centers
ORDER BY state, rn;

-- Q7. STATE-WISE 600+ CANDIDATES

SELECT
    state,
    SUM(marks > 600) AS above_600,
    COUNT(*) AS candidates

FROM all_neet_marks
GROUP BY state
ORDER BY above_600 DESC
LIMIT 10; -- Top 10 states

-- Q7. STATE-WISE 600+ CANDIDATES

Select
    state,
    Sum(marks > 600) As above_600,
    Count(*) AS candidates
   
From all_neet_marks
Group By state
Order By above_600 Desc
Limit 10

-- 5. CREATE VIEW

CREATE VIEW state_summary AS

SELECT
    state,
    COUNT(*) AS candidates,
    ROUND(AVG(marks), 1) AS avg_marks,
    ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600

FROM all_neet_marks
GROUP BY state;


-- VIEW RESULT

SELECT *
FROM state_summary
ORDER BY avg_marks DESC;

-- 6. KEY INSIGHTS

/*
1. Total candidates: 23,33,162
2. Total states/UTs: 38
3. Average marks: 217.2
4. Median marks: 163
5. 600+ candidates: 3.43%
6. Chandigarh has highest average marks.
7. Bihar has highest candidate count.
8. Sikar centers perform strongly.
*/







    


    























