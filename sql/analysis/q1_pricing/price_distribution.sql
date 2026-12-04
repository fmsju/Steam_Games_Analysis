-- price_distribution.sql in q1_pricing
-- Research questions on the Steam Games dataset.
-- Run order: 01_ingestion.sql, 02_schema.sql

-- ============================================================
-- Q1: Price distribution
-- What are min, median, max prices in the catalog?
SELECT
    MIN(price) FILTER (WHERE price > 0)  AS paid_min,
    MEDIAN(price) FILTER (WHERE price > 0) AS paid_median,
    MAX(price) AS price_max
FROM games
-- ===========================================================
