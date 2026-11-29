
-- ============================================================
-- PROJECT: AMAZON INDIA SALES ANALYSIS
-- ROLE: FRESHER DATA ANALYST
-- TOOL: SQLITE + DBEAVER
-- DATASET: Amazon_Sale_Report
--
-- OBJECTIVE:
-- Amazon sales data ko SQL se analyze karna.
-- Revenue, orders, category, state aur cancellation samajhna.
--
-- PROJECT FLOW:
-- 1. DATA UNDERSTANDING
-- 2. DATA QUALITY CHECK
-- 3. DATA CLEANING
-- 4. INDEXES & VIEWS
-- 5. BUSINESS ANALYSIS
-- 6. ADVANCED SQL
-- 7. FINAL BUSINESS INSIGHTS
-- ============================================================


-- ============================================================
-- PART 1: DATA UNDERSTANDING
-- Concepts: SELECT, COUNT, DISTINCT, LIMIT, GROUP BY, ORDER BY
-- ============================================================


-- Q1. Dataset mein total kitni rows hain?

SELECT
    COUNT(*) AS total_rows              -- COUNT(*) total rows count karta hai
FROM Amazon_Sale_Report;                -- Source table select karta hai

-- INSIGHT:
-- Dataset ka total size pata chalega.
-- Expected original rows: 128975.
-- INTERVIEW: COUNT(*) kya karta hai?


-- Q2. Table ke saare columns aur data types dekho.

PRAGMA table_info(Amazon_Sale_Report);  -- Table ka structure show karta hai

-- INSIGHT:
-- Analysis se pehle columns aur data types samajhna zaroori hai.
-- INTERVIEW: Database schema kya hota hai?


-- Q3. Dataset ki first 10 rows dekho.

SELECT *                                 -- Saare columns select karta hai
FROM Amazon_Sale_Report                  -- Source table
LIMIT 10;                                -- Sirf 10 rows show karta hai

-- INSIGHT:
-- Raw data ka sample dekhkar columns samajh sakte hain.
-- INTERVIEW: LIMIT ka use kya hai?


-- Q4. Dataset mein unique orders kitne hain?

SELECT
    COUNT(DISTINCT "Order ID") AS unique_orders  -- Duplicate IDs ko ek baar count
FROM Amazon_Sale_Report;

-- INSIGHT:
-- Total records aur unique orders alag ho sakte hain.
-- INTERVIEW: DISTINCT ka use kya hai?


-- Q5. Order status ke according records count karo.

SELECT
    Status,                              -- Order status show karta hai
    COUNT(*) AS total_records            -- Har status ke records count
FROM Amazon_Sale_Report
GROUP BY Status                          -- Same status ko group karta hai
ORDER BY total_records DESC;             -- Highest count first

-- INSIGHT:
-- Delivered, cancelled aur shipped orders ka distribution milega.
-- INTERVIEW: GROUP BY aur ORDER BY kya karte hain?


-- Q6. Category-wise records count karo.

SELECT
    Category,                            -- Product category
    COUNT(*) AS total_records            -- Category ke total records
FROM Amazon_Sale_Report
GROUP BY Category
ORDER BY total_records DESC;

-- INSIGHT:
-- Dataset mein kis category ke records zyada hain, pata chalega.
-- Zyada records ka matlab highest revenue nahi hota.


-- Q7. Size-wise product records check karo.

SELECT
    Size,                                -- Product size
    COUNT(*) AS total_records            -- Size ke records count
FROM Amazon_Sale_Report
GROUP BY Size
ORDER BY total_records DESC;

-- INSIGHT:
-- Popular product sizes identify kar sakte hain.
-- Inventory planning mein useful hai.


-- Q8. Fulfilment methods check karo.

SELECT
    Fulfilment,                          -- Fulfilment method
    COUNT(*) AS total_records            -- Total records
FROM Amazon_Sale_Report
GROUP BY Fulfilment;

-- INSIGHT:
-- Amazon aur Merchant fulfilment ka distribution milega.
-- Aage dono ki cancellation performance compare karenge.


