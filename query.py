from pathlib import Path
import duckdb
con = duckdb.connect("home_credit.duckdb")
con.sql(Path("sql/check.sql").read_text()).show()