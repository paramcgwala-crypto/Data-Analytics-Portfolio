-- ============================================================
-- IMDB CASE STUDY - ANSWERS (DBeaver SQLite ke liye)
-- Tables: movies, genre, director_mapping, role_mapping, names, ratings
-- ============================================================

-- Q1. Find the total number of rows in each table of the schema?

SELECT COUNT(*) AS total_rows FROM movies;               -- movies ki total rows
SELECT COUNT(*) AS total_rows FROM genre;                -- genre ki total rows
SELECT COUNT(*) AS total_rows FROM director_mapping;     -- director_mapping ki total rows
SELECT COUNT(*) AS total_rows FROM role_mapping;         -- role_mapping ki total rows
SELECT COUNT(*) AS total_rows FROM names;                -- names ki total rows
SELECT COUNT(*) AS total_rows FROM ratings;              -- ratings ki total rows

-- Q2. Which columns in the movie table have null values?

SELECT COUNT(*) AS id_nulls FROM movies WHERE id IS NULL;                                      -- id mein kitne NULL
SELECT COUNT(*) AS title_nulls FROM movies WHERE title IS NULL;                                -- title mein kitne NULL
SELECT COUNT(*) AS year_nulls FROM movies WHERE year IS NULL;                                  -- year mein kitne NULL
SELECT COUNT(*) AS date_published_nulls FROM movies WHERE date_published IS NULL;              -- date_published mein kitne NULL
SELECT COUNT(*) AS duration_nulls FROM movies WHERE duration IS NULL;                          -- duration mein kitne NULL
SELECT COUNT(*) AS country_nulls FROM movies WHERE country IS NULL;                            -- country mein kitne NULL
SELECT COUNT(*) AS income_nulls FROM movies WHERE worlwide_gross_income IS NULL;               -- income mein kitne NULL
SELECT COUNT(*) AS languages_nulls FROM movies WHERE languages IS NULL;                        -- languages mein kitne NULL
SELECT COUNT(*) AS production_company_nulls FROM movies WHERE production_company IS NULL;     -- production_company mein kitne NULL

-- Q3. Find the total number of movies released each year? How does the trend look month wise? (Output expected)

-- Number of movies released anually.

SELECT
    year AS Year,                                    -- release year
    COUNT(id) AS number_of_movies                    -- us year ki total movies
FROM movies                                          -- main table
GROUP BY year                                        -- year ke hisaab se group
ORDER BY year;                                       -- year ascending

-- Number of movies released every month.

SELECT
    CAST(strftime('%m', date_published) AS INTEGER) AS month_num,   -- date se month number nikala (MySQL mein MONTH() hota hai)
    COUNT(id) AS number_of_movies                                   -- us month ki total movies
FROM movies                                                         -- main table
GROUP BY month_num                                                  -- month ke hisaab se group
ORDER BY month_num;                                                 -- month 1 se 12

-- Q4. How many movies were produced in the USA or India in the year 2019??

SELECT COUNT(id) AS total_movies                                    -- movies ki ginti
FROM movies                                                         -- main table
WHERE year = 2019                                                   -- sirf 2019
  AND (country LIKE '%USA%' OR country LIKE '%India%');             -- country mein USA ya India kahin bhi (bracket zaroori)

-- Q4. How many movies were produced in the USA or India in the year 2019??

SELECT COUNT(id) AS total_movies                                    -- movies ki ginti
FROM movies                                                         -- main table
WHERE year = 2019                                                   -- sirf 2019
  AND (country LIKE '%USA%' OR country LIKE '%India%');             -- country mein USA ya India kahin bhi (bracket zaroori)
  

-- Q5. Find the unique list of the genres present in the data set?

SELECT DISTINCT genre                                               -- duplicate hata ke unique genres
FROM genre;                                                         -- genre table

-- Q6.Which genre had the highest number of movies produced overall?

SELECT
    genre,                                                          -- genre ka naam
    COUNT(movie_id) AS movie_count                                  -- us genre ki movies
FROM genre                                                          -- genre table
GROUP BY genre                                                      -- genre ke hisaab se group
ORDER BY movie_count DESC                                           -- sabse zyada upar
LIMIT 1;                                                            -- sirf top 1

-- Q7. How many movies belong to only one genre?