-- ============================================================
-- PART 2: DATA QUALITY CHECK
-- Concepts: IS NULL, CASE WHEN, WHERE, HAVING, TRIM, UPPER
-- ============================================================


-- Q9. Important columns mein NULL values check karo.

SELECT
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS null_amount, -- Missing amount
    SUM(CASE WHEN "ship-city" IS NULL THEN 1 ELSE 0 END) AS null_city, -- Missing city
    SUM(CASE WHEN "ship-state" IS NULL THEN 1 ELSE 0 END) AS null_state, -- Missing state
    SUM(CASE WHEN "Courier Status" IS NULL THEN 1 ELSE 0 END) AS null_courier -- Missing courier
FROM Amazon_Sale_Report;

-- INSIGHT:
-- Missing values identify hongi.
-- Ye revenue aur geographical analysis affect kar sakti hain.
-- INTERVIEW: NULL aur 0 mein difference?


-- Q10. Amount NULL kin order statuses mein hai?

SELECT
    Status,                              -- Order ka status
    COUNT(*) AS null_amount_records      -- NULL amount records count
FROM Amazon_Sale_Report
WHERE Amount IS NULL                    -- Sirf NULL amount filter
GROUP BY Status
ORDER BY null_amount_records DESC;

-- INSIGHT:
-- NULL amount kis status mein zyada hai pata chalega.
-- INTERVIEW: WHERE clause kya karta hai?


-- Q11. Duplicate records identify karo.

SELECT
    "Order ID",                          -- Order ID
    SKU,                                 -- Product SKU
    Date,                                -- Order date
    Status,                              -- Order status
    Qty,                                 -- Quantity
    Amount,                              -- Amount
    COUNT(*) AS duplicate_count          -- Same combination count
FROM Amazon_Sale_Report
GROUP BY
    "Order ID", SKU, Date, Status, Qty, Amount -- Same values group
HAVING COUNT(*) > 1;                     -- Sirf repeated groups

-- INSIGHT:
-- Duplicate records identify honge.
-- Duplicate data revenue aur order count ko inflate kar sakta hai.
-- INTERVIEW: HAVING aur WHERE mein difference?


-- Q12. State names ki spelling check karo.

SELECT
    UPPER(TRIM("ship-state")) AS state_name, -- Spaces remove, uppercase
    COUNT(*) AS total_records                -- Records count
FROM Amazon_Sale_Report
GROUP BY UPPER(TRIM("ship-state"))
ORDER BY state_name;

-- INSIGHT:
-- RJ, RAJSHTHAN aur RAJASTHAN alag values ho sakti hain.
-- Standardization zaroori hai.


-- Q13. Zero quantity wale records identify karo.

SELECT
    Status,                              -- Order status
    COUNT(*) AS zero_qty_records         -- Zero quantity records count
FROM Amazon_Sale_Report
WHERE Qty = 0                            -- Quantity zero filter
GROUP BY Status
ORDER BY zero_qty_records DESC;

-- INSIGHT:
-- Zero quantity records investigate karne honge.
-- Har record ko automatically delete nahi karna chahiye.


-- ============================================================
-- PART 3: DATA CLEANING
-- Concepts: CREATE TABLE, CTE, ROW_NUMBER, CASE, COALESCE,
-- SUBSTR, CAST, TRIM, UPPER
-- ============================================================


-- Q14. Purani cleaned table remove karo.

DROP TABLE IF EXISTS sales_clean;        -- Table exist ho toh remove


-- Q15. New cleaned table create karo.

CREATE TABLE sales_clean AS               -- New table create

WITH ranked AS (                          -- CTE start

    SELECT
        *,                                -- Saare original columns

        ROW_NUMBER() OVER (               -- Har duplicate ko number

            PARTITION BY                  -- Same records ka group
                "Order ID",
                SKU,
                Date,
                Status,
                Qty,
                Amount

            ORDER BY "index"              -- Original index ke order mein

        ) AS rn                           -- Row number ka naam

    FROM Amazon_Sale_Report               -- Original table

)

