-- Q0 check 3: orphan-key check in the developers child table.
-- See tagging_gap_developers.sql for the absence check.

SELECT COUNT(*) FILTER (WHERE developer IS NULL)        AS developer_null_count,
       COUNT(*) FILTER (WHERE appid IS NULL)           AS appid_null_count,
       COUNT(*)                                          AS developer_pairs
FROM game_developers