WITH single_genre AS (                                              -- CTE: wo movies jinka sirf 1 genre hai
    SELECT movie_id                                                 -- movie ki id
    FROM genre                                                      -- genre table
    GROUP BY movie_id                                               -- har movie ke hisaab se group
    HAVING COUNT(genre) = 1                                         -- jiske genre exactly 1 hain
)
SELECT COUNT(*) AS single_genre_movies                              -- aisi movies ki ginti
FROM single_genre;                                                  -- CTE se

-- Q8.What is the average duration of movies in each genre? 
-- (Note: The same movie can belong to multiple genres.)

SELECT
    g.genre,                                                        -- genre ka naam
    ROUND(AVG(m.duration), 2) AS avg_duration                       -- average duration (2 decimal)
FROM movies AS m                                                    -- movies table (alias m)
INNER JOIN genre AS g                                               -- genre table se jodo
    ON m.id = g.movie_id                                            -- movie id match
GROUP BY g.genre                                                    -- genre ke hisaab se group
ORDER BY avg_duration DESC;                                         -- zyada duration upar


-- Q9.What is the rank of the 'thriller' genre of movies among all the genres in terms of number of movies produced? 
-- (Hint: Use the Rank function)

WITH genre_count AS (                                               -- CTE 1: har genre ki movie count
    SELECT genre, COUNT(movie_id) AS movie_count                    -- genre aur count
    FROM genre                                                      -- genre table
    GROUP BY genre                                                  -- genre ke hisaab se group
),
genre_ranked AS (                                                   -- CTE 2: rank lagao
    SELECT
        genre,                                                      -- genre ka naam
        movie_count,                                                -- movie count
        RANK() OVER (ORDER BY movie_count DESC) AS genre_rank       -- zyada movies = pehli rank
    FROM genre_count                                                -- CTE 1 se
)
SELECT *                                                            -- saare columns
FROM genre_ranked                                                   -- CTE 2 se
WHERE genre = 'Thriller';                                           -- sirf thriller

-- Segment 2:


-- Q10.  Find the minimum and maximum values in  each column of the ratings table except the movie_id column?

SELECT
    MIN(avg_rating) AS min_avg_rating,                              -- avg_rating ka minimum
    MAX(avg_rating) AS max_avg_rating,                              -- avg_rating ka maximum
    MIN(total_votes) AS min_total_votes,                            -- total_votes ka minimum
    MAX(total_votes) AS max_total_votes,                            -- total_votes ka maximum
    MIN(median_rating) AS min_median_rating,                        -- median_rating ka minimum
    MAX(median_rating) AS max_median_rating                         -- median_rating ka maximum
FROM ratings;                                                       -- ratings table

-- Q11. Which are the top 10 movies based on average rating?

WITH ranked_movies AS (                                             -- CTE: har movie ko rating ke hisaab se rank do
    SELECT
        m.title,                                                    -- movie ka naam
        r.avg_rating,                                               -- average rating
        RANK() OVER (ORDER BY r.avg_rating DESC) AS movie_rank      -- zyada rating = pehli rank (tie par same rank)
    FROM movies AS m                                                -- movies table
    INNER JOIN ratings AS r                                         -- ratings se jodo
        ON m.id = r.movie_id                                        -- movie id match
)
SELECT *                                                            -- saare columns
FROM ranked_movies                                                  -- CTE se
WHERE movie_rank <= 10;                                             -- sirf top 10 rank

-- Q12. Summarise the ratings table based on the movie counts by median ratings.
-- Order by is good to have

-- Note: data mein 74 rows ki median decimal hai (jaise 8.5). MySQL ke INT column mein ye round ho jaati hain, isliye ROUND() lagaya

SELECT
    CAST(ROUND(median_rating) AS INTEGER) AS median_rating,         -- median rating ko round karke integer banaya
    COUNT(movie_id) AS movie_count                                  -- us median wali movies
FROM ratings                                                        -- ratings table
GROUP BY CAST(ROUND(median_rating) AS INTEGER)                      -- median rating ke hisaab se group
ORDER BY median_rating;                                             -- 1 se 10 order

-- Q13. Which production house has produced the most number of hit movies (average rating > 8)??
-- Type your code below:

WITH hit_movies AS (                                                -- CTE: production house ke hit movies
    SELECT
        m.production_company,                                       -- production house
        COUNT(m.id) AS movie_count,                                 -- hit movies ki ginti
        RANK() OVER (ORDER BY COUNT(m.id) DESC) AS prod_company_rank -- zyada hit = pehli rank
    FROM movies AS m                                                -- movies table
    INNER JOIN ratings AS r                                         -- ratings se jodo
        ON m.id = r.movie_id                                        -- movie id match
    WHERE r.avg_rating > 8                                          -- hit movie = rating 8 se zyada
      AND m.production_company IS NOT NULL                          -- khaali company hatao
    GROUP BY m.production_company                                   -- company ke hisaab se group
)
SELECT *                                                            -- saare columns
FROM hit_movies                                                     -- CTE se
WHERE prod_company_rank = 1;                                        -- sirf number 1 (tie ho to dono aayenge)

