import duckdb
from pathlib import Path

con = duckdb.connect("home_credit.duckdb")
skip = {"sample_submission", "homecredit_columns_description"}

for csv in Path("data").glob("*.csv"):
    name = csv.stem.lower()
    if name in skip:
        continue
    con.execute(
        f"CREATE OR REPLACE TABLE {name} AS "
        f"SELECT * FROM read_csv_auto('{csv.as_posix()}')"
    )
    print(name, con.execute(f"SELECT COUNT(*) FROM {name}").fetchone()[0])