-- Q0 check 5: games without developer rows (anti-join, FROM the parent).

SELECT COUNT(*) AS games_without_any_developer
FROM games g
LEFT JOIN game_developers gd ON g.appid = gd.appid
WHERE gd.appid IS NULL