-- 02_schema.sql
-- Normalize the flat export: typed games table plus genre/developer child tables.

CREATE OR REPLACE TABLE games AS
SELECT
    appid,
    name,
    TRY_STRPTIME(release_date, '%b %d, %Y')::DATE AS release_date,
    -- 'Estimated owners' is a range string like '10,000,000 - 20,000,000':
    CAST(REPLACE(SPLIT_PART(estimated_owners, ' - ', 1), ',', '') AS BIGINT) AS owners_min,
    price,
    peak_ccu,
    metacritic_score,
    positive,
    negative,
    CASE WHEN positive + negative > 0
         THEN 100.0 * positive / (positive + negative)
         ELSE NULL END AS rec_rate,
    average_playtime_forever,
    median_playtime_forever,
    windows, mac, linux
FROM games_raw;

CREATE OR REPLACE TABLE game_genres AS
SELECT DISTINCT appid, TRIM(g) AS genre
FROM games_raw,
UNNEST(string_split(genres, ',')) AS u(g);

CREATE OR REPLACE TABLE game_developers AS
SELECT DISTINCT appid, TRIM(d) AS developer
FROM games_raw,
UNNEST(string_split(developers, ',')) AS u(d);
