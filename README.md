# Credit Risk Scoring (Home Credit)

End to end credit default prediction with SQL (DuckDB), LightGBM, FastAPI and MLOps.

Status: v1 in progress. See [ROADMAP.md](ROADMAP.md) for the plan and [docs/progress-log.md](docs/progress-log.md) for daily notes.

## Problem

A lender must decide whether to approve a loan. The model predicts the chance that a client will not repay (`TARGET = 1`), so the lender can approve, reject or adjust the offer based on cost.

## Data

Home Credit Default Risk (Kaggle). 8 related tables. Each client is one row in `application_train`. The other tables hold history, so they must be aggregated to one row per client (`SK_ID_CURR`).

## SQL files

Each file builds one table with one row per client. Run them in this order.

| File | Output table | What it does |
|---|---|---|
| `sql/features_bureau.sql` | `fitur_bureau` | Summarizes credits from other lenders. Credit count, active credit count, total debt, debt ratio. |
| `sql/features_installments.sql` | `fitur_installments` | Summarizes payment behavior. Late payment rate, average days late, average payment gap. |
| `sql/features_installments_last3.sql` | `fitur_installments_last3` | Same idea, but only the last 3 installments. Uses `ROW_NUMBER()` to find the latest ones. |
| `sql/features_prev.sql` | `fitur_prev` | Summarizes earlier applications at Home Credit. Application count, refusal count and ratio, average amount. |
| `sql/merge_v1.sql` | `features_v1` | Joins all tables to `application_train` with LEFT JOIN and exports `data/features_v1.csv`. Clients without history keep NULL values. |

Notes on the logic
- `hari_telat = DAYS_ENTRY_PAYMENT - DAYS_INSTALMENT`. Negative means paid early, positive means late.
- Rows with missing `DAYS_ENTRY_PAYMENT` (2,905 of about 13.6M) count as not late.
- Every table was checked with `COUNT(*) = COUNT(DISTINCT SK_ID_CURR)`.

## Structure

```
sql/         feature queries
notebooks/   EDA and modeling
data/        raw and exported CSV (not in git)
import_data.py   loads CSV files into DuckDB
query.py         runs a SQL file
```

## Run

```
pip install -r requirements.txt
python import_data.py
python query.py
```

## Results

To be added after v1.