# run_analysis.py
# Rebuilds the database and runs all analysis queries in order.
import duckdb

con = duckdb.connect('steam.duckdb')
for f in ['sql/01_ingestion.sql', 'sql/02_schema.sql', 'sql/03_analysis.sql']:
    print(f'--- running {f}')
    con.execute(open(f).read())


print('=== Q1: Price landscape ===')
print(con.sql(open('sql/03_analysis.sql').read()).fetchall())
