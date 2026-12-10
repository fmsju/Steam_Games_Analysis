-- Q3 / finding 2: review volume per percentile bucket of games
-- Buckets are percentile groups of games (NTILE(100), ordered by volume); excludes zero-review games, so the total is over reviewed games only.

WITH ranked AS (
    SELECT
        positive + negative            AS volume,
        NTILE(100) OVER (ORDER BY positive + negative DESC, appid) AS pct_bucket
    FROM games
    WHERE positive + negative > 0
)
SELECT pct_bucket, SUM(volume) AS bucket_volume
FROM ranked
GROUP BY pct_bucket
ORDER BY pct_bucket