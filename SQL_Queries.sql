/*
PROJECT: Airline Pricing & Demand Analytics
PHASE: SQL Analysis
DATABASE: PostgreSQL
SOURCE TABLE: clean_data

Purpose:
A consolidated, GitHub-ready workbook of the SQL queries used to explore
airline pricing patterns across travel class, routes, booking lead time,
number of stops, price distribution, and airline rankings.

Notes:
- Queries are kept close to the original project logic.
- Query 02 is a simplified summary of Query 01 and is retained as a
  separate query because it appears in the original SQL file.
- Query results are descriptive and do not establish causation or directly
  measure customer demand.
*/


/* ================================================================
   QUERY 01: Airline and Class Pricing Performance
   Purpose:
   Compare record counts, average/median fares, fare range, and price
   variability for each airline and travel class.
   SQL concepts: GROUP BY, aggregate functions, PERCENTILE_CONT,
   STDDEV_POP, ORDER BY.
   ================================================================ */

SELECT
    airline,
    travel_class,
    COUNT(*) AS flight_records,
    ROUND(AVG(price)) AS average_price,
    ROUND(
        (
            PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY price)
        )::NUMERIC,
        2
    ) AS median_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(STDDEV_POP(price)::NUMERIC, 2) AS price_std_dev
FROM clean_data
GROUP BY
    airline,
    travel_class
ORDER BY average_price DESC;


/* ================================================================
   QUERY 02: Basic Airline and Class Price Comparison
   Purpose:
   Provide a simplified comparison of flight-record counts and average
   fares for each airline and travel class.
   SQL concepts: GROUP BY, COUNT, AVG, ORDER BY.
   Note: This query overlaps with Query 01 but provides a compact
   summary without median, fare range, or standard deviation.
   ================================================================ */

SELECT
    airline,
    travel_class,
    COUNT(*) AS total_flights,
    AVG(price) AS average_price
FROM clean_data
GROUP BY
    airline,
    travel_class
ORDER BY average_price DESC;


/* ================================================================
   QUERY 03: Route-wise Price Analysis
   Purpose:
   Identify the ten routes with the highest average observed fares,
   alongside record counts and minimum/maximum fares.
   SQL concepts: GROUP BY, aggregate functions, ORDER BY, LIMIT.
   ================================================================ */

SELECT
    source_city,
    destination_city,
    COUNT(*) AS total_flights,
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM clean_data
GROUP BY
    source_city,
    destination_city
ORDER BY average_price DESC
LIMIT 10;


/* ================================================================
   QUERY 04: Price by Booking Lead Time
   Purpose:
   Group records into booking lead-time ranges and compare average,
   minimum, and maximum fares across those ranges.
   SQL concepts: CASE, BETWEEN, GROUP BY, aggregate functions, ORDER BY.
   ================================================================ */

SELECT
    CASE
        WHEN days_left BETWEEN 1 AND 7 THEN '1-7 days'
        WHEN days_left BETWEEN 8 AND 15 THEN '8-15 days'
        WHEN days_left BETWEEN 16 AND 30 THEN '16-30 days'
        WHEN days_left BETWEEN 31 AND 49 THEN '31-49 days'
        ELSE 'Other'
    END AS lead_time_bucket,
    COUNT(*) AS total_records,
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM clean_data
GROUP BY
    CASE
        WHEN days_left BETWEEN 1 AND 7 THEN '1-7 days'
        WHEN days_left BETWEEN 8 AND 15 THEN '8-15 days'
        WHEN days_left BETWEEN 16 AND 30 THEN '16-30 days'
        WHEN days_left BETWEEN 31 AND 49 THEN '31-49 days'
        ELSE 'Other'
    END
ORDER BY MIN(days_left);


/* ================================================================
   QUERY 05: Price by Number of Stops
   Purpose:
   Compare record counts and fare ranges across stop categories.
   SQL concepts: GROUP BY, COUNT, AVG, MIN, MAX, ORDER BY.
   ================================================================ */

SELECT
    stops,
    COUNT(*) AS total_records,
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM clean_data
GROUP BY stops
ORDER BY average_price DESC;


/* ================================================================
   QUERY 06: Overall Ticket Price Distribution
   Purpose:
   Summarize the overall price distribution using record count, mean,
   median, quartiles, minimum, and maximum.
   SQL concepts: aggregate functions, PERCENTILE_CONT.
   Validation note:
   Check that P75 is greater than or equal to P25 in the query output.
   ================================================================ */

SELECT
    COUNT(*) AS total_records,
    AVG(price) AS average_price,
    ROUND(
        (
            PERCENTILE_CONT(0.50)
            WITHIN GROUP (ORDER BY price)
        )::NUMERIC,
        2
    ) AS median_price,
    ROUND(
        (
            PERCENTILE_CONT(0.25)
            WITHIN GROUP (ORDER BY price)
        )::NUMERIC,
        2
    ) AS p25_price,
    ROUND(
        (
            PERCENTILE_CONT(0.75)
            WITHIN GROUP (ORDER BY price)
        )::NUMERIC,
        2
    ) AS p75_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM clean_data;


/* ================================================================
   QUERY 07: Airline Ranking Within Each Travel Class
   Purpose:
   Rank airlines by average observed fare separately within Business
   and Economy classes.
   SQL concepts: Common Table Expression (CTE), GROUP BY, RANK(),
   window function, PARTITION BY.
   Interpretation:
   This ranks average observed prices, not service quality or value.
   ================================================================ */

WITH airline_prices AS (
    SELECT
        airline,
        travel_class,
        COUNT(*) AS total_records,
        AVG(price) AS average_price
    FROM clean_data
    GROUP BY
        airline,
        travel_class
)
SELECT
    airline,
    travel_class,
    total_records,
    ROUND(average_price) AS average_price,
    RANK() OVER (
        PARTITION BY travel_class
        ORDER BY average_price DESC
    ) AS price_rank
FROM airline_prices
ORDER BY
    travel_class,
    price_rank;


/* ================================================================
   QUERY 08: Route and Travel-Class Pricing Comparison
   Purpose:
   Compare average fares for each source-destination route separately
   by travel class, retaining groups with at least 30 records.
   SQL concepts: GROUP BY, HAVING, aggregate functions, ORDER BY.
   ================================================================ */

SELECT
    source_city,
    destination_city,
    travel_class,
    COUNT(*) AS total_records,
    ROUND(AVG(price)) AS average_price
FROM clean_data
GROUP BY
    source_city,
    destination_city,
    travel_class
HAVING COUNT(*) >= 30
ORDER BY
    source_city,
    destination_city,
    average_price DESC;
