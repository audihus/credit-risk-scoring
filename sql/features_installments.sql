CREATE OR REPLACE TABLE fitur_installments AS 
WITH cicilan AS (
    SELECT
        SK_ID_CURR,
        DAYS_ENTRY_PAYMENT -  DAYS_INSTALMENT AS hari_telat,
        AMT_PAYMENT - AMT_INSTALMENT AS selisih_bayar
    FROM installments_payments
)
SELECT
    SK_ID_CURR,
    COUNT(*) AS jumlah_cicilan,
    SUM(CASE WHEN hari_telat > 0 THEN 1 ELSE 0 END) AS jumlah_telat,
    AVG(CASE WHEN hari_telat > 0 THEN 1.0 ELSE 0.0 END) AS rasio_telat,
    AVG(hari_telat) AS rata_rata_hari_telat,
    AVG(selisih_bayar) AS rata_rata_selisih_bayar
FROM cicilan
GROUP BY SK_ID_CURR;