-- Q14. How many movies released in each genre during March 2017 in the USA had more than 1,000 votes?

SELECT
    g.genre,                                                        -- genre ka naam
    COUNT(m.id) AS movie_count                                      -- us genre ki movies
FROM movies AS m                                                    -- movies table
INNER JOIN genre AS g ON m.id = g.movie_id                          -- genre se jodo
INNER JOIN ratings AS r ON m.id = r.movie_id                        -- ratings se jodo
WHERE m.year = 2017                                                 -- saal 2017
  AND strftime('%m', m.date_published) = '03'                       -- mahina March
  AND m.country LIKE '%USA%'                                        -- country mein USA
  AND r.total_votes > 1000                                          -- votes 1000 se zyada
GROUP BY g.genre                                                    -- genre ke hisaab se group
ORDER BY movie_count DESC;                                          -- zyada movies upar

-- Q15. Find movies of each genre that start with the word 'The' and which have an average rating > 8?

SELECT
    m.title,                                                        -- movie ka naam
    r.avg_rating,                                                   -- average rating
    g.genre                                                         -- genre
FROM movies AS m                                                    -- movies table
INNER JOIN genre AS g ON m.id = g.movie_id                          -- genre se jodo
INNER JOIN ratings AS r ON m.id = r.movie_id                        -- ratings se jodo
WHERE m.title LIKE 'The%'                                           -- title 'The' se start
  AND r.avg_rating > 8                                              -- rating 8 se zyada
ORDER BY r.avg_rating DESC;                                         -- zyada rating upar

-- ============================================================
-- Q16. Of the movies released between 1 April 2018 and
-- 1 April 2019, how many were given a median rating of 8?
-- ============================================================

SELECT
    COUNT(m.id) AS movie_count               -- Aisi movies ki total ginti
FROM movies AS m
INNER JOIN ratings AS r
    ON m.id = r.movie_id                     -- Movie aur rating ko jodo
WHERE date(m.date_published) >= '2018-04-01' -- Starting date
  AND date(m.date_published) <= '2019-04-01' -- Ending date
  AND r.median_rating = 8;                   -- Median rating exactly 8

  
-- ============================================================
-- Q17. Do German movies get more votes than Italian movies?
-- Hint: Find total votes for both German and Italian movies.
-- ============================================================

SELECT
    m.country,                               -- Country ka naam
    SUM(r.total_votes) AS total_votes        -- Total votes ka sum
FROM movies AS m
INNER JOIN ratings AS r
    ON m.id = r.movie_id                     -- Ratings se join
WHERE m.country LIKE '%Germany%'             -- German movies
   OR m.country LIKE '%Italy%'               -- Italian movies
GROUP BY m.country;                          -- Country-wise total votes


-- ============================================================
-- Q18. Which columns in the names table have null values?
-- ============================================================

SELECT
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS name_nulls,
    -- Name column mein NULL values

    SUM(CASE WHEN height IS NULL THEN 1 ELSE 0 END) AS height_nulls,
    -- Height column mein NULL values

    SUM(CASE WHEN date_of_birth IS NULL THEN 1 ELSE 0 END) AS date_of_birth_nulls,
    -- Date of birth mein NULL values

    SUM(CASE WHEN known_for_movies IS NULL THEN 1 ELSE 0 END) AS known_for_movies_nulls
    -- Known for movies mein NULL values

FROM names;

-- ============================================================
-- Q19. Who are the top three directors in the top three genres
-- whose movies have an average rating > 8?
-- ============================================================

WITH top_genres AS (
    SELECT
        g.genre,                              -- Genre ka naam
        COUNT(DISTINCT g.movie_id) AS movie_count
        -- Har genre mein hit movies ki ginti
    FROM genre AS g
    INNER JOIN ratings AS r
        ON g.movie_id = r.movie_id
    WHERE r.avg_rating > 8                    -- Sirf hit movies
    GROUP BY g.genre
    ORDER BY movie_count DESC
    LIMIT 3                                   -- Top 3 genres
)

