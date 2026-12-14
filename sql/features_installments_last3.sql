CREATE OR REPLACE TABLE fitur_installments_last3 AS
WITH cicilan AS (
    SELECT 
        SK_ID_CURR,
        DAYS_ENTRY_PAYMENT - DAYS_INSTALMENT AS hari_telat,
        ROW_NUMBER() OVER(
            PARTITION BY SK_ID_CURR
            ORDER BY DAYS_INSTALMENT DESC, NUM_INSTALMENT_NUMBER DESC
        ) AS urutan_terbaru
    FROM installments_payments
)
SELECT
    SK_ID_CURR,
    AVG(hari_telat) AS rata_hari_telat_3_terakhir,
    SUM(CASE WHEN hari_telat > 0 THEN 1 ELSE 0 END) AS jumlah_telat_3_terakhir
FROM cicilan
WHERE urutan_terbaru <= 3
GROUP BY SK_ID_CURR;