# run_analysis.py
# Rebuilds the database and runs all analysis queries in order.
from pathlib import Path
import duckdb

ROOT = Path(__file__).resolve().parent
con = duckdb.connect(ROOT / "steam.duckdb")

for f in ("sql/01_ingestion.sql", "sql/02_schema.sql"):
    con.execute((ROOT / f).read_text())

for q_dir in sorted((ROOT / "sql" / "analysis").glob("*")):
    print(f"\n===== {q_dir.name} =====")
    for sql_file in sorted(q_dir.glob("*.sql")):
        print(f"\n-- {sql_file.stem}")
        print(con.sql(sql_file.read_text()).df())