SELECT
    n.name AS director_name,                  -- Director ka naam
    COUNT(DISTINCT dm.movie_id) AS movie_count
    -- Director ki qualifying movies ki ginti
FROM director_mapping AS dm
INNER JOIN names AS n
    ON dm.name_id = n.id                      -- Director ka naam nikalo
INNER JOIN genre AS g
    ON dm.movie_id = g.movie_id               -- Genre se jodo
INNER JOIN ratings AS r
    ON dm.movie_id = r.movie_id               -- Rating se jodo
INNER JOIN top_genres AS tg
    ON g.genre = tg.genre                     -- Sirf top 3 genres
WHERE r.avg_rating > 8                        -- Average rating > 8
GROUP BY n.id, n.name
ORDER BY movie_count DESC
LIMIT 3;                                      -- Top 3 directors


-- ============================================================
-- Q20. Who are the top two actors whose movies have
-- a median rating >= 8?
-- ============================================================

SELECT
    n.name AS actor_name,                     -- Actor ka naam
    COUNT(DISTINCT rm.movie_id) AS movie_count
    -- Actor ki movies ki ginti
FROM role_mapping AS rm
INNER JOIN names AS n
    ON rm.name_id = n.id                      -- Actor ka naam
INNER JOIN ratings AS r
    ON rm.movie_id = r.movie_id               -- Movie ki rating
WHERE rm.category = 'actor'                  -- Sirf actors
  AND r.median_rating >= 8                    -- Median rating 8 ya zyada
GROUP BY n.id, n.name
ORDER BY movie_count DESC
LIMIT 2;                                      -- Top 2 actors


-- ============================================================
-- Q21. Which are the top three production houses based on
-- the number of votes received by their movies?
-- ============================================================

WITH production_votes AS (
    SELECT
        m.production_company,                 -- Production house
        SUM(r.total_votes) AS vote_count      -- Total votes
    FROM movies AS m
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
    WHERE m.production_company IS NOT NULL
    GROUP BY m.production_company
),

ranked_companies AS (
    SELECT
        production_company,
        vote_count,
        RANK() OVER (ORDER BY vote_count DESC) AS prod_comp_rank
        -- Sabse zyada votes ko rank 1
    FROM production_votes
)

SELECT
    production_company,
    vote_count,
    prod_comp_rank
FROM ranked_companies
WHERE prod_comp_rank <= 3;                    -- Top 3 production houses


-- ============================================================
-- Q22. Rank actors with movies released in India based on
-- their average ratings. Which actor is at the top?
-- At least 5 Indian movies.
-- Weighted average; votes break ties.
-- ============================================================

WITH actor_ratings AS (
    SELECT
        n.name AS actor_name,                 -- Actor ka naam
        SUM(r.total_votes) AS total_votes,    -- Total votes
        COUNT(DISTINCT m.id) AS movie_count,  -- Indian movies ki ginti

        SUM(r.avg_rating * r.total_votes) /
        NULLIF(SUM(r.total_votes), 0) AS actor_avg_rating
        -- Weighted average rating
    FROM movies AS m
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
    INNER JOIN role_mapping AS rm
        ON m.id = rm.movie_id
    INNER JOIN names AS n
        ON rm.name_id = n.id
    WHERE m.country LIKE '%India%'            -- Indian movies
      AND rm.category = 'actor'               -- Sirf actors
    GROUP BY n.id, n.name
    HAVING COUNT(DISTINCT m.id) >= 5          -- Minimum 5 movies
)

SELECT
    actor_name,
    total_votes,
    movie_count,
    ROUND(actor_avg_rating, 2) AS actor_avg_rating,
    RANK() OVER (
        ORDER BY actor_avg_rating DESC, total_votes DESC
    ) AS actor_rank                            -- Rating aur votes se rank
FROM actor_ratings
ORDER BY actor_rank;

-- ============================================================
-- Q23. Find the top five actresses in Hindi movies released
-- in India based on average ratings.
-- At least 3 Indian movies; weighted average.
-- ============================================================

WITH actress_ratings AS (
    SELECT
        n.name AS actress_name,               -- Actress ka naam
        SUM(r.total_votes) AS total_votes,    -- Total votes
        COUNT(DISTINCT m.id) AS movie_count,  -- Movies ki ginti

        SUM(r.avg_rating * r.total_votes) /
        NULLIF(SUM(r.total_votes), 0) AS actress_avg_rating
        -- Weighted average rating
    FROM movies AS m
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
    INNER JOIN role_mapping AS rm
        ON m.id = rm.movie_id
    INNER JOIN names AS n
        ON rm.name_id = n.id
    WHERE m.country LIKE '%India%'            -- India ki movies
      AND m.languages LIKE '%Hindi%'          -- Hindi movies
      AND rm.category = 'actress'             -- Sirf actresses
    GROUP BY n.id, n.name
    HAVING COUNT(DISTINCT m.id) >= 3          -- Minimum 3 movies
)