SELECT
    "index" AS row_id,                    -- Original row ID
    "Order ID" AS order_id,               -- Order ID ka simple naam

    -- Date MM-DD-YY se YYYY-MM-DD banayi.
    '20' || SUBSTR(Date,7,2) || '-' ||
    SUBSTR(Date,1,2) || '-' ||
    SUBSTR(Date,4,2) AS order_date,       -- Cleaned date

    -- Month alag column mein nikala.
    '20' || SUBSTR(Date,7,2) || '-' ||
    SUBSTR(Date,1,2) AS order_month,      -- Year-month format

    Status AS status_raw,                -- Original status preserve

    -- Different statuses ko simple groups mein convert kiya.
    CASE
        WHEN Status LIKE 'Cancelled%' THEN 'Cancelled' -- Cancelled group

        WHEN Status IN (
            'Shipped - Returned to Seller',
            'Shipped - Returning to Seller',
            'Shipped - Rejected by Buyer'
        ) THEN 'Returned'                 -- Return group

        WHEN Status IN (
            'Shipped - Lost in Transit',
            'Shipped - Damaged'
        ) THEN 'Lost/Damaged'             -- Lost/damaged group

        WHEN Status = 'Shipped - Delivered to Buyer'
        THEN 'Delivered'                  -- Delivered group

        WHEN Status LIKE 'Pending%'
        THEN 'Pending'                    -- Pending group

        ELSE 'In Transit'                 -- Baaki shipping statuses
    END AS status_group,

    Fulfilment AS fulfilment,             -- Fulfilment column
    "ship-service-level" AS ship_service_level, -- Shipping type
    Style AS style,                       -- Product style
    SKU AS sku,                           -- Product SKU

    CASE                                  -- Category standardization
        WHEN LOWER(Category) = 'kurta' THEN 'Kurta' -- Lowercase fix
        ELSE Category                    -- Baaki original values
    END AS category,

    Size AS size,                         -- Product size
    "Courier Status" AS courier_status,   -- Courier status
    Qty AS qty,                           -- Quantity

    COALESCE(Amount, 0) AS amount,        -- NULL amount ko 0

    UPPER(TRIM("ship-city")) AS city,     -- City clean

    CASE UPPER(TRIM("ship-state"))       -- State standardization

        WHEN 'NEW DELHI' THEN 'DELHI'     -- Delhi correction
        WHEN 'RJ' THEN 'RAJASTHAN'        -- Rajasthan correction
        WHEN 'RAJSHTHAN' THEN 'RAJASTHAN' -- Spelling correction
        WHEN 'RAJSTHAN' THEN 'RAJASTHAN'  -- Spelling correction
        WHEN 'ORISSA' THEN 'ODISHA'       -- Odisha correction
        WHEN 'NL' THEN 'NAGALAND'         -- Nagaland correction
        WHEN 'PB' THEN 'PUNJAB'           -- Punjab correction
        WHEN 'PUNJAB/MOHALI/ZIRAKPUR' THEN 'PUNJAB' -- Standard name
        WHEN 'AR' THEN 'ARUNACHAL PRADESH' -- State correction
        WHEN 'PONDICHERRY' THEN 'PUDUCHERRY' -- Name correction
        WHEN 'APO' THEN 'ARMY POST OFFICE' -- APO mapping

        ELSE COALESCE(
            UPPER(TRIM("ship-state")),
            'UNKNOWN'
        )                                -- Baaki state values
    END AS state,

    CAST("ship-postal-code" AS INTEGER) AS pin_code, -- Postal code type

    CASE
        WHEN CAST(B2B AS TEXT) IN ('True','true','TRUE','1')
        THEN 'B2B'                       -- Business customer
        ELSE 'B2C'                       -- Normal customer
    END AS customer_type

FROM ranked
WHERE rn = 1;                            -- Duplicate group ki first row


-- INSIGHT:
-- Original table safe rahegi aur cleaned table alag banegi.
-- ROW_NUMBER se duplicate combinations identify kiye.
-- COALESCE missing amount ko 0 banata hai.
-- CASE WHEN se categories aur states standardize kiye.
-- INTERVIEW: CTE, ROW_NUMBER aur COALESCE kya hain?


-- Q16. Original aur cleaned rows compare karo.

