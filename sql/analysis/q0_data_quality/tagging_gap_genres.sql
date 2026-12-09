-- Q0 check 4: games invisible to any genre analysis.
-- Anti-join: a game with no genre rows produces no row in game_genres and cannot be counted from that side.

SELECT COUNT(*) AS games_without_any_genre
FROM games g
LEFT JOIN game_genres gg ON g.appid = gg.appid
WHERE gg.appid IS NULL