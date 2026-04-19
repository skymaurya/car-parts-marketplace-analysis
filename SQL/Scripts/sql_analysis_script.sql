

/* ============================================================
   🚗 CAR PARTS MARKETPLACE ANALYSIS SCRIPT
   ============================================================ */


/* ============================================================
   0. DATA OVERVIEW
   ============================================================ */

-- Total listings
SELECT COUNT(*) AS total_listings
FROM analysis.applications_enriched;

/*
output:
~95K  total listing
*/

--==============================================================================================

-- Total distinct car parts

SELECT COUNT(DISTINCT category_name)
FROM analysis.applications_enriched;

/*
~591 car part name
*/


--=============================================================================================


-- Total Distinct car parts parent categories
SELECT COUNT(DISTINCT parent_category)
FROM analysis.applications_enriched;

/*
~ 60 car parts parent categories
*/



--============================================================================================



/* ============================================================
   1. CATEGORY DEMAND ANALYSIS
   ============================================================ */

-- Top performing parts

SELECT TOP 10
    category_name,
    SUM(price_usd) AS total_sales,
    COUNT(*) AS total_demand
FROM analysis.applications_enriched
WHERE price_flag='Valid'
GROUP BY category_name
ORDER BY total_sales DESC;

/*
Headlight, Bumper, Tyres, Hood → ~25% total sales



*/

-- Top parent categories

SELECT TOP 12
    parent_category,
    SUM(price_usd) AS total_sales,
    COUNT(*) AS total_demand
FROM analysis.applications_enriched
WHERE price_flag='Valid'
GROUP BY parent_category
ORDER BY total_sales DESC;

/*
Top categories → ~40% sales, ~30% demand
*/

-- Low demand categories

SELECT TOP 10
    category_name,
    COUNT(*) AS total_demand
FROM analysis.applications_enriched
WHERE price_flag='Valid'
GROUP BY category_name
ORDER BY total_demand ASC;

/*
Long tail categories with minimal demand
*/


/* ============================================================
   2. PARETO ANALYSIS
   ============================================================ */

WITH cte AS (
    SELECT 
        category_name,
        SUM(price_usd) AS total_sales
    FROM analysis.applications_enriched
    WHERE price_flag='Valid'
    GROUP BY category_name
),
ranked AS (
    SELECT *,
        SUM(total_sales) OVER (ORDER BY total_sales DESC) AS running_sales,
        SUM(total_sales) OVER () AS total_sales_all
    FROM cte
)
SELECT TOP 57 *,
    running_sales * 100.0 / total_sales_all AS cumulative_pct
FROM ranked;

/*
Top 20% categories → ~77% of total sales
*/


/* ============================================================
   3. PRICE ANALYSIS
   ============================================================ */

-- Average price

SELECT 
    parent_category,
    AVG(price_usd) AS avg_price
FROM analysis.applications_enriched
WHERE price_flag='Valid'
GROUP BY parent_category
ORDER BY avg_price DESC;

/*
Engine & Components highest priced
*/

-- Price spread

SELECT 
    parent_category,
    MAX(price_usd),
    MIN(price_usd),
    AVG(price_usd)
FROM analysis.applications_enriched
WHERE price_flag='Valid'
GROUP BY parent_category
ORDER BY AVG(price_usd) DESC;

-- Price band segmentation (YOUR ANALYSIS)

SELECT 
    price_dist,
    COUNT(price_usd) total_listing,
    SUM(price_usd) total_sales
FROM (
    SELECT 
        CASE  
            WHEN price_usd <= 50 THEN 'Low'
            WHEN price_usd BETWEEN 51 AND 300 THEN 'Medium'
            WHEN price_usd BETWEEN 301 AND 800 THEN 'High'
            ELSE 'Expensive'
        END AS price_dist,
        price_usd
    FROM analysis.applications_enriched
    WHERE price_flag='Valid'
) t
GROUP BY price_dist
ORDER BY total_sales DESC;

/*
High → highest revenue
Medium → highest listings
*/


/* ============================================================
   4. SELLER ANALYSIS
   ============================================================ */

-- Total sellers

SELECT COUNT(DISTINCT seller_id)
FROM analysis.applications_enriched
WHERE price_flag='Valid';

/*
2554 sellers total
*/

-- Top sellers

SELECT TOP 128
    seller_id,
    COUNT(*) AS listings
FROM analysis.applications_enriched
GROUP BY seller_id
ORDER BY listings DESC;

/*
Top 5% sellers → ~66% listings
*/

-- Invalid sellers

SELECT 
    seller_id,
    COUNT(*) AS invalid_listings
