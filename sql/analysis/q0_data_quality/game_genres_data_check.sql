-- Q0 check 2: orphan-key check in the genres child table.
-- appid_null_count must be 0: split rows must carry their game's key.
-- (Games with NO genre rows are invisible here by construction — see tagging_gap_genres.sql for that check.)

SELECT COUNT(*) FILTER (WHERE genre IS NULL) AS genre_null_count,
       COUNT(*) FILTER (WHERE appid IS NULL)  AS appid_null_count,
       COUNT(*)                                 AS genre_pairs
FROM game_genres