SELECT
    (SELECT COUNT(*) FROM Amazon_Sale_Report) AS original_rows, -- Raw rows
    (SELECT COUNT(*) FROM sales_clean) AS cleaned_rows;        -- Clean rows

-- INSIGHT:
-- Cleaning se pehle aur baad records compare honge.
-- Duplicate removal ka impact pata chalega.


-- Q17. Cleaned data ki date range check karo.

SELECT
    MIN(order_date) AS first_date,       -- Sabse purani date
    MAX(order_date) AS last_date,        -- Sabse latest date
    COUNT(DISTINCT order_date) AS total_days -- Unique dates
FROM sales_clean;

-- INSIGHT:
-- Dataset ki date coverage pata chalegi.
-- March mein sirf ek din ka data hai.


-- Q18. Cleaned table mein unique states count karo.

SELECT
    COUNT(DISTINCT state) AS unique_states -- Unique states count
FROM sales_clean;

-- INSIGHT:
-- Standardization ke baad unique state values check hongi.


-- Q19. Cleaned table ka sample dekho.

SELECT *
FROM sales_clean
LIMIT 10;                                -- First 10 cleaned records

-- INSIGHT:
-- Cleaning ke baad data manually verify karna zaroori hai.


-- ============================================================
-- PART 4: INDEXES AND VIEWS
-- Concepts: CREATE INDEX, CREATE VIEW, DROP VIEW
-- ============================================================


-- Q20. Date par index create karo.

CREATE INDEX IF NOT EXISTS idx_sales_date
ON sales_clean(order_date);              -- Date search optimize


-- Q21. State par index create karo.

CREATE INDEX IF NOT EXISTS idx_sales_state
ON sales_clean(state);                   -- State search optimize


-- Q22. Category par index create karo.

CREATE INDEX IF NOT EXISTS idx_sales_category
ON sales_clean(category);                -- Category search optimize


-- Q23. Status par index create karo.

CREATE INDEX IF NOT EXISTS idx_sales_status
ON sales_clean(status_group);             -- Status search optimize

-- INSIGHT:
-- Index frequently filtered columns par performance improve kar sakta hai.
-- INTERVIEW: Index kya hota hai?


-- Q24. Valid sales ka view create karo.

DROP VIEW IF EXISTS vw_valid_sales;       -- Existing view remove

CREATE VIEW vw_valid_sales AS             -- New view create

SELECT *
FROM sales_clean
WHERE status_group IN (
    'Delivered',
    'In Transit',
    'Pending'
);                                       -- Selected valid statuses

-- INSIGHT:
-- Cancelled, Returned aur Lost/Damaged exclude kiye.
-- Ab valid sales analysis ke liye reusable view ready hai.
-- INTERVIEW: View kya hota hai?


-- Q25. Valid sales ka total count aur revenue.

SELECT
    COUNT(*) AS valid_records,            -- Valid records count
    ROUND(SUM(amount), 0) AS total_revenue -- Total amount
FROM vw_valid_sales;

-- INSIGHT:
-- Valid sales ka initial revenue snapshot milega.


-- ============================================================
-- PART 5: BUSINESS ANALYSIS
-- Concepts: SUM, AVG, COUNT, GROUP BY, CASE, ORDER BY,
-- Aggregate Functions, Conditional Aggregation
-- ============================================================


-- Q26. Overall business KPIs calculate karo.

SELECT
    COUNT(DISTINCT order_id) AS total_orders, -- Unique orders
    SUM(qty) AS units_sold,                   -- Total units
    ROUND(SUM(amount), 0) AS total_revenue,   -- Total revenue

    ROUND(
        1.0 * SUM(amount) / COUNT(DISTINCT order_id), 2
    ) AS avg_order_value                     -- Revenue / Orders

FROM vw_valid_sales;

-- INSIGHT:
-- Management ko total orders, units, revenue aur AOV milega.
-- INTERVIEW: KPI aur AOV kya hain?


-- Q27. Order status ka percentage distribution.

SELECT
    status_group,                            -- Status name
    COUNT(*) AS total_records,               -- Status count

    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (), 2
    ) AS percentage                          -- Total mein percentage

FROM sales_clean
GROUP BY status_group
ORDER BY total_records DESC;