FROM analysis.applications_enriched
WHERE price_flag='Invalid'
GROUP BY seller_id
ORDER BY invalid_listings DESC;

/*
1333 sellers have invalid listings
*/


/* ============================================================
   5. VEHICLE COMPATIBILITY ANALYSIS
   ============================================================ */

-- Total brands

SELECT COUNT(DISTINCT manufacturer_name)
FROM analysis.vehicle_compatibility;

/*
69 brands
*/

-- Total models

SELECT COUNT(DISTINCT model_name)
FROM analysis.vehicle_compatibility;

/*
~1550 models
*/

-- Top brands

SELECT 
    manufacturer_name,
    COUNT(DISTINCT app_id) AS parts
FROM analysis.vehicle_compatibility
GROUP BY manufacturer_name
ORDER BY parts DESC;

/*
Toyota, Ford, Nissan dominate
*/

-- High compatibility parts

SELECT TOP 10
    category_name,
    COUNT(DISTINCT model_name) AS models
FROM analysis.applications_enriched a
JOIN analysis.vehicle_compatibility v
ON a.app_id = v.app_id
GROUP BY category_name
ORDER BY models DESC;

/*
Water radiator ~46%
Shock absorber ~36%
*/


/* ============================================================
   6. MARKET GAP ANALYSIS
   ============================================================ */

WITH demand AS (
    SELECT 
        parent_category,
        COUNT(DISTINCT a.app_id) AS tot_demand
    FROM analysis.applications_enriched a
    INNER JOIN analysis.vehicle_compatibility v
        ON a.app_id = v.app_id
    GROUP BY parent_category
),
supply AS (
    SELECT 
        parent_category,
        COUNT(app_id) AS listings
    FROM analysis.applications_enriched
    GROUP BY parent_category
)

SELECT 
    s.parent_category,
    s.listings,
    ISNULL(d.tot_demand, 0) AS tot_demand,
    (ISNULL(d.tot_demand, 0) * 100.0 / s.listings) AS compatibility_ratio
FROM supply s
LEFT JOIN demand d
    ON s.parent_category = d.parent_category
ORDER BY listings DESC;

/*
Low compatibility categories indicate data gaps
*/


/* ============================================================
   7. LISTING PATTERNS
   ============================================================ */

-- City distribution

SELECT city, COUNT(*) 
FROM analysis.applications_enriched
GROUP BY city
ORDER BY COUNT(*) DESC;

/*
~90% listings in Tbilisi
*/

-- Condition

SELECT item_condition, COUNT(*) 
FROM analysis.applications_enriched
GROUP BY item_condition;

/*
New dominates
*/

-- Status

SELECT app_status, COUNT(*) 
FROM analysis.applications_enriched
GROUP BY app_status;

/*
Standard listings dominate
*/


/* ============================================================
   8. CITY-WISE TOP PRODUCTS
   ============================================================ */

WITH ct AS (
    SELECT 
        city,
        category_name,
        SUM(price_usd) AS total_sales,
        DENSE_RANK() OVER (PARTITION BY city ORDER BY SUM(price_usd) DESC) rnk
    FROM analysis.applications_enriched
    WHERE price_flag='Valid'
    GROUP BY city, category_name
)

SELECT city, category_name, total_sales
FROM ct
WHERE rnk = 1;

/*
Top category differs by city (Bumper, Headlight etc.)
*/


/* ============================================================
   9. YEAR-BASED ANALYSIS
   ============================================================ */

SELECT TOP 10
    parent_category,
    SUM(price_usd) AS total_sales
FROM analysis.applications_enriched
WHERE YEAR(app_register_date) = 2024
AND price_flag='Valid'
GROUP BY parent_category
ORDER BY total_sales DESC;


/* ============================================================
   10. CATEGORY × CITY ANALYSIS
   ============================================================ */

WITH caty AS (
    SELECT 
        city,
        parent_category,
        COUNT(DISTINCT app_id) AS demand,
        SUM(price_usd) AS sales,
        DENSE_RANK() OVER (PARTITION BY city ORDER BY COUNT(DISTINCT app_id) DESC) rnk
    FROM analysis.applications_enriched
    WHERE price_flag='Valid'
    GROUP BY city, parent_category
)

SELECT city, parent_category, demand, sales
FROM caty
WHERE rnk <= 5;


/* ============================================================
   11. SELLER GEOGRAPHIC DISTRIBUTION
   ============================================================ */

SELECT 
    city,
    COUNT(DISTINCT seller_id) AS sellers
FROM analysis.applications_enriched
GROUP BY city
ORDER BY sellers DESC;

/*
~90% sellers from Tbilisi
*/


/* ============================================================
   END OF SCRIPT
   ============================================================ */