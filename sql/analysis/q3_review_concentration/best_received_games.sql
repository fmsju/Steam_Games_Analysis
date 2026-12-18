-- Q3 / finding 3: best-received games by positive-review rate
-- Rate = positive / (positive + negative); only games with >= 100 reviews (minimum volume declared; otherwise tiny-sample rates dominate both ends). Ranked by rate, then by volume among ties.

SELECT
    name,
    positive + negative                               AS volume,
    positive * 1.0 / (positive + negative)            AS pos_rate
FROM games
WHERE positive + negative >= 1000
ORDER BY pos_rate DESC, volume DESC, appid
LIMIT 100;