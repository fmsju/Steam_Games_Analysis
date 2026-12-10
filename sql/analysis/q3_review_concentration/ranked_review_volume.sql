-- Q3 / finding 1: review-volume concentration across games
-- Excludes zero-review games, so all sums are over reviewed games only.

SELECT
    name,
    positive + negative AS volume,
    SUM(positive + negative) OVER (ORDER BY positive + negative DESC, appid) AS cum_volume,
    SUM(positive + negative) OVER () AS total_volume
FROM games
WHERE positive + negative > 0;