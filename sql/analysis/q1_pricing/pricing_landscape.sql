-- pricing_landscape.sql in q1_pricing
-- Research questions on the Steam Games dataset.
-- Run order: 01_ingestion.sql, 02_schema.sql

-- ============================================================
-- Q1: Pricing landscape
-- How much of Steam's catalog is free, and where do paid prices sit?
WITH stats AS (
    SELECT
        COUNT(*) AS total_games,
        SUM(CASE WHEN price = 0 THEN 1 ELSE 0 END) AS free_games,
        QUANTILE_CONT(price, 0.25) FILTER (WHERE price > 0) AS paid_q1,
        MEDIAN(price) FILTER (WHERE price > 0)          AS paid_median,
        QUANTILE_CONT(price, 0.75) FILTER (WHERE price > 0) AS paid_q3,
        QUANTILE_CONT(price, 0.9)  FILTER (WHERE price > 0) AS paid_p90
    FROM games                                   -- <-- this was missing
)
SELECT
    total_games,
    free_games,
    ROUND(free_games / total_games * 100.0, 1) AS free_share,
    paid_q1,
    paid_median,
    paid_q3,
    paid_p90,
    ROUND(paid_p90 / paid_median, 2)            AS tail_multiple
FROM stats;
-- ===========================================================