SELECT
    actress_name,
    total_votes,
    movie_count,
    ROUND(actress_avg_rating, 2) AS actress_avg_rating,
    RANK() OVER (
        ORDER BY actress_avg_rating DESC, total_votes DESC
    ) AS actress_rank
FROM actress_ratings
ORDER BY actress_rank
LIMIT 5;                                      -- Top 5 actresses


-- ============================================================
-- Q24. Select thriller movies as per average rating and
-- classify them into the given categories.
-- ============================================================

SELECT
    m.title,                                  -- Movie ka naam
    r.avg_rating,                             -- Average rating

    CASE
        WHEN r.avg_rating > 8 THEN 'Superhit movies'
        -- 8 se zyada = Superhit

        WHEN r.avg_rating >= 7 AND r.avg_rating <= 8 THEN 'Hit movies'
        -- 7 se 8 tak = Hit

        WHEN r.avg_rating >= 5 AND r.avg_rating < 7 THEN 'One-time-watch movies'
        -- 5 se 7 se kam = One-time watch

        WHEN r.avg_rating < 5 THEN 'Flop movies'
        -- 5 se kam = Flop
    END AS movie_category

FROM movies AS m
INNER JOIN genre AS g
    ON m.id = g.movie_id
INNER JOIN ratings AS r
    ON m.id = r.movie_id
WHERE g.genre = 'Thriller'                    -- Sirf Thriller movies
ORDER BY r.avg_rating DESC;


-- ============================================================
-- Q25. What is the genre-wise running total and moving
-- average of the average movie duration?
-- ============================================================

WITH genre_duration AS (
    SELECT
        g.genre,                              -- Genre ka naam
        AVG(m.duration) AS avg_duration       -- Average duration
    FROM movies AS m
    INNER JOIN genre AS g
        ON m.id = g.movie_id
    GROUP BY g.genre
)

