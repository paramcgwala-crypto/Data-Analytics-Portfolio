-- Question 1. Display all records.
SELECT *                          -- saare columns lao
FROM all_neet_marks;              -- is table se

-- Question 2. Display only state, city, and marks.
SELECT state, city, Marks         -- sirf ye 3 columns dikhao
FROM all_neet_marks;              -- is table se

-- Question 3. Display all unique states.
SELECT DISTINCT state             -- state ki repeat values hata do
FROM all_neet_marks;              -- is table se

-- Question 4. Display all unique cities.
SELECT DISTINCT city              -- city ki repeat values hata do
FROM all_neet_marks;              -- is table se

-- Question 5. Count the total number of students.
SELECT COUNT(*) AS total_students -- total rows gino, yaani total students
FROM all_neet_marks;              -- is table se

-- Question 6. Count the total number of states.
SELECT COUNT(DISTINCT state) AS total_states   -- alag-alag states ki ginti
FROM all_neet_marks;                           -- is table se 38 hai 

-- Question 7. Count the total number of cities.
SELECT COUNT(DISTINCT city) AS total_cities   -- alag-alag cities ki ginti
FROM all_neet_marks;                          -- is table se 567 

-- Question 8. Count the total number of examination centres.
SELECT COUNT(DISTINCT center_num) AS total_centres   -- alag-alag centres ki ginti
FROM all_neet_marks;                                 -- is table se 4750 center hai 

-- Question 9. Display students who scored exactly 720 marks.

select *
from all_neet_marks;
where Marks = 720 

-- Question 9. Display students who scored exactly 720 marks.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks = 720;                -- sirf jinke marks bilkul 720 hain

-- Question 10. Display students who scored 0 marks.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks = 0;                  -- sirf jinke marks 0 hain

----Level 2: WHERE Clause

-- Question 11. Find students scoring more than 650.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks > 650;                -- 650 se zyada marks wale

-- Question 12. Find students scoring less than 200.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks < 200;                -- 200 se kam marks wale

-- Question 13. Find students scoring between 500 and 600.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks BETWEEN 500 AND 600;  -- 500 se 600 ke beech (dono included)

-- Question 14. Find students from a particular state.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE state = 'GUJARAT';      -- sirf is GUJARAT state ke students

-- Question 15. Find students from a particular city.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE city = 'PORT BLAIR';              -- sirf is city ke students

-- Question 16. Find students from a given examination centre.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE center_name = 'KENDRIYA VIDYALAYA NO. 1';           -- sirf is centre name ke students 

-- Question 17. Find students not belonging to a particular state.

SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE state <> 'ASSAM';           -- is state ko chhod ke baaki sab

