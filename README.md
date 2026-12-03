# Steam Games Analysis

SQL-based analysis of 125,855 Steam games (FronkonGames dataset, Kaggle),
using DuckDB and Python/pandas.
Three tables: "games", "game_genres", "game_developers" (join on appid)
(Work in progress)

## Questions
1. Price landscape: how much of the catalog is free, where do paid prices sit?
...

## Setup
pip install duckdb, pandas, matplotlib
Download the dataset from Kaggle (https://www.kaggle.com/datasets/fronkongames/steam-games-dataset?resource=download) into data
python run_analysis.py (or run the sql/ files in order via duckdb.connect in python3)

## Findings
- 21.2% of the catalog is free-to-play; Above that the minimal price is $0.49 and the median $3.59; half of paid games cost $1.49–$6.99; The premium tail is thin: p90 is only 5× the median.
- ...

## Repo layout
sql/ (numbered queries), charts# Steam Games Analysis

Analysis of the Steam Games Dataset (FronkonGames, Kaggle) using SQL (DuckDB) and Python/pandas.
Work in progress.
