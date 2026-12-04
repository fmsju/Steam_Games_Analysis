# Steam Games Analysis

SQL-based analysis of 125,855 Steam games (FronkonGames dataset, Kaggle),
using DuckDB and Python/pandas.
Three tables: "games", "game_genres", "game_developers" (join on appid)
(Work in progress)

## Questions
1. Price landscape: how much of the catalog is free, where do paid prices sit?
2. Genre attention vs. shelf space: how does number of games and positive attention compare for each genre?
...

## Setup
pip install duckdb, pandas, matplotlib
Download the dataset from Kaggle (https://www.kaggle.com/datasets/fronkongames/steam-games-dataset?resource=download) into data
python run_analysis.py (or run the sql/ files in order via duckdb.connect in python3)

## Findings
- 21.2% of the catalog is free-to-play; Above that the minimal price is $0.49 and the median $3.59; half of paid games cost $1.49–$6.99; The premium tail is thin: p90 is only 5× the median.
- Used only 9 core genres. Pseudo- and non-genres excluded (e.g. Free To Play (price flag), Early Access (lifecycle flag), content descriptors, software/media)
- Indie most dominant (27.1%) but under-performs in reviews (17.5%), Casual also under-performs (16.8% of games but only 5.9% of positive reviews), Action strongly over-performs (15.4% of games but 29.4% (=*1.9) of positive reviews), RPG also over-performs (7% of games vs. 11.4% of positive reviews) 
- ...

## Repo layout
sql/ (numbered queries), charts# Steam Games Analysis

Analysis of the Steam Games Dataset (FronkonGames, Kaggle) using SQL (DuckDB) and Python/pandas.
Work in progress.