-- INSIGHT:
-- Delivered, cancelled aur returned records ka percentage milega.
-- INTERVIEW: OVER() kya karta hai?


-- Q28. Category-wise revenue analysis.

SELECT
    category,                                -- Product category
    SUM(qty) AS units_sold,                  -- Total units
    ROUND(SUM(amount), 0) AS revenue,        -- Category revenue

    ROUND(
        100.0 * SUM(amount) /
        SUM(SUM(amount)) OVER (), 2
    ) AS revenue_share,                      -- Total revenue share

    ROUND(AVG(amount), 0) AS average_amount  -- Average amount

FROM vw_valid_sales
GROUP BY category
ORDER BY revenue DESC;

-- INSIGHT:
-- Highest revenue generating category identify hogi.
-- Inventory aur marketing decisions mein help milegi.


-- Q29. Category-wise cancellation aur return percentage.

SELECT
    category,                                -- Category
    COUNT(*) AS total_records,               -- Total records

    ROUND(
        100.0 * SUM(status_group = 'Cancelled') /
        COUNT(*), 2
    ) AS cancellation_percentage,            -- Cancel percentage

    ROUND(
        100.0 * SUM(status_group = 'Returned') /
        COUNT(*), 2
    ) AS return_percentage                   -- Return percentage

FROM sales_clean
GROUP BY category
ORDER BY cancellation_percentage DESC;

-- INSIGHT:
-- High cancellation wali categories identify hongi.
-- Management product issues investigate kar sakti hai.


-- Q30. Monthly revenue trend.

SELECT
    order_month,                             -- Month
    COUNT(DISTINCT order_date) AS active_days, -- Available days
    COUNT(DISTINCT order_id) AS total_orders,  -- Orders
    ROUND(SUM(amount), 0) AS revenue           -- Monthly revenue

FROM vw_valid_sales
GROUP BY order_month
ORDER BY order_month;

-- INSIGHT:
-- Month-wise revenue comparison hoga.
-- March ka sirf ek din ka data hai, isliye April-June compare karo.


-- Q31. Top 10 revenue generating states.

SELECT
    state,                                   -- State
    COUNT(DISTINCT order_id) AS total_orders, -- Unique orders
    ROUND(SUM(amount), 0) AS revenue         -- State revenue

FROM vw_valid_sales
GROUP BY state
ORDER BY revenue DESC
LIMIT 10;

-- INSIGHT:
-- Top revenue generating states identify hongi.
-- Regional business strategy ke liye useful hai.


-- Q32. Top 10 cities by revenue.

SELECT
    city,                                    -- City
    state,                                   -- State
    COUNT(DISTINCT order_id) AS total_orders, -- Orders
    ROUND(SUM(amount), 0) AS revenue         -- Revenue

FROM vw_valid_sales
GROUP BY city, state
ORDER BY revenue DESC
LIMIT 10;

-- INSIGHT:
-- High-demand cities identify hongi.
-- Marketing aur delivery planning mein useful hai.


-- Q33. Amazon vs Merchant fulfilment comparison.

SELECT
    fulfilment,                              -- Fulfilment method
    COUNT(*) AS total_records,               -- Total records
    ROUND(SUM(amount), 0) AS revenue,        -- Revenue

    ROUND(
        100.0 * SUM(status_group = 'Cancelled') /
        COUNT(*), 2
    ) AS cancellation_percentage,            -- Cancellation rate

    ROUND(
        100.0 * SUM(status_group = 'Returned') /
        COUNT(*), 2
    ) AS return_percentage                   -- Return rate

FROM sales_clean
GROUP BY fulfilment;

-- INSIGHT:
-- Dono fulfilment methods ki cancellation compare hogi.
-- Return data ki limitations ko dhyan mein rakhna.


-- Q34. B2B vs B2C revenue comparison.

SELECT
    customer_type,                           -- Customer segment
    COUNT(DISTINCT order_id) AS orders,      -- Unique orders
    ROUND(SUM(amount), 0) AS revenue,        -- Revenue
    ROUND(AVG(amount), 0) AS average_amount  -- Average amount

