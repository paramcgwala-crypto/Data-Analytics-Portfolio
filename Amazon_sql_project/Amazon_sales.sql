-- AMAZON INDIA SALES ANALYSIS | SQLite + DBeaver | Table: Amazon_Sale_Report
-- Objective: Revenue, orders, category, state aur cancellation ko SQL se analyze karna.

-- Q1. Dataset mein total kitni rows hain?
SELECT
    COUNT(*) AS total_rows            -- COUNT(*) saari rows gin leta hai
FROM Amazon_Sale_Report;              -- Original table

-- INSIGHT: Dataset ka size pata chalta hai. 128975 aana chahiye.
-- INTERVIEW: COUNT(*) kya karta hai? -> Total rows count karta hai.

-- Q2. Pehli 10 rows dekho.
SELECT *                              -- * matlab saare columns
FROM Amazon_Sale_Report
LIMIT 10;                             -- Sirf 10 rows dikhao

-- INSIGHT: Raw data dekh ke columns samajh aate hain.
-- INTERVIEW: LIMIT ka use? -> Rows ki limit lagane ke liye.

-- Q3. Unique orders kitne hain?
SELECT
    COUNT(DISTINCT "Order ID") AS unique_orders  -- Same Order ID ek baar hi gino
FROM Amazon_Sale_Report;

-- INSIGHT: Total rows aur unique orders alag hote hain, kyunki
-- ek order mein kai items ho sakte hain.
-- INTERVIEW: DISTINCT kya karta hai? -> Duplicate values hata deta hai.

-- Q4. Status wise kitne records hain?
SELECT
    Status,                           -- Order ka status
    COUNT(*) AS total_records         -- Har status ke records
FROM Amazon_Sale_Report
GROUP BY Status                       -- Same status ko ek group mein
ORDER BY total_records DESC;          -- Sabse zyada pehle

-- INSIGHT: Shipped, Delivered aur Cancelled ka distribution dikhta hai.
-- INTERVIEW: GROUP BY kya karta hai? -> Same values ko group karke
-- aggregate (COUNT/SUM) nikalne deta hai.

-- Q5. Missing (NULL) values check karo.
SELECT
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END)       AS null_amount, -- Amount khali
    SUM(CASE WHEN "ship-state" IS NULL THEN 1 ELSE 0 END) AS null_state   -- State khali
FROM Amazon_Sale_Report;

-- INSIGHT: Amount NULL zyadatar Cancelled orders mein hota hai.
-- Ye normal hai, galti nahi.
-- INTERVIEW: NULL aur 0 mein kya farak hai? -> NULL ka matlab value
-- hai hi nahi, 0 ek actual value hai.

-- Q6. Duplicate records check karo.
SELECT
    "Order ID", SKU, Qty, Amount,
    COUNT(*) AS duplicate_count       -- Ye combination kitni baar aaya
FROM Amazon_Sale_Report
GROUP BY "Order ID", SKU, Qty, Amount
HAVING COUNT(*) > 1;                  -- Sirf wo jo 1 se zyada baar aaye

-- INSIGHT: Sirf 6 duplicate groups hain, effect bahut chhota hai.
-- INTERVIEW: WHERE aur HAVING mein farak? -> WHERE group banne se
-- pehle filter karta hai, HAVING group banne ke baad.

-- Q7. State ki spelling check karo.
SELECT
    "ship-state",
    COUNT(*) AS total_records
FROM Amazon_Sale_Report
GROUP BY "ship-state"
ORDER BY "ship-state";

-- INSIGHT: Delhi / DELHI / delhi alag-alag dikhenge. Orissa, Rajshthan
-- jaise galat spelling bhi milengi. Ye Part 3 mein theek karenge.

-- Original table safe rahegi, nayi table sales_clean banegi.
-- LIKE SQLite mein capital/small letter ka farak nahi karta,
-- isliye 'delhi' LIKE se DELHI, Delhi, delhi teeno match hote hain.

-- Q8. Clean table banao.
DROP TABLE IF EXISTS sales_clean;     -- Purani table ho toh hata do

