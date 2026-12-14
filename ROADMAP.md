# Roadmap

## v1 (simple, complete)
- [x] Import 8 tables into DuckDB
- [x] SQL features (bureau, installments, last 3 installments, previous applications)
- [x] Merge into `features_v1`
- [ ] EDA
- [ ] Cleaning rules
- [ ] Train, validation, test split (60/20/20)
- [ ] Preprocessing (fit on train only)
- [ ] Baseline vs model with SQL features (ROC-AUC, PR-AUC)
- [ ] Calibration check and cost-based threshold
- [ ] FastAPI, Docker, deploy
- [ ] README results

## v2 (deeper features)
- [ ] `bureau_balance` (two stage aggregation)
- [ ] `POS_CASH_balance`, `credit_card_balance`
- [ ] Time window features
- [ ] SHAP

## v3 (MLOps)
- [ ] MLflow
- [ ] CI/CD
- [ ] Monitoring