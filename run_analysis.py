# run_analysis.py
# Rebuilds the database and runs all analysis queries in order.
import duckdb

con = duckdb.connect('steam.duckdb')
for f in ['sql/01_ingestion.sql', 'sql/02_schema.sql', 'sql/03_analysis.sql']:
    	print(f'--- running {f}')
    	con.execute(open(f).read())

for q in ['sql/03_analysis.sql']:
    print(f'\n=== {q.split("/")[-1]} ===')
    statements = [s.strip() for s in open(q).read().split(';') if s.strip()]
    for stmt in statements:
        result = con.execute(stmt).fetch_df()
        if not result.empty:
            print(result, '\n')