CREATE TABLE sales_clean AS
SELECT
    "Order ID" AS order_id,           -- Simple naam

    -- Date MM-DD-YY se YYYY-MM-DD banayi (SUBSTR text ka hissa kaat'ta hai)
    '20' || SUBSTR(Date,7,2) || '-' || SUBSTR(Date,1,2) || '-' || SUBSTR(Date,4,2) AS order_date,
    -- Sirf month nikala: YYYY-MM
    '20' || SUBSTR(Date,7,2) || '-' || SUBSTR(Date,1,2) AS order_month,

    -- Status ko simple groups mein badla
    CASE
        WHEN Status LIKE 'Cancelled%'                 THEN 'Cancelled'
        WHEN Status LIKE 'Pending%'                   THEN 'Pending'
        WHEN Status LIKE 'Shipped - Return%'          THEN 'Returned/Lost'
        WHEN Status LIKE 'Shipped - Rejected%'        THEN 'Returned/Lost'
        WHEN Status LIKE 'Shipped - Lost%'            THEN 'Returned/Lost'
        WHEN Status LIKE 'Shipped - Damaged%'         THEN 'Returned/Lost'
        WHEN Status = 'Shipped - Delivered to Buyer'  THEN 'Delivered'
        ELSE 'Shipped'                                -- Baaki sab shipped
    END AS status_group,

    Fulfilment            AS fulfilment,        -- Amazon ya Merchant
    "ship-service-level"  AS service_level,     -- Standard ya Expedited
    Category              AS category,
    Size                  AS size,
    SKU                   AS sku,
    Qty                   AS qty,
    COALESCE(Amount, 0)   AS amount,            -- NULL amount ko 0 banaya

    -- B2B column 1/True ho toh B2B, warna B2C
    CASE
        WHEN CAST(B2B AS TEXT) IN ('1','True','TRUE','true') THEN 'B2B'
        ELSE 'B2C'
    END AS customer_type,

    -- State ki spelling theek ki
    CASE
        WHEN "ship-state" LIKE 'delhi'               THEN 'DELHI'
        WHEN "ship-state" LIKE 'new delhi'           THEN 'DELHI'
        WHEN "ship-state" LIKE 'rajasthan'           THEN 'RAJASTHAN'
        WHEN "ship-state" LIKE 'rajshthan'           THEN 'RAJASTHAN'
        WHEN "ship-state" LIKE 'rajsthan'            THEN 'RAJASTHAN'
        WHEN "ship-state" = 'RJ'                     THEN 'RAJASTHAN'
        WHEN "ship-state" LIKE 'odisha'              THEN 'ODISHA'
        WHEN "ship-state" LIKE 'orissa'              THEN 'ODISHA'
        WHEN "ship-state" LIKE 'punjab%'             THEN 'PUNJAB'
        WHEN "ship-state" = 'PB'                     THEN 'PUNJAB'
        WHEN "ship-state" LIKE 'puducherry'          THEN 'PUDUCHERRY'
        WHEN "ship-state" LIKE 'pondicherry'         THEN 'PUDUCHERRY'
        WHEN "ship-state" LIKE 'bihar'               THEN 'BIHAR'
        WHEN "ship-state" LIKE 'goa'                 THEN 'GOA'
        WHEN "ship-state" LIKE 'gujarat'             THEN 'GUJARAT'
        WHEN "ship-state" LIKE 'chandigarh'          THEN 'CHANDIGARH'
        WHEN "ship-state" LIKE 'arunachal pradesh'   THEN 'ARUNACHAL PRADESH'
        WHEN "ship-state" = 'AR'                     THEN 'ARUNACHAL PRADESH'
        WHEN "ship-state" LIKE 'manipur'             THEN 'MANIPUR'
        WHEN "ship-state" LIKE 'meghalaya'           THEN 'MEGHALAYA'
        WHEN "ship-state" LIKE 'mizoram'             THEN 'MIZORAM'
        WHEN "ship-state" LIKE 'nagaland'            THEN 'NAGALAND'
        WHEN "ship-state" = 'NL'                     THEN 'NAGALAND'
        WHEN "ship-state" LIKE 'sikkim'              THEN 'SIKKIM'
        WHEN "ship-state" LIKE 'andaman%'            THEN 'ANDAMAN & NICOBAR'
        ELSE COALESCE("ship-state", 'UNKNOWN')       -- State khali ho toh UNKNOWN
    END AS state
FROM Amazon_Sale_Report;

-- INSIGHT: Original table touch nahi hui. CASE WHEN se status aur
-- state standardize hue, COALESCE se NULL amount 0 hua.
-- INTERVIEW: CASE WHEN aur COALESCE kya hain? -> CASE WHEN if-else
-- jaisa hai, COALESCE pehli non-NULL value deta hai.

-- Q9. Original vs cleaned rows aur unique states.
SELECT
    (SELECT COUNT(*) FROM Amazon_Sale_Report)       AS original_rows,
    (SELECT COUNT(*) FROM sales_clean)              AS cleaned_rows,
    (SELECT COUNT(DISTINCT state) FROM sales_clean) AS unique_states;

-- INSIGHT: Rows same rahengi (128975), states 38 aane chahiye.
-- Ye check hai ki cleaning mein koi row kho nahi gayi.

-- Valid sale = Delivered ya Shipped.
-- Cancelled, Pending, Returned/Lost ko revenue mein nahi gina.

-- Q10. Overall KPIs (total orders, units, revenue).
SELECT
    COUNT(DISTINCT order_id) AS total_orders,  -- Unique orders
    SUM(qty)                 AS units_sold,    -- Kul items bike
    ROUND(SUM(amount), 0)    AS total_revenue  -- Kul kamai (INR)
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped');  -- Sirf valid sales

-- INSIGHT: Management ko ek nazar mein business size mil jata hai.
-- INTERVIEW: KPI kya hai? -> Key Performance Indicator, business ka
-- main number (jaise revenue, orders).

-- Q11. Category wise revenue.
SELECT
    category,
    SUM(qty)              AS units_sold,
    ROUND(SUM(amount), 0) AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY category                     -- Har category ka alag total
ORDER BY revenue DESC;                -- Sabse zyada revenue pehle

-- INSIGHT: Set aur kurta milke zyadatar revenue laate hain.
-- Inventory aur marketing yahin focus karni chahiye.

-- Q12. Monthly revenue trend.
SELECT
    order_month,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(amount), 0)    AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY order_month
