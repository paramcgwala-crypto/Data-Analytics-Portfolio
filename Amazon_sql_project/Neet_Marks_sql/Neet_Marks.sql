/* =====================================================================
   NEET MARKS ANALYSIS | END-TO-END SQL PROJECT (MySQL)
   ---------------------------------------------------------------------
   Dataset  : 23.3 lakh NEET candidates | 38 States/UTs
   Tool     : MySQL (Window Functions, CTEs, Views)
   Table    : all_neet_marks
   Flow     : Validate -> KPIs -> Analysis -> Insights
   ===================================================================== */


/* =====================================================================
   PART 1 & 2: TABLE + LOAD (table pehle se bani hai, isliye skip)
   Agar nayi banani ho to neeche ka comment hata do
   ===================================================================== */

-- USE your_database_name;                         -- jis database mein all_neet_marks hai uska naam likho

-- CREATE TABLE all_neet_marks (                   -- table banao
--     state       VARCHAR(60),                    -- state ka naam
--     city        VARCHAR(100),                   -- city ka naam
--     center_name VARCHAR(255),                   -- center ka naam
--     center_num  VARCHAR(20),                    -- center ID (text)
--     srlno       INT,                            -- serial number
--     marks       INT                             -- marks
-- );

-- LOAD DATA LOCAL INFILE 'C:/Users/YourName/Downloads/neet_marks_clean.csv'  -- CSV ka path
-- INTO TABLE all_neet_marks                       -- is table mein daalo
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'  -- comma separated
-- LINES TERMINATED BY '\n'                        -- har row nayi line pe
-- IGNORE 1 ROWS;                                  -- header skip


/* =====================================================================
   PART 3: INDEXES (queries tez chalane ke liye)
   ===================================================================== */

CREATE INDEX idx_state  ON all_neet_marks(state);                    -- state pe group/filter tez hoga
CREATE INDEX idx_city   ON all_neet_marks(state, city);              -- city level analysis tez hoga
CREATE INDEX idx_center ON all_neet_marks(state, city, center_num);  -- center level analysis tez hoga


/* =====================================================================
   PART 4: DATA VALIDATION (data sahi hai ya nahi)
   ===================================================================== */

SELECT COUNT(*) AS total_rows FROM all_neet_marks;                   -- total rows, 2333162 aana chahiye

SELECT COUNT(DISTINCT state) AS total_states FROM all_neet_marks;    -- total states, 38 aana chahiye

SELECT
    SUM(state IS NULL)       AS null_state,        -- state mein kitne null hain
    SUM(city IS NULL)        AS null_city,         -- city mein kitne null hain
    SUM(center_name IS NULL) AS null_center,       -- center name mein kitne null hain
    SUM(marks IS NULL)       AS null_marks         -- marks mein kitne null hain
FROM all_neet_marks;                               -- sab 0 aana chahiye

SELECT MIN(marks) AS min_marks,                    -- sabse kam marks
       MAX(marks) AS max_marks                     -- sabse zyada marks
FROM all_neet_marks;                               -- range -180 se 720 ke andar honi chahiye


/* =====================================================================
   PART 5: OVERALL KPIs (Power BI ke numbers se match karo)
   ===================================================================== */

SELECT
    COUNT(*)                                    AS total_candidates,   -- total candidates
    ROUND(AVG(marks), 1)                        AS avg_marks,          -- average marks
    ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600       -- 600+ wale candidates ka %
FROM all_neet_marks;                               -- expected: 2333162 | 217.2 | 3.43

SELECT AVG(marks) AS median_marks                  -- beech wali value(s) ka average = median
FROM (
    SELECT marks,                                  -- har candidate ke marks
           ROW_NUMBER() OVER (ORDER BY marks) AS rn,   -- marks ke hisaab se row number
           COUNT(*) OVER ()                    AS cnt  -- total rows ginti
    FROM all_neet_marks
) t
WHERE rn IN (FLOOR((cnt + 1) / 2), CEIL((cnt + 1) / 2));  -- beech ki 1 ya 2 rows chuno (expected: 163)


/* =====================================================================
   PART 6: ANALYSIS QUERIES
   ===================================================================== */

-- Q1. MARKS BAND DISTRIBUTION (kitne candidates kis range mein hain)
SELECT
    CASE
        WHEN marks < 0    THEN 'Negative'         -- 0 se kam marks
        WHEN marks <= 200 THEN '0-200'            -- 0 se 200
        WHEN marks <= 400 THEN '201-400'          -- 201 se 400
        WHEN marks <= 600 THEN '401-600'          -- 401 se 600
        ELSE '601-720'                            -- 600 se upar
    END AS marks_band,                            -- band ka naam
    COUNT(*) AS candidates,                       -- us band mein kitne candidates
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct  -- total mein kitna percent
FROM all_neet_marks
GROUP BY marks_band                               -- band ke hisaab se group
ORDER BY MIN(marks);                              -- Negative se 601-720 ke order mein


-- Q2. STATE-WISE SUMMARY WITH RANK
SELECT
    state,                                        -- state ka naam
    COUNT(*)                                    AS candidates,      -- state ke total candidates
    ROUND(AVG(marks), 1)                        AS avg_marks,       -- state ka average marks
    ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600,   -- 600+ wale %
    DENSE_RANK() OVER (ORDER BY AVG(marks) DESC) AS state_rank      -- avg marks ke hisaab se rank (1 = best)
