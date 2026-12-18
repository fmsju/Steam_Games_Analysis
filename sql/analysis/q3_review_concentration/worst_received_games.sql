-- Q3 / finding 4: worst-received games by positive-review rate
-- Mirror of finding 3: same floor (>= 100 reviews), ascending order.
-- volume DESC among ties keeps the largest disasters at the top.

SELECT
    name,
    positive + negative                               AS volume,
    positive * 1.0 / (positive + negative)            AS pos_rate
FROM games
WHERE positive + negative >= 1000
ORDER BY pos_rate ASC, volume DESC, appid
LIMIT 100;