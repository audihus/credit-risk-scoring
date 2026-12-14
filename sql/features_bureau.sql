CREATE OR REPLACE TABLE fitur_bureau AS
SELECT
    SK_ID_CURR,
    COUNT(*) AS jumlah_kredit,
    SUM(CASE WHEN CREDIT_ACTIVE = 'Active' THEN 1 ELSE 0 END) AS jumlah_kredit_aktif,
    SUM(AMT_CREDIT_SUM_DEBT) AS total_sisa_utang,
    SUM(AMT_CREDIT_SUM) AS total_nilai_kredit,
    SUM(AMT_CREDIT_SUM_DEBT) / NULLIF(SUM(AMT_CREDIT_SUM), 0) AS rasio_utang
FROM bureau
GROUP BY SK_ID_CURR;