SELECT
    genre,
    ROUND(avg_duration, 2) AS avg_duration,

    ROUND(
        SUM(avg_duration) OVER (
            ORDER BY genre
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ), 2
    ) AS running_total_duration,
    -- Current genre tak ka cumulative total

    ROUND(
        AVG(avg_duration) OVER (
            ORDER BY genre
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_avg_duration
    -- Current aur pichhli 2 genre rows ka moving average

FROM genre_duration
ORDER BY genre;


-- ============================================================
-- Q26. Which are the five highest-grossing movies of each
-- year that belong to the top three genres?
-- ============================================================

WITH top_genres AS (
    SELECT
        genre,                                -- Genre ka naam
        COUNT(movie_id) AS movie_count        -- Total movies
    FROM genre
    GROUP BY genre
    ORDER BY movie_count DESC
    LIMIT 3                                   -- Top 3 genres
),

ranked_movies AS (
    SELECT
        g.genre,
        m.year,
        m.title AS movie_name,

        CAST(
            REPLACE(
                REPLACE(m.worlwide_gross_income, '$', ''),
                ',', ''
            ) AS INTEGER
        ) AS worldwide_gross_income,
        -- Dollar sign aur comma hata kar number banao

        RANK() OVER (
            PARTITION BY g.genre, m.year
            ORDER BY
                CAST(
                    REPLACE(
                        REPLACE(m.worlwide_gross_income, '$', ''),
                        ',', ''
                    ) AS INTEGER
                ) DESC
        ) AS movie_rank
        -- Har genre aur year ke andar ranking

    FROM movies AS m
    INNER JOIN genre AS g
        ON m.id = g.movie_id
    INNER JOIN top_genres AS tg
        ON g.genre = tg.genre
    WHERE m.worlwide_gross_income IS NOT NULL
)

SELECT
    genre,
    year,
    movie_name,
    worldwide_gross_income,
    movie_rank
FROM ranked_movies
WHERE movie_rank <= 5                     -- Har year ke top 5
ORDER BY genre, year, movie_rank;


-- ============================================================
-- Q27. Which are the top two production houses that have
-- produced the highest number of hits (median rating >= 8)
-- among multilingual movies?
-- ============================================================

WITH production_hits AS (
    SELECT
        m.production_company,                 -- Production house
        COUNT(DISTINCT m.id) AS movie_count   -- Hit movies ki ginti
    FROM movies AS m
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
    WHERE r.median_rating >= 8                -- Hit movie condition
      AND m.languages LIKE '%,%'              -- Multiple languages
      AND m.production_company IS NOT NULL
    GROUP BY m.production_company
)

SELECT
    production_company,
    movie_count,
    RANK() OVER (
        ORDER BY movie_count DESC
    ) AS prod_comp_rank
FROM production_hits
ORDER BY prod_comp_rank
LIMIT 2;                                      -- Top 2 production houses


-- ============================================================
-- Q28. Who are the top 3 actresses based on number of
-- Super Hit movies (average rating > 8) in drama genre?
-- ============================================================

WITH actress_hits AS (
    SELECT
        n.name AS actress_name,               -- Actress ka naam
        SUM(r.total_votes) AS total_votes,    -- Total votes

        COUNT(DISTINCT m.id) AS movie_count,
        -- Superhit drama movies ki ginti

        SUM(r.avg_rating * r.total_votes) /
        NULLIF(SUM(r.total_votes), 0) AS actress_avg_rating
        -- Weighted average rating

    FROM movies AS m
    INNER JOIN genre AS g
        ON m.id = g.movie_id
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
    INNER JOIN role_mapping AS rm
        ON m.id = rm.movie_id
    INNER JOIN names AS n
        ON rm.name_id = n.id
    WHERE g.genre = 'Drama'                   -- Sirf Drama
      AND r.avg_rating > 8                    -- Superhit condition
      AND rm.category = 'actress'             -- Sirf actresses
    GROUP BY n.id, n.name
)

SELECT
    actress_name,
    total_votes,
    movie_count,
    ROUND(actress_avg_rating, 2) AS actress_avg_rating,
    RANK() OVER (
        ORDER BY movie_count DESC
    ) AS actress_rank                         -- Movie count ke basis par rank
FROM actress_hits
ORDER BY actress_rank
LIMIT 3;                                      -- Top 3 actresses


-- ============================================================
-- Q29. Get details for top 9 directors based on number of movies:
-- Director id, Name, Number of movies, Average inter movie
-- duration in days, Average ratings, Total votes,
-- Min rating, Max rating, Total movie durations.
-- ============================================================

WITH director_movies AS (
    SELECT
        dm.name_id AS director_id,            -- Director ID
        n.name AS director_name,              -- Director ka naam
        m.id AS movie_id,
        m.date_published,
        m.duration,
        r.avg_rating,
        r.total_votes
    FROM director_mapping AS dm
    INNER JOIN names AS n
        ON dm.name_id = n.id
    INNER JOIN movies AS m
        ON dm.movie_id = m.id
    INNER JOIN ratings AS r
        ON m.id = r.movie_id
),

director_gaps AS (
    SELECT
        director_id,
        director_name,

        julianday(date_published) -
        julianday(
            LAG(date_published) OVER (
                PARTITION BY director_id
                ORDER BY date(date_published)
            )
        ) AS inter_movie_days
        -- Current aur previous movie ke beech ke days

    FROM director_movies
    WHERE date_published IS NOT NULL
),

average_gaps AS (
    SELECT
        director_id,
        AVG(inter_movie_days) AS avg_inter_movie_days
        -- Har director ka average gap
    FROM director_gaps
    GROUP BY director_id
),

director_stats AS (
    SELECT
        director_id,
        director_name,
        COUNT(DISTINCT movie_id) AS number_of_movies,
        AVG(avg_rating) AS avg_rating,
        SUM(total_votes) AS total_votes,
        MIN(avg_rating) AS min_rating,
        MAX(avg_rating) AS max_rating,
        SUM(duration) AS total_duration
    FROM director_movies
    GROUP BY director_id, director_name
)

SELECT
    ds.director_id,
    ds.director_name,
    ds.number_of_movies,
    ROUND(ag.avg_inter_movie_days, 2) AS avg_inter_movie_days,
    ROUND(ds.avg_rating, 2) AS avg_rating,
    ds.total_votes,
    ds.min_rating,
    ds.max_rating,
    ds.total_duration

FROM director_stats AS ds
LEFT JOIN average_gaps AS ag
    ON ds.director_id = ag.director_id
ORDER BY ds.number_of_movies DESC
LIMIT 9;                                      -- Top 9 directors