FROM vw_valid_sales
GROUP BY customer_type;

-- INSIGHT:
-- Business aur normal customers ka contribution pata chalega.


-- Q35. Expedited vs Standard shipping comparison.

SELECT
    ship_service_level,                      -- Shipping type
    COUNT(*) AS total_records,               -- Total records

    ROUND(
        100.0 * SUM(status_group = 'Cancelled') /
        COUNT(*), 2
    ) AS cancellation_percentage             -- Cancellation rate

FROM sales_clean
GROUP BY ship_service_level;

-- INSIGHT:
-- Shipping type ke according cancellation compare hogi.
-- Isse delivery process investigate kar sakte hain.


-- Q36. Most popular product sizes.

SELECT
    size,                                    -- Product size
    SUM(qty) AS units_sold,                  -- Units sold
    ROUND(SUM(amount), 0) AS revenue         -- Revenue

FROM vw_valid_sales
GROUP BY size
ORDER BY units_sold DESC;

-- INSIGHT:
-- Popular sizes identify hongi.
-- Inventory planning ke liye useful hai.


-- Q37. Week ke kis din zyada orders aate hain?

SELECT
    CASE STRFTIME('%w', order_date)          -- Weekday number

        WHEN '0' THEN 'Sunday'               -- 0 = Sunday
        WHEN '1' THEN 'Monday'               -- 1 = Monday
        WHEN '2' THEN 'Tuesday'              -- 2 = Tuesday
        WHEN '3' THEN 'Wednesday'            -- 3 = Wednesday
        WHEN '4' THEN 'Thursday'             -- 4 = Thursday
        WHEN '5' THEN 'Friday'               -- 5 = Friday
        WHEN '6' THEN 'Saturday'             -- 6 = Saturday

    END AS day_name,

    COUNT(DISTINCT order_id) AS total_orders, -- Orders count
    ROUND(SUM(amount), 0) AS revenue         -- Revenue

FROM vw_valid_sales
GROUP BY day_name
ORDER BY total_orders DESC;

-- INSIGHT:
-- Weekly purchasing patterns identify honge.
-- INTERVIEW: STRFTIME() kya karta hai?


-- Q38. Price range ke according sales analysis.

SELECT
    CASE
        WHEN amount < 400 THEN 'Below 400'   -- First range
        WHEN amount < 700 THEN '400-699'     -- Second range
        WHEN amount < 1000 THEN '700-999'    -- Third range
        ELSE '1000 and above'               -- Remaining range
    END AS price_range,

    COUNT(*) AS total_records,              -- Records count
    ROUND(SUM(amount), 0) AS revenue        -- Total revenue

FROM vw_valid_sales
WHERE amount > 0                            -- Positive amount only
GROUP BY price_range
ORDER BY revenue DESC;

-- INSIGHT:
-- Kaunsi price range zyada revenue generate karti hai pata chalega.
-- INTERVIEW: CASE WHEN kya karta hai?


-- ============================================================
-- PART 6: ADVANCED SQL - FRESHER INTERVIEW REVISION
-- Concepts: CTE, Subquery, ROW_NUMBER, RANK, LAG,
-- SUM OVER, AVG OVER, PARTITION BY
-- ============================================================


-- Q39. Monthly revenue growth calculate karo.

WITH monthly_sales AS (                     -- CTE start

    SELECT
        order_month,                        -- Month
        SUM(amount) AS revenue              -- Monthly revenue
    FROM vw_valid_sales
    WHERE order_month >= '2022-04'          -- March exclude
    GROUP BY order_month

)

SELECT
    order_month,                            -- Current month
    ROUND(revenue, 0) AS current_revenue,   -- Current revenue

    ROUND(
        LAG(revenue) OVER (ORDER BY order_month), 0
    ) AS previous_revenue,                  -- Previous month revenue

    ROUND(
        100.0 * (
            revenue - LAG(revenue) OVER (ORDER BY order_month)
        ) / LAG(revenue) OVER (ORDER BY order_month), 2
    ) AS growth_percentage                  -- Growth percentage

FROM monthly_sales
ORDER BY order_month;