ORDER BY order_month;                 -- Month ke order mein

-- INSIGHT: March mein sirf 1 din ka data hai, isliye April-June
-- compare karo. Revenue April se June tak girta hua dikhta hai.

-- Q13. Top 10 states by revenue.
SELECT
    state,
    ROUND(SUM(amount), 0) AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY state
ORDER BY revenue DESC
LIMIT 10;                             -- Sirf top 10

-- INSIGHT: Maharashtra aur Karnataka sabse upar hain.
-- Regional marketing aur delivery planning mein kaam aata hai.

-- Q14. Top 10 SKUs (products) by revenue.
SELECT
    sku,
    SUM(qty)              AS units_sold,
    ROUND(SUM(amount), 0) AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY sku
ORDER BY revenue DESC
LIMIT 10;

-- INSIGHT: Best-selling products pata chalte hain, unka stock hamesha
-- rakhna chahiye.

-- Q15. Popular sizes.
SELECT
    size,
    SUM(qty) AS units_sold
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY size
ORDER BY units_sold DESC;

-- INSIGHT: M, L, XL sabse zyada bikte hain. Inventory planning mein
-- inhi sizes ka stock zyada rakho.

-- Q16. B2B vs B2C customers.
SELECT
    customer_type,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(amount), 0)    AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
GROUP BY customer_type;

-- INSIGHT: Business customers aur normal customers ka contribution
-- pata chalta hai. B2C zyada hone ka matlab zyadatar normal log kharidte hain.

-- Q17. Price range wise sales.
SELECT
    CASE                                      -- Amount ko ranges mein baata
        WHEN amount < 400  THEN 'Below 400'
        WHEN amount < 700  THEN '400-699'
        WHEN amount < 1000 THEN '700-999'
        ELSE '1000 and above'
    END AS price_range,
    COUNT(*)              AS total_records,
    ROUND(SUM(amount), 0) AS revenue
FROM sales_clean
WHERE status_group IN ('Delivered', 'Shipped')
  AND amount > 0                              -- Zero amount hata do
GROUP BY price_range
ORDER BY revenue DESC;

-- INSIGHT: Kis price range se sabse zyada kamai hoti hai pata chalta hai.
-- INTERVIEW: CASE WHEN ka use? -> Condition ke hisaab se alag label dena.

-- Q18. Amazon vs Merchant fulfilment: cancellation %.
SELECT
    fulfilment,
    COUNT(*) AS total_records,
    SUM(CASE WHEN status_group = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_records,
    ROUND(100.0 * SUM(CASE WHEN status_group = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_percentage
FROM sales_clean                              -- Yahan saari rows (cancelled bhi)
GROUP BY fulfilment;

-- INSIGHT: Merchant fulfilment mein cancellation Amazon se zyada hai
-- (~17.5% vs ~12.8%). Merchant process investigate karna chahiye.
-- INTERVIEW: Percentage kaise nikalte hain? -> 100 * part / total.

-- Q19. Category wise cancellation %.
SELECT
    category,
    COUNT(*) AS total_records,
    ROUND(100.0 * SUM(CASE WHEN status_group = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_percentage
FROM sales_clean
GROUP BY category
HAVING COUNT(*) >= 100                        -- Bahut chhoti categories hata do
ORDER BY cancel_percentage DESC;

-- INSIGHT: Kis category mein sabse zyada cancel hota hai pata chalta hai.
-- Management product issue investigate kar sakti hai.
-- INTERVIEW: Yahan HAVING kyun? -> Group banne ke baad condition lagani thi.

-- Q20. Shipping type wise cancellation % (Standard vs Expedited).
SELECT
    service_level,
    COUNT(*) AS total_records,
    ROUND(100.0 * SUM(CASE WHEN status_group = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_percentage
FROM sales_clean
GROUP BY service_level;

-- INSIGHT: Kaunsi shipping type mein cancel zyada hota hai pata chalta hai.
-- Delivery process improve karne mein help milti hai.

-- FINAL INSIGHTS (apne output dekh ke 5 lines likho):
-- 1. Total revenue aur orders kitne hain?
-- 2. Top category aur top state kaun si hai?
-- 3. Kaunsa month best raha?
-- 4. Amazon vs Merchant mein cancellation kiska kam hai?
-- 5. Recommendation: kis category/state pe focus karna chahiye?
