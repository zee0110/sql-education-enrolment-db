-- =====================================================================
-- NSW Education Enrolment — Analytical Queries
-- Demonstrates: joins, aggregation, GROUP BY, HAVING, subqueries,
-- window functions (year-on-year growth), and a capacity-utilisation KPI.
-- =====================================================================

-- Q1. Total enrolments by year (overall trend)
SELECT school_year, SUM(enrolments) AS total_enrolments
FROM enrolment
GROUP BY school_year
ORDER BY school_year;

-- Q2. Enrolments by region, latest year (join + aggregation)
SELECT r.region_name, SUM(e.enrolments) AS enrolments_2024
FROM enrolment e
JOIN school s ON e.school_id = s.school_id
JOIN region r ON s.region_id = r.region_id
WHERE e.school_year = 2024
GROUP BY r.region_name
ORDER BY enrolments_2024 DESC;

-- Q3. Capacity utilisation by school, latest year (KPI + HAVING filter)
--     Flags schools running over capacity.
SELECT s.school_name, r.region_name, s.capacity, e.enrolments,
       ROUND(100.0 * e.enrolments / s.capacity, 1) AS utilisation_pct
FROM enrolment e
JOIN school s ON e.school_id = s.school_id
JOIN region r ON s.region_id = r.region_id
WHERE e.school_year = 2024
  AND e.enrolments > s.capacity        -- over-capacity only
ORDER BY utilisation_pct DESC;

-- Q4. Year-on-year growth per school (WINDOW FUNCTION)
SELECT school_id, school_year, enrolments,
       enrolments - LAG(enrolments) OVER (PARTITION BY school_id ORDER BY school_year) AS yoy_change
FROM enrolment
ORDER BY school_id, school_year;

-- Q5. Regions where average utilisation exceeds 95% (subquery + HAVING)
SELECT r.region_name,
       ROUND(AVG(100.0 * e.enrolments / s.capacity), 1) AS avg_utilisation_pct
FROM enrolment e
JOIN school s ON e.school_id = s.school_id
JOIN region r ON s.region_id = r.region_id
WHERE e.school_year = 2024
GROUP BY r.region_name
HAVING AVG(100.0 * e.enrolments / s.capacity) > 95
ORDER BY avg_utilisation_pct DESC;