-- INSIGHT:
-- Previous month ke comparison mein revenue growth pata chalegi.
-- INTERVIEW: CTE aur LAG() kya hain?


-- Q40. Daily revenue ka running total calculate karo.

WITH daily_sales AS (                       -- CTE start

    SELECT
        order_date,                         -- Date
        SUM(amount) AS daily_revenue        -- Daily revenue
    FROM vw_valid_sales
    GROUP BY order_date

)

SELECT
    order_date,                             -- Current date
    ROUND(daily_revenue, 0) AS daily_revenue, -- Daily sales

    ROUND(
        SUM(daily_revenue) OVER (ORDER BY order_date), 0
    ) AS running_total                      -- Cumulative revenue

FROM daily_sales
ORDER BY order_date;

-- INSIGHT:
-- Har date tak ka cumulative revenue pata chalega.
-- INTERVIEW: Running total kya hota hai?


-- Q41. Har state ki top category identify karo.

WITH category_sales AS (                    -- First CTE

    SELECT
        state,                              -- State
        category,                           -- Category
        SUM(amount) AS revenue              -- Revenue
    FROM vw_valid_sales
    GROUP BY state, category

),

ranked_sales AS (                           -- Second CTE

    SELECT
        state,                              -- State
        category,                           -- Category
        revenue,                            -- Revenue

        RANK() OVER (
            PARTITION BY state              -- Har state ki separate ranking
            ORDER BY revenue DESC           -- Highest revenue first
        ) AS ranking

    FROM category_sales

)

SELECT
    state,                                  -- State
    category,                               -- Top category
    ROUND(revenue, 0) AS revenue            -- Revenue

FROM ranked_sales
WHERE ranking = 1                           -- First rank only
ORDER BY revenue DESC;

-- INSIGHT:
-- Har state ki highest revenue category identify hogi.
-- INTERVIEW: PARTITION BY aur RANK() kya hain?


-- Q42. Har category ke Top 3 products identify karo.

WITH product_sales AS (                     -- CTE start

    SELECT
        category,                           -- Category
        SKU,                                -- Product SKU
        SUM(qty) AS units_sold,             -- Total units
        SUM(amount) AS revenue              -- Total revenue

    FROM vw_valid_sales
    GROUP BY category, SKU

),

ranked_products AS (                        -- Ranking CTE

    SELECT
        *,                                  -- Previous columns

        ROW_NUMBER() OVER (
            PARTITION BY category           -- Category-wise ranking
            ORDER BY revenue DESC           -- Highest revenue first
        ) AS ranking

    FROM product_sales

)

SELECT
    category,                               -- Category
    SKU,                                    -- Product
    units_sold,                             -- Units
    ROUND(revenue, 0) AS revenue,           -- Revenue
    ranking                                 -- Rank

FROM ranked_products
WHERE ranking <= 3                          -- Top 3 products
ORDER BY category, ranking;

-- INSIGHT:
-- Har category ke best-selling revenue products identify honge.
-- INTERVIEW: ROW_NUMBER() kya karta hai?


-- Q43. Average items per order calculate karo.

SELECT
    ROUND(AVG(items_per_order), 2) AS average_basket_size -- Average
FROM (

    SELECT
        order_id,                           -- Order ID
        COUNT(*) AS items_per_order         -- Order ke records

    FROM vw_valid_sales
    GROUP BY order_id

);

-- INSIGHT:
-- Ek order mein average kitne item records hain pata chalega.
-- INTERVIEW: Subquery kya hoti hai?


-- Q44. Category-wise monthly revenue compare karo.

SELECT
    category,                               -- Product category

    SUM(CASE
        WHEN order_month = '2022-04'
        THEN amount ELSE 0 END) AS april_revenue, -- April sales

    SUM(CASE
        WHEN order_month = '2022-05'
        THEN amount ELSE 0 END) AS may_revenue, -- May sales

    SUM(CASE
        WHEN order_month = '2022-06'
        THEN amount ELSE 0 END) AS june_revenue -- June sales

FROM vw_valid_sales
GROUP BY category
ORDER BY april_revenue DESC;

-- INSIGHT:
-- Har category ka monthly revenue side-by-side compare hoga.
-- INTERVIEW: Conditional aggregation kya hai?


