# Progress Log

Newest entry on top.

## 2026-12-14

Done
- Imported 8 CSV files into DuckDB.
- Wrote 4 feature tables and merged them into `features_v1` (307,511 rows, no duplicated clients).
- Verified each table by row count and one manual check of the window function.
- Created the EDA notebook.

Learned
- Window function keeps rows, GROUP BY collapses rows. Filter window results in an outer query.

Next
- Run EDA cells and record results.
- Write cleaning rules, then split the data.