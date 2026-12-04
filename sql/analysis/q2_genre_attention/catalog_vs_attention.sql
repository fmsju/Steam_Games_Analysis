-- Q2: genre catalog share vs. positive-review share ("where does attention go?")
-- Grain: game × genre pair — multi-genre games count in each genre, so
--        counts sum to >125,855 and shares are computed within the 9-true-genre world.
-- Scope: 9 core genres only. Pseudo-/non-genre tags excluded (e.g. Free To Play = price flag, Early Access = lifecycle flag, content descriptors, software/media categor>
-- Metric: SUM(positive) as attention proxy (raw review volume, not rec_rate).

WITH per_genre AS (
 SELECT gg.genre, COUNT(gg.appid) AS game_count, SUM(g.positive) AS positive_reviews FROM game_genres gg
 JOIN games g ON g.appid = gg.appid
 WHERE genre IN ('Action', 'Adventure', 'Casual', 'Indie', 'Racing', 'RPG', 'Simulation', 'Sports', 'Strategy') GROUP BY genre ORDER BY game_count DESC)
SELECT *, game_count / SUM(game_count) OVER () AS catalog_share, positive_reviews / SUM(positive_reviews) OVER () AS attention_share FROM per_genre
 ORDER BY game_count DESC, attention_share DESC
