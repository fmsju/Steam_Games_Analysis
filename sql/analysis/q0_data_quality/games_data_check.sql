-- Q0 check 1: field completeness and key integrity in the parent table
-- Audits the columns the analyses rely on.
-- Note: 'positive + negative = 0' is NULL (not TRUE) when reviews are NULL, so zero_reviews_count captures genuinely unreviewed games, not unrecorded ones.
-- total_rows = distinct_appids would confirm appid is a valid primary key.
SELECT COUNT(*) FILTER (WHERE price IS NULL) AS price_null_count, 
        COUNT(*) FILTER (WHERE positive IS NULL) AS positive_null_count, 
        COUNT(*) FILTER (WHERE negative IS NULL) AS negative_null_count, 
        COUNT(*) FILTER (WHERE price IS NULL OR positive IS NULL OR negative IS NULL) AS any_null_count,
        COUNT(*) FILTER (WHERE name IS NULL) AS name_null_count,
        COUNT(*) FILTER (WHERE release_date IS NULL) AS release_date_null_count,
        COUNT(*) FILTER (WHERE positive + negative = 0) AS zero_reviews_count,
        COUNT(*) AS total_rows, 
        COUNT(DISTINCT appid) AS distinct_appids,
        COUNT(*) - COUNT(DISTINCT appid) AS duplicate_rows
FROM games