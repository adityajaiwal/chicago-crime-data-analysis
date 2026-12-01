-- =====================================================
-- CHICAGO CRIME DATA ANALYSIS
-- Database: SQLite
-- =====================================================

-- IMPORTANT:
-- The six database tables must already be imported
-- before executing this script.

-- =====================================================
-- 1. DROP EXISTING VIEWS
-- =====================================================

DROP VIEW IF EXISTS vw_crime_yearly;
DROP VIEW IF EXISTS vw_crime_by_category;
DROP VIEW IF EXISTS vw_crime_by_category_named;


-- =====================================================
-- 2. CREATE YEARLY CRIME VIEW
-- =====================================================

CREATE VIEW vw_crime_yearly AS
SELECT
    year,
    COUNT(*) AS total_crimes,
    SUM(arrest) AS total_arrests,
    ROUND(AVG(arrest) * 100, 2) AS arrest_rate
FROM crime_records
GROUP BY year;


-- =====================================================
-- 3. CREATE CRIME CATEGORY VIEW BY IUCR CODE
-- =====================================================

CREATE VIEW vw_crime_by_category AS
SELECT
    iucr_code,
    COUNT(*) AS total_crimes,
    SUM(arrest) AS total_arrests,
    ROUND(AVG(arrest) * 100, 2) AS arrest_rate
FROM crime_records
GROUP BY iucr_code;


-- =====================================================
-- 4. CREATE DESCRIPTIVE CRIME CATEGORY VIEW
-- =====================================================

CREATE VIEW vw_crime_by_category_named AS
SELECT
    TRIM(i.PRIMARY_TYPE) AS crime_category,
    COUNT(*) AS total_crimes,
    SUM(c.arrest) AS total_arrests,
    ROUND(AVG(c.arrest) * 100, 2) AS arrest_rate
FROM crime_records c
JOIN iucr_reference i
    ON TRIM(c.iucr_code) = TRIM(CAST(i.IUCR AS TEXT))
GROUP BY TRIM(i.PRIMARY_TYPE);


-- =====================================================
-- 5. TOTAL CRIME RECORDS
-- =====================================================

SELECT COUNT(*) AS total_crimes
FROM crime_records;


-- =====================================================
-- 6. YEARLY CRIME SUMMARY
-- =====================================================

SELECT *
FROM vw_crime_yearly
ORDER BY year;


-- =====================================================
-- 7. TOP 5 CRIME CATEGORIES WITH PERCENTAGES
-- =====================================================

SELECT
    TRIM(i.PRIMARY_TYPE) AS crime_category,
    COUNT(*) AS total_crimes,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM crime_records), 2
    ) AS percentage
FROM crime_records c
JOIN iucr_reference i
    ON TRIM(c.iucr_code) = TRIM(CAST(i.IUCR AS TEXT))
GROUP BY TRIM(i.PRIMARY_TYPE)
ORDER BY total_crimes DESC
LIMIT 5;


-- =====================================================
-- 8. TOP 10 CRIME CATEGORIES WITH ARREST RATES
-- =====================================================

SELECT *
FROM vw_crime_by_category_named
ORDER BY total_crimes DESC
LIMIT 10;


-- =====================================================
-- 9. ARREST AND NON-ARREST COUNTS
-- =====================================================

SELECT
    arrest,
    COUNT(*) AS total_records
FROM crime_records
GROUP BY arrest;


-- =====================================================
-- 10. YEARLY ARREST COUNTS
-- =====================================================

SELECT
    year,
    COUNT(*) AS total_crimes,
    SUM(arrest) AS total_arrests,
    COUNT(*) - SUM(arrest) AS no_arrests
FROM crime_records
GROUP BY year
ORDER BY year;


-- =====================================================
-- 11. DOMESTIC AND NON-DOMESTIC CRIMES
-- =====================================================

SELECT
    domestic,
    COUNT(*) AS total_crimes
FROM crime_records
GROUP BY domestic;


-- =====================================================
-- 12. TOP 10 CRIME LOCATIONS
-- =====================================================

SELECT
    location_desc,
    COUNT(*) AS total_crimes
FROM crime_records
GROUP BY location_desc
ORDER BY total_crimes DESC
LIMIT 10;