-- Question 18. Find students whose marks are 600, 610, or 620.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE Marks IN (


-- Question 19. Find students whose city starts with 'A'.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
WHERE city LIKE 'A%';             -- city ka pehla letter A ho, aage kuch bhi

-- Question 20. Find students whose centre name contains 'Public School'.
SELECT *                                  -- saare columns lao
FROM all_neet_marks                       -- is table se
WHERE center_name LIKE '%Public School%'; -- naam ke andar kahin bhi 'Public School' aaye

----Level 3: ORDER BY

-- Question 21. Display students sorted by marks (ascending).

SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks ASC;               -- marks kam se zyada

-- Question 22. Display students sorted by marks (descending).
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks DESC;              -- marks zyada se kam 

-- Question 23. Display top 20 scorers.
select * from all_neet_marks
Order by Marks Desc
Limit 20;

-- Question 24. Display bottom 20 scorers.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks ASC                -- sabse kam marks upar
LIMIT 20;                         -- sirf upar ke 20 rows

-- Question 25. Sort students by state then marks.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY state, Marks;            -- pehle state se, phir har state ke andar marks se

-- Question 26. Sort students by city then marks descending.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY city, Marks DESC;        -- pehle city se, phir har city me marks zyada se kam

-- Question 27. Display highest scorer.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks DESC               -- sabse zyada marks upar
LIMIT 1;                          -- sirf pehla row

-- Question 28. Display lowest scorer.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks ASC                -- sabse kam marks upar
LIMIT 1;                          -- sirf pehla row

-- Question 29. Display top 50 scorers.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY Marks DESC               -- sabse zyada marks upar
LIMIT 50;                         -- sirf upar ke 50 rows

-- Question 30. Display students ordered alphabetically by city.
SELECT *                          -- saare columns lao
FROM all_neet_marks               -- is table se
ORDER BY city;                    -- city A se Z tak (default ASC hota hai)

----Level 4: Aggregate Functions

-- Question 31. Find maximum marks.
SELECT MAX(Marks) AS max_marks         -- sabse zyada marks nikalo
FROM all_neet_marks;                   -- is table se

-- Question 32. Find minimum marks.
SELECT MIN(Marks) AS min_marks         -- sabse kam marks nikalo
FROM all_neet_marks;                   -- is table se

-- Question 33. Find average marks.
SELECT AVG(Marks) AS avg_marks         -- sabke marks ka average nikalo
FROM all_neet_marks;                   -- is table se

-- Question 34. Find total marks scored by all students.
SELECT SUM(Marks) AS total_marks       -- sabke marks ko jodo
FROM all_neet_marks;                   -- is table se

-- Question 35. Count students scoring above 600.
SELECT COUNT(*) AS total_students      -- rows gino
FROM all_neet_marks                    -- is table se
WHERE Marks > 600;                     -- sirf jinke marks 600 se zyada hain

-- Question 36. Count students scoring below 300.
SELECT COUNT(*) AS total_students      -- rows gino
FROM all_neet_marks                    -- is table se
WHERE Marks < 300;                     -- sirf jinke marks 300 se kam hain

-- Question 37. Count students in a particular state.
SELECT COUNT(*) AS total_students      -- rows gino
FROM all_neet_marks                    -- is table se
WHERE state = 'ANDHRA PRADESH';           -- sirf is state ke

-- Question 38. Find average marks of a particular state.
SELECT AVG(Marks) AS avg_marks         -- marks ka average nikalo
FROM all_neet_marks                    -- is table se
WHERE state = 'ANDHRA PRADESH';           -- sirf is state ke students

-- Question 39. Find highest marks in a particular state.
SELECT MAX(Marks) AS max_marks         -- sabse zyada marks nikalo
FROM all_neet_marks                    -- is table se
WHERE state = 'Maharashtra';           -- sirf is state ke students

-- Question 40. Find lowest marks in a particular state.
SELECT MIN(Marks) AS min_marks         -- sabse kam marks nikalo
FROM all_neet_marks                    -- is table se
WHERE state = 'Maharashtra';           -- sirf is state ke students

----Level 5: GROUP BY

-- Question 41. Number of students in each state.
SELECT state,                          -- state ka naam dikhao
       COUNT(*) AS total_students      -- us state ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY state;                        -- har state ka alag group

-- Question 42. Number of students in each city.
SELECT city,                           -- city ka naam dikhao
       COUNT(*) AS total_students      -- us city ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY city;                         -- har city ka alag group

-- Question 43. Number of students in each centre.
SELECT center_num,                     -- centre number dikhao
       COUNT(*) AS total_students      -- us centre ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY center_num;                   -- har centre ka alag group

-- Question 44. Average marks by state.
SELECT state,                          -- state ka naam dikhao
       AVG(Marks) AS avg_marks         -- us state ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY state;                        -- har state ka alag group

-- Question 45. Average marks by city.
SELECT city,                           -- city ka naam dikhao
       AVG(Marks) AS avg_marks         -- us city ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY city;                         -- har city ka alag group

-- Question 46. Average marks by examination centre.
SELECT center_num,                     -- centre number dikhao
       AVG(Marks) AS avg_marks         -- us centre ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY center_num;                   -- har centre ka alag group

-- Question 47. Highest marks by state.
SELECT state,                          -- state ka naam dikhao
       MAX(Marks) AS max_marks         -- us state ke sabse zyada marks
FROM all_neet_marks                    -- is table se
GROUP BY state;                        -- har state ka alag group

-- Question 48. Lowest marks by state.
SELECT state,                          -- state ka naam dikhao
       MIN(Marks) AS min_marks         -- us state ke sabse kam marks
FROM all_neet_marks                    -- is table se
GROUP BY state;                        -- har state ka alag group

-- Question 49. Maximum marks by city.
SELECT city,                           -- city ka naam dikhao
       MAX(Marks) AS max_marks         -- us city ke sabse zyada marks
FROM all_neet_marks                    -- is table se
GROUP BY city;                         -- har city ka alag group

-- Question 50. Minimum marks by city.
SELECT city,                           -- city ka naam dikhao
       MIN(Marks) AS min_marks         -- us city ke sabse kam marks
FROM all_neet_marks                    -- is table se
GROUP BY city;                         -- har city ka alag group

-- Question 51. Total marks by state.
SELECT state,                          -- state ka naam dikhao
       SUM(Marks) AS total_marks       -- us state ke saare marks ka jod
FROM all_neet_marks                    -- is table se
GROUP BY state;                        -- har state ka alag group

-- Question 52. Total marks by city.
SELECT city,                           -- city ka naam dikhao
       SUM(Marks) AS total_marks       -- us city ke saare marks ka jod
FROM all_neet_marks                    -- is table se
GROUP BY city;                         -- har city ka alag group

-- Question 53. Count students scoring above 650 in every state.
SELECT state,                          -- state ka naam dikhao
       COUNT(*) AS total_students      -- us state ke students gino
FROM all_neet_marks                    -- is table se
WHERE Marks > 650                      -- pehle sirf 650 se zyada marks wale rakho
GROUP BY state;                        -- phir har state ka alag group

-- Question 54. Count students scoring above 650 in every city.
SELECT city,                           -- city ka naam dikhao
       COUNT(*) AS total_students      -- us city ke students gino
FROM all_neet_marks                    -- is table se
WHERE Marks > 650                      -- pehle sirf 650 se zyada marks wale rakho
GROUP BY city;                         -- phir har city ka alag group

-- Question 55. Count students in every centre.
SELECT center_num,                     -- centre number dikhao
       COUNT(*) AS total_students      -- us centre ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY center_num;                   -- har centre ka alag group

-- Level 6: HAVING

-- Question 56. States having more than 10,000 students.

SELECT state,                          -- state ka naam dikhao
       COUNT(*) AS total_students      -- us state ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY state                         -- har state ka alag group
HAVING COUNT(*) > 10000;               -- group banne ke baad, sirf 10000 se zyada wale rakho

-- Question 57. Cities having more than 5,000 students.
SELECT city,                           -- city ka naam dikhao
       COUNT(*) AS total_students      -- us city ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY city                          -- har city ka alag group
HAVING COUNT(*) > 5000;                -- sirf 5000 se zyada students wali cities

-- Question 58. Centres having more than 300 students.
SELECT center_num,                     -- centre number dikhao
       COUNT(*) AS total_students      -- us centre ke students gino
FROM all_neet_marks                    -- is table se
GROUP BY center_num                    -- har centre ka alag group
HAVING COUNT(*) > 300;                 -- sirf 300 se zyada students wale centres

-- Question 59. States whose average marks exceed 450.

SELECT state, avg(Marks) as avg_students
from all_neet_marks
Group by state
Having avg(Marks) > 450

-- Question 60. Cities whose average exceeds 500.

SELECT city,                           -- city ka naam dikhao
       AVG(Marks) AS avg_marks         -- us city ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY city                          -- har city ka alag group
HAVING AVG(Marks) > 500;               -- sirf jinka average 500 se zyada hai

-- Question 61. Centres with average above 550.
SELECT center_num,                     -- centre number dikhao
       AVG(Marks) AS avg_marks         -- us centre ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY center_num                    -- har centre ka alag group
HAVING AVG(Marks) > 550;               -- sirf jinka average 550 se zyada hai

-- Question 61. Centres with average above 550.
SELECT center_num,                     -- centre number dikhao
       AVG(Marks) AS avg_marks         -- us centre ke marks ka average
FROM all_neet_marks                    -- is table se
GROUP BY center_num                    -- har centre ka alag group
HAVING AVG(Marks) > 550;               -- sirf jinka average 550 se zyada hai

-- Question 62. States where maximum marks exceed 700.
SELECT state,                          -- state ka naam dikhao
       MAX(Marks) AS max_marks         -- us state ke sabse zyada marks
FROM all_neet_marks                    -- is table se
GROUP BY state                         -- har state ka alag group
HAVING MAX(Marks) > 700;               -- sirf jinka max 700 se zyada hai

-- Question 63. Cities having at least 20 students scoring above 650.

SELECT city,                           -- city ka naam dikhao
       COUNT(*) AS total_students      -- us city ke students gino
FROM all_neet_marks                    -- is table se
WHERE Marks > 650                      -- pehle sirf 650 se zyada marks wale rakho
GROUP BY city                          -- phir har city ka alag group
HAVING COUNT(*) >= 20;                 -- sirf jisme kam se kam 20 aise students hon

-- Question 64. Centres with more than five 700+ scorers.
SELECT center_num,                     -- centre number dikhao
       COUNT(*) AS total_students      -- us centre ke 700+ students gino
FROM all_neet_marks                    -- is table se
WHERE Marks >= 700                     -- pehle sirf 700 ya usse zyada marks wale rakho
GROUP BY center_num                    -- phir har centre ka alag group
HAVING COUNT(*) > 5;                   -- sirf jisme 5 se zyada aise students hon

-- Question 65. States whose minimum marks exceed 100.
SELECT state,                          -- state ka naam dikhao
       MIN(Marks) AS min_marks         -- us state ke sabse kam marks
FROM all_neet_marks                    -- is table se
GROUP BY state                         -- har state ka alag group
HAVING MIN(Marks) > 100;               -- sirf jinka minimum 100 se zyada hai

-- Level 7 Case statement

-- Question 66. Categorize students into Pass/Fail.
SELECT state,                                 -- state dikhao
       city,                                  -- city dikhao
       Marks,                                 -- marks dikhao
       CASE WHEN Marks >= 200 THEN 'Pass'     -- 200 ya zyada marks ho to Pass
            ELSE 'Fail'                       -- baaki sab Fail
       END AS result                          -- is naye column ka naam result
FROM all_neet_marks;                          -- is table se

-- Question 67. Categorize students into Grade A/B/C/D.
SELECT state,                                 -- state dikhao
       city,                                  -- city dikhao
       Marks,                                 -- marks dikhao
       CASE WHEN Marks >= 600 THEN 'A'        -- 600 ya upar ho to grade A
            WHEN Marks >= 450 THEN 'B'        -- 450 se 599 ho to grade B
            WHEN Marks >= 300 THEN 'C'        -- 300 se 449 ho to grade C
            ELSE 'D'                          -- baaki sab grade D
       END AS grade                           -- is naye column ka naam grade
FROM all_neet_marks;                          -- is table se

-- Question 68. Create score bands (0-100, 101-200, ...).
SELECT Marks,                                 -- marks dikhao
       CASE WHEN Marks <= 100 THEN '0-100'    -- 0 se 100 ho to ye band
            WHEN Marks <= 200 THEN '101-200'  -- 101 se 200 ho to ye band
            WHEN Marks <= 300 THEN '201-300'  -- 201 se 300 ho to ye band
            WHEN Marks <= 400 THEN '301-400'  -- 301 se 400 ho to ye band
            WHEN Marks <= 500 THEN '401-500'  -- 401 se 500 ho to ye band
            WHEN Marks <= 600 THEN '501-600'  -- 501 se 600 ho to ye band
            ELSE '601-720'                    -- baaki sab (601 se upar) ye band
       END AS band                            -- is naye column ka naam band
FROM all_neet_marks;                          -- is table se

-- Question 69. Count students in each score band.
WITH score_band AS (                          -- score_band naam ka CTE shuru
    SELECT Marks,                             -- marks lo
           CASE WHEN Marks <= 100 THEN '0-100'      -- 0 se 100 ho to ye band
                WHEN Marks <= 200 THEN '101-200'    -- 101 se 200 ho to ye band
                WHEN Marks <= 300 THEN '201-300'    -- 201 se 300 ho to ye band
                WHEN Marks <= 400 THEN '301-400'    -- 301 se 400 ho to ye band
                WHEN Marks <= 500 THEN '401-500'    -- 401 se 500 ho to ye band
                WHEN Marks <= 600 THEN '501-600'    -- 501 se 600 ho to ye band
                ELSE '601-720'                      -- baaki sab ye band
           END AS band                        -- is naye column ka naam band
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT band,                                  -- band ka naam dikhao
       COUNT(*) AS total_students             -- us band ke students gino
FROM score_band                               -- score_band CTE se
GROUP BY band                                 -- har band ka alag group
ORDER BY band;                                -- band ke hisaab se sort karo

-- Question 70. Label students as High, Medium, Low scorers.
SELECT state,                                 -- state dikhao
       city,                                  -- city dikhao
       Marks,                                 -- marks dikhao
       CASE WHEN Marks >= 600 THEN 'High'     -- 600 ya upar ho to High
            WHEN Marks >= 300 THEN 'Medium'   -- 300 se 599 ho to Medium
            ELSE 'Low'                        -- baaki sab Low
       END AS scorer_type                     -- is naye column ka naam scorer_type
FROM all_neet_marks;                          -- is table se

-- Question 71. Display scholarship eligibility based on marks.
SELECT state,                                 -- state dikhao
       city,                                  -- city dikhao
       Marks,                                 -- marks dikhao
       CASE WHEN Marks >= 650 THEN 'Full Scholarship'   -- 650 ya upar ho to full scholarship
            WHEN Marks >= 550 THEN '50% Scholarship'    -- 550 se 649 ho to aadhi scholarship
            WHEN Marks >= 450 THEN '25% Scholarship'    -- 450 se 549 ho to 25% scholarship
            ELSE 'Not Eligible'               -- baaki sab ko scholarship nahi
       END AS scholarship                     -- is naye column ka naam scholarship
FROM all_neet_marks;                          -- is table se

-- Question 72. Create a performance category.
WITH performance_cat AS (                     -- performance_cat naam ka CTE shuru
    SELECT state,                             -- state lo
           city,                              -- city lo
           Marks,                             -- marks lo
           CASE WHEN Marks >= 600 THEN 'Excellent'    -- 600 ya upar ho to Excellent
                WHEN Marks >= 450 THEN 'Good'         -- 450 se 599 ho to Good
                WHEN Marks >= 300 THEN 'Average'      -- 300 se 449 ho to Average
                ELSE 'Poor'                           -- baaki sab Poor
           END AS category                    -- is naye column ka naam category
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM performance_cat;                         -- performance_cat CTE se

-- Question 73. Count students in each performance category.
WITH performance_cat AS (                     -- performance_cat naam ka CTE shuru
    SELECT Marks,                             -- marks lo
           CASE WHEN Marks >= 600 THEN 'Excellent'    -- 600 ya upar ho to Excellent
                WHEN Marks >= 450 THEN 'Good'         -- 450 se 599 ho to Good
                WHEN Marks >= 300 THEN 'Average'      -- 300 se 449 ho to Average
                ELSE 'Poor'                           -- baaki sab Poor
           END AS category                    -- is naye column ka naam category
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT category,                              -- category ka naam dikhao
       COUNT(*) AS total_students             -- us category ke students gino
FROM performance_cat                          -- performance_cat CTE se
GROUP BY category;                            -- har category ka alag group

-- Question 74. Find average marks of each category.
WITH performance_cat AS (                     -- performance_cat naam ka CTE shuru
    SELECT Marks,                             -- marks lo
           CASE WHEN Marks >= 600 THEN 'Excellent'    -- 600 ya upar ho to Excellent
                WHEN Marks >= 450 THEN 'Good'         -- 450 se 599 ho to Good
                WHEN Marks >= 300 THEN 'Average'      -- 300 se 449 ho to Average
                ELSE 'Poor'                           -- baaki sab Poor
           END AS category                    -- is naye column ka naam category
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT category,                              -- category ka naam dikhao
       AVG(Marks) AS avg_marks                -- us category ke marks ka average
FROM performance_cat                          -- performance_cat CTE se
GROUP BY category;                            -- har category ka alag group

-- Question 75. Find highest scorer in each category.
WITH performance_cat AS (                     -- performance_cat naam ka CTE shuru
    SELECT Marks,                             -- marks lo
           CASE WHEN Marks >= 600 THEN 'Excellent'    -- 600 ya upar ho to Excellent
                WHEN Marks >= 450 THEN 'Good'         -- 450 se 599 ho to Good
                WHEN Marks >= 300 THEN 'Average'      -- 300 se 449 ho to Average
                ELSE 'Poor'                           -- baaki sab Poor
           END AS category                    -- is naye column ka naam category
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT category,                              -- category ka naam dikhao
       MAX(Marks) AS max_marks                -- us category ke sabse zyada marks
FROM performance_cat                          -- performance_cat CTE se
GROUP BY category;                            -- har category ka alag group

--Level 8: Subqueries

-- Question 76. Find students scoring above the overall average.

SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE Marks > (SELECT AVG(Marks)              -- andar wali query overall average nikalegi
               FROM all_neet_marks);          -- is table se, phir usse zyada marks wale rakho
               
-- Question 77. Find students scoring below average.
               
SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE Marks < (SELECT AVG(Marks)              -- andar wali query overall average nikalegi
               FROM all_neet_marks);          -- is table se, phir usse kam marks wale rakho

-- Question 78. Find students scoring equal to the maximum marks.
SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE Marks = (SELECT MAX(Marks)              -- andar wali query sabse zyada marks nikalegi
               FROM all_neet_marks);          -- is table se, phir bilkul wahi marks wale rakho
               
-- Question 79. Find states whose average exceeds national average.
               
SELECT state,                                 -- state ka naam dikhao
       AVG(Marks) AS avg_m                    -- us state ka average
FROM all_neet_marks                           -- is table se
GROUP BY state                                -- har state ka alag group
HAVING AVG(Marks) > (SELECT AVG(Marks)        -- andar wali query national average nikalegi
                     FROM all_neet_marks);    -- is table se, phir usse bade wale states rakho
                     
-- Question 80. Find cities whose average exceeds state average.
SELECT a.state,                               -- state dikhao
       a.city,                                -- city dikhao
       AVG(a.Marks) AS city_avg               -- city ka average
FROM all_neet_marks a                          -- is table se (a naam diya)
GROUP BY a.state, a.city                      -- har state ki har city ka alag group
HAVING AVG(a.Marks) > (SELECT AVG(b.Marks)    -- andar wali query us city ke state ka average nikalegi
                       FROM all_neet_marks b  -- wahi table dobara (b naam diya)
                       WHERE b.state = a.state);  -- sirf wahi state jo bahar wali city ka hai

-- Question 81. Find centres whose average exceeds city average.
                      
SELECT a.city,                                -- city dikhao
       a.center_num,                          -- centre number dikhao
       AVG(a.Marks) AS centre_avg             -- centre ka average
FROM all_neet_marks a                          -- is table se (a naam diya)
GROUP BY a.city, a.center_num                 -- har city ke har centre ka alag group
HAVING AVG(a.Marks) > (SELECT AVG(b.Marks)    -- andar wali query us centre ki city ka average nikalegi
                       FROM all_neet_marks b  -- wahi table dobara (b naam diya)
                       WHERE b.city = a.city);    -- sirf wahi city jo bahar wale centre ki hai

-- Question 82. Find students from the state with highest average marks.
SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE state = (SELECT state                   -- andar wali query se ek state milegi
               FROM all_neet_marks            -- is table se
               GROUP BY state                 -- har state ka alag group
               ORDER BY AVG(Marks) DESC       -- average zyada se kam sort karo
               LIMIT 1);                      -- sirf sabse upar wala state lo

-- Question 83. Find students from the city having highest average marks.
SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE city = (SELECT city                     -- andar wali query se ek city milegi
              FROM all_neet_marks             -- is table se
              GROUP BY city                   -- har city ka alag group
              ORDER BY AVG(Marks) DESC        -- average zyada se kam sort karo
              LIMIT 1);                       -- sirf sabse upar wali city lo

-- Question 84. Find students from centres having more than average number of candidates.

SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE center_num IN (                         -- sirf in centres ke students
    SELECT center_num                         -- centre number nikalo
    FROM all_neet_marks                       -- is table se
    GROUP BY center_num                       -- har centre ka alag group
    HAVING COUNT(*) > (                       -- jinke students ki ginti is se zyada ho
        SELECT AVG(n)                         -- centre ke students ka average
        FROM (SELECT COUNT(*) AS n            -- har centre ke students gino
              FROM all_neet_marks             -- is table se
              GROUP BY center_num) x));       -- har centre ka alag group (x naam diya)
                       
-- Question 85. Find students belonging to the centre with highest average score.
SELECT *                                      -- saare columns lao
FROM all_neet_marks                           -- is table se
WHERE center_num = (SELECT center_num         -- andar wali query se ek centre milega
                    FROM all_neet_marks       -- is table se
                    GROUP BY center_num       -- har centre ka alag group
                    ORDER BY AVG(Marks) DESC  -- average zyada se kam sort karo
                    LIMIT 1);                 -- sirf sabse upar wala centre lo

-- Question 86. Find students whose marks exceed their state average.                       
 
SELECT *                                      -- saare columns lao
FROM all_neet_marks a                          -- is table se (a naam diya)
WHERE a.Marks > (SELECT AVG(b.Marks)          -- andar wali query state ka average nikalegi
                 FROM all_neet_marks b        -- wahi table dobara (b naam diya)
                 WHERE b.state = a.state);    -- sirf us student ka apna state
                

-- Question 87. Find students whose marks exceed their city average.
                       
SELECT *                                      -- saare columns lao
FROM all_neet_marks a                          -- is table se (a naam diya)
WHERE a.Marks > (SELECT AVG(b.Marks)          -- andar wali query city ka average nikalegi
                 FROM all_neet_marks b        -- wahi table dobara (b naam diya)
                 WHERE b.city = a.city);      -- sirf us student ki apni city

            
-- Question 88. Find students above the centre average.
                
Select *           
From all_neet_marks a                  
where a.Marks > (select avg(b.Marks)
                 From all_neet_marks b 
                 where b.center_num = a.center_num);
                       
-- Question 89. Find centres having more than average number of 650+ scorers.

SELECT center_num,                            -- centre number dikhao
       COUNT(*) AS total_students             -- us centre ke 650+ students gino
FROM all_neet_marks                           -- is table se
WHERE Marks >= 650                            -- pehle sirf 650+ marks wale rakho
GROUP BY center_num                           -- phir har centre ka alag group
HAVING COUNT(*) > (                           -- jinke 650+ students is se zyada ho
    SELECT AVG(n)                             -- 650+ students ka centre-wise average
    FROM (SELECT COUNT(*) AS n                -- har centre ke 650+ students gino
          FROM all_neet_marks                 -- is table se
          WHERE Marks >= 650                  -- sirf 650+ marks wale
          GROUP BY center_num) x);            -- har centre ka alag group (x naam diya)

-- Question 90. Find states where every city has at least one student scoring above 700.
SELECT state                                  -- state ka naam dikhao
FROM all_neet_marks                           -- is table se
GROUP BY state                                -- har state ka alag group
HAVING COUNT(DISTINCT city) =                 -- state ki total cities
       COUNT(DISTINCT CASE WHEN Marks > 700   -- un cities ki ginti jisme 700+ student hai
                           THEN city END);    -- barabar hon, yaani har city me 700+ student hai

--Level 9: Common Table Expressions (CTEs)
                           
-- Question 91. Create a CTE to calculate average marks by state.
WITH state_avg AS (                           -- state_avg naam ka CTE (temporary table) shuru
    SELECT state,                             -- state ka naam lo
           AVG(Marks) AS avg_marks            -- us state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM state_avg;                               -- state_avg CTE se

-- Question 92. Using the above CTE, list states above national average.

WITH state_avg AS (                           -- state_avg naam ka CTE shuru
    SELECT state,                             -- state ka naam lo
           AVG(Marks) AS avg_marks            -- us state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM state_avg                                -- state_avg CTE se
WHERE avg_marks > (SELECT AVG(Marks)          -- andar wali query national average nikalegi
                   FROM all_neet_marks);      -- is table se, phir usse bade states rakho
                   

-- Question 93. Create a CTE for centre averages.

WITH center_avg AS (                          -- centre_avg naam ka CTE shuru
    SELECT center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY center_num                       -- har centre ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM center_avg;                              -- centre_avg CTE se

-- Question 94. Find Top 10 centres using the CTE.
WITH centre_avg AS (                          -- centre_avg naam ka CTE shuru
    SELECT center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY center_num                       -- har centre ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM centre_avg                               -- centre_avg CTE se
ORDER BY avg_marks DESC                       -- average zyada se kam sort karo
LIMIT 10;                                     -- sirf upar ke 10 centres

-- Question 95. Find Bottom 10 centres using the CTE.
WITH centre_avg AS (                          -- centre_avg naam ka CTE shuru
    SELECT center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY center_num                       -- har centre ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM centre_avg                               -- centre_avg CTE se
ORDER BY avg_marks ASC                        -- average kam se zyada sort karo
LIMIT 10;                                     -- sirf upar ke 10 centres

-- Question 96. Create a CTE for city averages and rank cities.

WITH city_avg AS (                            -- city_avg naam ka CTE shuru
    SELECT city,                              -- city ka naam lo
           AVG(Marks) AS avg_marks            -- us city ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY city                             -- har city ka alag group
)                                             -- CTE khatam
SELECT city,                                  -- city dikhao
       avg_marks,                             -- uska average dikhao
       RANK() OVER (ORDER BY avg_marks DESC) AS city_rank   -- average ke hisaab se rank do (1 = sabse zyada)
FROM city_avg;      
                       

-- Question 97. Use multiple CTEs to compare city and state averages.
  
             
    WITH city_avg AS (                            -- pehla CTE: city ka average
    SELECT state,                             -- state lo
           city,                              -- city lo
           AVG(Marks) AS c_avg                -- city ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state, city                      -- har state ki har city ka alag group
),                                            -- pehla CTE khatam
state_avg AS (                                -- doosra CTE: state ka average
    SELECT state,                             -- state lo
           AVG(Marks) AS s_avg                -- state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- doosra CTE khatam
SELECT city_avg.state,                        -- state dikhao
       city_avg.city,                         -- city dikhao
       city_avg.c_avg,                        -- city ka average dikhao
       state_avg.s_avg,                       -- state ka average dikhao
       city_avg.c_avg - state_avg.s_avg AS diff   -- dono ka fark (city minus state)
FROM city_avg                                 -- city_avg CTE se
JOIN state_avg                                -- state_avg CTE ko jodo
  ON city_avg.state = state_avg.state;        -- state ke basis pe                   
 
-- Question 98. Find centres where average exceeds state average.
WITH centre_avg AS (                          -- pehla CTE: centre ka average
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           AVG(Marks) AS c_avg                -- centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state, center_num                -- har state ke har centre ka alag group
),                                            -- pehla CTE khatam
state_avg AS (                                -- doosra CTE: state ka average
    SELECT state,                             -- state lo
           AVG(Marks) AS s_avg                -- state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- doosra CTE khatam
SELECT centre_avg.state,                      -- state dikhao
       centre_avg.center_num,                 -- centre number dikhao
       centre_avg.c_avg,                      -- centre ka average dikhao
       state_avg.s_avg                        -- state ka average dikhao
FROM centre_avg                               -- centre_avg CTE se
JOIN state_avg                                -- state_avg CTE ko jodo
  ON centre_avg.state = state_avg.state       -- state ke basis pe
WHERE centre_avg.c_avg > state_avg.s_avg;     -- sirf jahan centre ka average state se zyada hai

-- Question 99. Find cities where average exceeds national average.
WITH city_avg AS (                            -- city_avg naam ka CTE shuru
    SELECT city,                              -- city lo
           AVG(Marks) AS avg_marks            -- us city ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY city                             -- har city ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM city_avg                                 -- city_avg CTE se
WHERE avg_marks > (SELECT AVG(Marks)          -- andar wali query national average nikalegi
                   FROM all_neet_marks);      -- is table se, phir usse bade wali cities rakho

    ---- Question 100. Find Top 5 states b average.

with state_avg as (
     select state, avg(Marks) as avg_marks
     From all_neet_marks
     Group by state)
select * 
From state_avg
order by avg_marks
Limit 5;

-- Question 100. Find Top 5 states by average.
WITH state_avg AS (                           -- state_avg naam ka CTE shuru
    SELECT state,                             -- state lo
           AVG(Marks) AS avg_marks            -- us state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM state_avg                                -- state_avg CTE se
ORDER BY avg_marks DESC                       -- average zyada se kam sort karo
LIMIT 5;                                      -- sirf upar ke 5 states

-- Question 101. Find Bottom 5 states.
WITH state_avg AS (                           -- state_avg naam ka CTE shuru
    SELECT state,                             -- state lo
           AVG(Marks) AS avg_marks            -- us state ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state                            -- har state ka alag group
)                                             -- CTE khatam
SELECT *                                      -- CTE ke saare columns dikhao
FROM state_avg                                -- state_avg CTE se
ORDER BY avg_marks ASC                        -- average kam se zyada sort karo
LIMIT 5;                                      -- sirf upar ke 5 states

-- Question 102. Find Top centre within every state.
WITH centre_avg AS (                          -- pehla CTE: centre ka average
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state, center_num                -- har state ke har centre ka alag group
),                                            -- pehla CTE khatam
centre_rank AS (                              -- doosra CTE: centre ko rank dene wala
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           avg_marks,                         -- average lo
           ROW_NUMBER() OVER (PARTITION BY state          -- har state ke andar alag-alag numbering
                              ORDER BY avg_marks DESC) AS rnk   -- zyada average ko number 1
    FROM centre_avg                           -- centre_avg CTE se
)                                             -- doosra CTE khatam
SELECT *                                      -- saare columns dikhao
FROM centre_rank                              -- centre_rank CTE se
WHERE rnk = 1;                                -- har state ka sirf number 1 centre

-- Question 102. Find Top centre within every state.
WITH centre_avg AS (                          -- pehla CTE: centre ka average
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state, center_num                -- har state ke har centre ka alag group
),                                            -- pehla CTE khatam
centre_rank AS (                              -- doosra CTE: centre ko rank dene wala
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           avg_marks,                         -- average lo
           ROW_NUMBER() OVER (PARTITION BY state          -- har state ke andar alag-alag numbering
                              ORDER BY avg_marks DESC) AS rnk   -- zyada average ko number 1
    FROM centre_avg                           -- centre_avg CTE se
)                                             -- doosra CTE khatam
SELECT *                                      -- saare columns dikhao
FROM centre_rank                              -- centre_rank CTE se
WHERE rnk = 1;                                -- har state ka sirf number 1 centre


-- Question 103. Find Bottom centre within every state.
WITH centre_avg AS (                          -- pehla CTE: centre ka average
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY state, center_num                -- har state ke har centre ka alag group
),                                            -- pehla CTE khatam
centre_rank AS (                              -- doosra CTE: centre ko rank dene wala
    SELECT state,                             -- state lo
           center_num,                        -- centre number lo
           avg_marks,                         -- average lo
           ROW_NUMBER() OVER (PARTITION BY state          -- har state ke andar alag-alag numbering
                              ORDER BY avg_marks ASC) AS rnk    -- kam average ko number 1
    FROM centre_avg                           -- centre_avg CTE se
)                                             -- doosra CTE khatam
SELECT *                                      -- saare columns dikhao
FROM centre_rank                              -- centre_rank CTE se
WHERE rnk = 1;                                -- har state ka sirf sabse kamzor centre

-- Question 104. Create a CTE to categorize score bands and count students.
WITH score_band AS (                          -- score_band naam ka CTE shuru
    SELECT Marks,                             -- marks lo
           CASE WHEN Marks >= 650 THEN '650 and above'    -- 650 ya upar ho to ye band
                WHEN Marks >= 500 THEN '500 to 649'       -- 500 se 649 ho to ye band
                WHEN Marks >= 300 THEN '300 to 499'       -- 300 se 499 ho to ye band
                ELSE 'Below 300'              -- baaki sab ye band
           END AS band                        -- is naye column ka naam band
    FROM all_neet_marks                       -- is table se
)                                             -- CTE khatam
SELECT band,                                  -- band ka naam dikhao
       COUNT(*) AS total_students             -- us band ke students gino
FROM score_band                               -- score_band CTE se
GROUP BY band                                 -- har band ka alag group
ORDER BY total_students DESC;                 -- zyada students wala band upar

-- Question 105. Use chained CTEs to identify centres with unusually high average scores.
WITH centre_avg AS (                          -- pehla CTE: centre ka average
    SELECT center_num,                        -- centre number lo
           AVG(Marks) AS avg_marks            -- us centre ka average
    FROM all_neet_marks                       -- is table se
    GROUP BY center_num                       -- har centre ka alag group
),                                            -- pehla CTE khatam
overall_avg AS (                              -- doosra CTE: sab centres ka average
    SELECT AVG(avg_marks) AS all_avg          -- centre averages ka average
    FROM centre_avg                           -- pehle CTE centre_avg se (chaining)
)                                             -- doosra CTE khatam
SELECT centre_avg.center_num,                 -- centre number dikhao
       centre_avg.avg_marks                   -- uska average dikhao
FROM centre_avg                               -- centre_avg CTE se
CROSS JOIN overall_avg                        -- overall_avg ki ek row har row ke saath jodo
WHERE centre_avg.avg_marks > 1.2 * overall_avg.all_avg   -- overall average se 20% zyada = unusually high
ORDER BY centre_avg.avg_marks DESC;           -- sabse zyada average upar

---- Bonus Challenges

-- Question 106. Which state produced the highest number of top scorers?

SELECT state,                              -- state ka naam dikhao
       COUNT(*) AS top_scorers             -- us state ke top scorers gino
FROM all_neet_marks                        -- is table se
WHERE Marks >= 700                         -- top scorer matlab 700 ya usse zyada marks
GROUP BY state                             -- har state ka alag group
ORDER BY top_scorers DESC                  -- zyada top scorers wala state upar
LIMIT 1;                                   -- sirf pehla state

-- Question 107. Which examination centre has the highest average marks?
SELECT center_num,                         -- centre number dikhao
       AVG(Marks) AS avg_marks             -- us centre ka average
FROM all_neet_marks                        -- is table se
GROUP BY center_num                        -- har centre ka alag group
ORDER BY avg_marks DESC                    -- sabse zyada average upar
LIMIT 1;                                   -- sirf pehla centre

-- Question 108. Which examination centre has the largest number of 650+ scorers?
SELECT center_num,                         -- centre number dikhao
       COUNT(*) AS total_students          -- us centre ke 650+ students gino
FROM all_neet_marks                        -- is table se
WHERE Marks >= 650                         -- sirf 650 ya usse zyada marks wale
GROUP BY center_num                        -- har centre ka alag group
ORDER BY total_students DESC               -- zyada students wala centre upar
LIMIT 1;                                   -- sirf pehla centre

-- Question 109. Which city has the greatest variation between highest and lowest marks?
SELECT city,                               -- city ka naam dikhao
       MAX(Marks) - MIN(Marks) AS diff     -- sabse zyada minus sabse kam marks
FROM all_neet_marks                        -- is table se
GROUP BY city                              -- har city ka alag group
ORDER BY diff DESC                         -- sabse bada fark upar
LIMIT 1;                                   -- sirf pehli city

-- Question 110. Find centres where every student scored above 500.
SELECT center_num                          -- centre number dikhao
FROM all_neet_marks                        -- is table se
GROUP BY center_num                        -- har centre ka alag group
HAVING MIN(Marks) > 500;                   -- sabse kam marks bhi 500 se zyada, matlab sab 500 se upar

-- Question 111. Find centres where no student scored above 650.
SELECT center_num                          -- centre number dikhao
FROM all_neet_marks                        -- is table se
GROUP BY center_num                        -- har centre ka alag group
HAVING MAX(Marks) <= 650;                  -- sabse zyada marks bhi 650 ya kam, matlab koi 650 se upar nahi

-- Question 112. Find the percentage contribution of each state to total candidates.
SELECT state,                              -- state ka naam dikhao
       COUNT(*) AS total_students,         -- us state ke students gino
       ROUND(COUNT(*) * 100.0 /            -- state ke students ko 100 se guna karke
             (SELECT COUNT(*)              -- andar wali query total students nikalegi
              FROM all_neet_marks), 2) AS percent   -- usse bhaag do, 2 decimal tak round karo
FROM all_neet_marks                        -- is table se
GROUP BY state                             -- har state ka alag group
ORDER BY percent DESC;                     -- zyada percentage wala state upar

-- Question 113. Find the percentage of students scoring above 600 in every state.
SELECT state,                              -- state ka naam dikhao
       ROUND(SUM(CASE WHEN Marks > 600 THEN 1 ELSE 0 END) * 100.0   -- 600 se upar wale ko 1 gino, baaki 0, phir 100 se guna
             / COUNT(*), 2) AS percent_above_600   -- total students se bhaag do, 2 decimal round
FROM all_neet_marks                        -- is table se
GROUP BY state                             -- har state ka alag group
ORDER BY percent_above_600 DESC;           -- zyada percentage wala state upar

-- Question 114. Find the median marks for each state.
WITH state_order AS (                      -- state_order naam ka CTE shuru
    SELECT state,                          -- state lo
           Marks,                          -- marks lo
           ROW_NUMBER() OVER (PARTITION BY state ORDER BY Marks) AS rn,   -- har state me marks ke hisaab se numbering
           COUNT(*) OVER (PARTITION BY state) AS cnt                      -- us state ke total students
    FROM all_neet_marks                    -- is table se
)                                          -- CTE khatam
SELECT state,                              -- state ka naam dikhao
       AVG(Marks) AS median_marks          -- beech wale marks ka average (median)
FROM state_order                           -- state_order CTE se
WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2) -- beech ki row (odd me ek, even me do rows)
GROUP BY state;                            -- har state ka alag group

-- Question 115. Identify the top-performing examination centre in every state.
WITH centre_avg AS (                       -- pehla CTE: centre ka average
    SELECT state,                          -- state lo
           center_num,                     -- centre number lo
           AVG(Marks) AS avg_marks         -- us centre ka average
    FROM all_neet_marks                    -- is table se
    GROUP BY state, center_num             -- har state ke har centre ka alag group
),                                         -- pehla CTE khatam
centre_rank AS (                           -- doosra CTE: centre ko rank dene wala
    SELECT state,                          -- state lo
           center_num,                     -- centre number lo
           avg_marks,                      -- average lo
           ROW_NUMBER() OVER (PARTITION BY state          -- har state ke andar alag numbering
                              ORDER BY avg_marks DESC) AS rnk   -- zyada average ko number 1
    FROM centre_avg                        -- centre_avg CTE se
)                                          -- doosra CTE khatam
SELECT state,                              -- state dikhao
       center_num,                         -- centre number dikhao
       avg_marks                           -- uska average dikhao
FROM centre_rank                           -- centre_rank CTE se
WHERE rnk = 1;                             -- har state ka sirf number 1 centre








