-- Q45. Monthly cancellation trend calculate karo.

WITH monthly_status AS (                    -- CTE start

    SELECT
        order_month,                        -- Month
        COUNT(*) AS total_records,           -- Total records

        SUM(
            CASE WHEN status_group = 'Cancelled'
            THEN 1 ELSE 0 END
        ) AS cancelled_records              -- Cancelled records

    FROM sales_clean
    GROUP BY order_month

)

SELECT
    order_month,                            -- Month
    total_records,                          -- Total
    cancelled_records,                     -- Cancelled

    ROUND(
        100.0 * cancelled_records / total_records, 2
    ) AS cancellation_percentage            -- Cancellation rate

FROM monthly_status
ORDER BY order_month;

-- INSIGHT:
-- Month-wise cancellation rate identify hogi.
-- Management operational issues investigate kar sakti hai.


-- Q46. Products ko revenue ke according rank karo.

SELECT
    SKU,                                    -- Product SKU
    SUM(amount) AS revenue,                 -- Total revenue

    RANK() OVER (
        ORDER BY SUM(amount) DESC           -- Highest revenue first
    ) AS product_rank                       -- Revenue rank

FROM vw_valid_sales
GROUP BY SKU
ORDER BY product_rank
LIMIT 20;

-- INSIGHT:
-- Top revenue generating products identify honge.
-- INTERVIEW: RANK() aur ROW_NUMBER() mein difference?


-- Q47. Seven available dates ka moving average calculate karo.

WITH daily_sales AS (                       -- CTE start

    SELECT
        order_date,                         -- Date
        SUM(amount) AS revenue              -- Daily revenue
    FROM vw_valid_sales
    GROUP BY order_date

)

SELECT
    order_date,                             -- Current date
    ROUND(revenue, 0) AS daily_revenue,     -- Daily revenue

    ROUND(
        AVG(revenue) OVER (
            ORDER BY order_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ), 0
    ) AS moving_average                     -- Last 7 available rows ka average

FROM daily_sales
ORDER BY order_date;

-- INSIGHT:
-- Revenue fluctuations smooth karke trend samajhne mein help milegi.
-- INTERVIEW: AVG() OVER() kya karta hai?


-- ============================================================
-- PART 7: FINAL BUSINESS SUMMARY
-- Objective: Management ko final result dena.
-- ============================================================


-- Q48. Final business performance summary.

SELECT

    (SELECT COUNT(DISTINCT order_id)
     FROM vw_valid_sales) AS total_orders,  -- Unique orders

    (SELECT ROUND(SUM(amount), 0)
     FROM vw_valid_sales) AS total_revenue, -- Total revenue

    (SELECT SUM(qty)
     FROM vw_valid_sales) AS total_units,   -- Total units

    (SELECT category
     FROM vw_valid_sales
     GROUP BY category
     ORDER BY SUM(amount) DESC
     LIMIT 1) AS top_category,              -- Highest revenue category

    (SELECT state
     FROM vw_valid_sales
     GROUP BY state
     ORDER BY SUM(amount) DESC
     LIMIT 1) AS top_state,                 -- Highest revenue state

    (SELECT ROUND(
        100.0 * SUM(status_group = 'Cancelled') / COUNT(*), 2
     )
     FROM sales_clean) AS cancellation_rate, -- Overall cancellation

    (SELECT ROUND(
        100.0 * SUM(status_group = 'Returned') / COUNT(*), 2
     )
     FROM sales_clean) AS return_rate;       -- Overall return rate


-- ============================================================
-- FINAL BUSINESS INSIGHTS:
--
-- 1. Total revenue aur order performance identify karna.
-- 2. Highest revenue generating category identify karna.
-- 3. Top performing states aur cities identify karna.
-- 4. Monthly revenue trends investigate karna.
-- 5. Cancellation aur return issues identify karna.
-- 6. Fulfilment performance compare karna.
-- 7. Inventory aur marketing recommendations dena.
--
-- PROJECT COMPLETED
-- AMAZON INDIA E-COMMERCE SALES ANALYSIS
-- ============================================================