FROM all_neet_marks
GROUP BY state                                    -- state ke hisaab se group
ORDER BY state_rank;                              -- rank 1 upar (Chandigarh 304.8 aana chahiye)


-- Q3. TOP 10 CITIES BY AVG MARKS (minimum 500 candidates)
SELECT state, city,                               -- state aur city
       COUNT(*)             AS candidates,        -- city ke candidates
       ROUND(AVG(marks), 1) AS avg_marks          -- city ka average marks
FROM all_neet_marks
GROUP BY state, city                              -- har city alag
HAVING COUNT(*) > 500                             -- chhoti cities hatao (average misleading hota hai)
ORDER BY avg_marks DESC                           -- zyada avg upar
LIMIT 10;                                         -- sirf top 10


-- Q4. TOP 10 CENTERS BY AVG MARKS (minimum 100 candidates)
SELECT center_name, city, state,                  -- center ki details
       COUNT(*)             AS candidates,        -- center ke candidates
       ROUND(AVG(marks), 1) AS avg_marks          -- center ka average marks
FROM all_neet_marks
GROUP BY state, city, center_num, center_name     -- unique center (center_num akela repeat ho sakta hai)
HAVING COUNT(*) > 100                             -- chhote centers hatao
ORDER BY avg_marks DESC                           -- best center upar
LIMIT 10;                                         -- top 10 centers


-- Q5. ZYADA CANDIDATES vs AVG MARKS (volume aur quality ka comparison)
SELECT state, candidates, avg_marks,              -- state aur uske numbers
       RANK() OVER (ORDER BY candidates DESC) AS candidate_rank,  -- candidates ke hisaab se rank
       RANK() OVER (ORDER BY avg_marks DESC)  AS avg_rank         -- avg marks ke hisaab se rank
FROM (
    SELECT state,
           COUNT(*)             AS candidates,    -- state ke total candidates
           ROUND(AVG(marks), 1) AS avg_marks      -- state ka average marks
    FROM all_neet_marks
    GROUP BY state                                -- state wise
) s
ORDER BY candidate_rank                           -- sabse zyada candidates wale upar
LIMIT 10;                                         -- top 10 states (Bihar yahan interesting dikhega)


-- Q6. HAR STATE KE TOP 3 CENTERS (CTE + window function)
WITH center_stats AS (                            -- pehle har center ka summary banao
    SELECT state, city, center_name, center_num,
           COUNT(*)             AS candidates,    -- center ke candidates
           ROUND(AVG(marks), 1) AS avg_marks      -- center ka average
    FROM all_neet_marks
    GROUP BY state, city, center_num, center_name -- unique center
    HAVING COUNT(*) > 100                         -- sirf bade centers
),
ranked AS (                                       -- ab har state ke andar rank do
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY state ORDER BY avg_marks DESC) AS rn  -- state ke andar 1,2,3...
    FROM center_stats
)
SELECT state, center_name, city, candidates, avg_marks  -- final columns
FROM ranked
WHERE rn <= 3                                     -- har state ke sirf top 3
ORDER BY state, rn;                               -- state aur rank ke order mein


-- Q7. SABSE ZYADA 600+ WALE CANDIDATES KIS STATE MEIN
SELECT state,
       SUM(marks > 600) AS above_600,             -- 600+ wale candidates ki ginti
       COUNT(*)         AS candidates             -- state ke total candidates
FROM all_neet_marks
GROUP BY state                                    -- state wise
ORDER BY above_600 DESC                           -- zyada 600+ wale upar
LIMIT 10;                                         -- top 10 states


/* =====================================================================
   PART 7: VIEW BANAO (baar-baar use ke liye)
   ===================================================================== */

CREATE VIEW state_summary AS                      -- state summary ka saved view
SELECT state,
       COUNT(*)                                    AS candidates,       -- total candidates
       ROUND(AVG(marks), 1)                        AS avg_marks,        -- average marks
       ROUND(100 * SUM(marks > 600) / COUNT(*), 2) AS pct_above_600     -- 600+ %
FROM all_neet_marks
GROUP BY state;                                   -- state wise

SELECT * FROM state_summary ORDER BY avg_marks DESC;   -- view ko use karke result dekho


/* =====================================================================
   KEY INSIGHTS (queries chalane ke baad apne output se verify kar lena)
   ---------------------------------------------------------------------
   1. Dataset: 23,33,162 candidates, 38 states/UTs.
   2. Average marks 217.2 hai, median 163 hai. Average median se zyada
      hai, matlab distribution right-skewed hai (kuch high scorers
      average ko upar kheench rahe hain).
   3. Sirf 3.43% candidates ne 600+ marks score kiye.
   4. Most candidates 0-200 band mein hain, uske baad 201-400 band.
   5. Chandigarh (UT) average marks mein #1 hai (304.8), uske baad
      Rajasthan aur Haryana aate hain.
   6. Bihar mein candidates sabse zyada hain (1,36,193), lekin avg marks
      rank 25 hai. Matlab volume zyada, par average kam.
   7. Top centers (100+ candidates) mein Sikar (Rajasthan) ke centers
      chhaye hue hain. Ye coaching hub ka effect ho sakta hai
      (dataset mein coaching ka column nahi hai, isliye ye sirf
      interpretation hai, proof nahi).
   8. Chhote states/UTs (jaise Lakshadweep, 167 candidates) ka average
      kam candidates ki wajah se misleading ho sakta hai, isliye cities
      aur centers pe minimum candidates ka filter lagaya gaya.
   ===================================================================== */