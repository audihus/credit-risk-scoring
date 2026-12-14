CREATE OR REPLACE TABLE fitur_prev AS
SELECT
    SK_ID_CURR,
    COUNT(*) AS jumlah_pengajuan,
    SUM(CASE WHEN NAME_CONTRACT_STATUS = 'Approved' THEN 1 ELSE 0 END) AS jumlah_disetujui,
    SUM(CASE WHEN NAME_CONTRACT_STATUS = 'Refused' THEN 1 ELSE 0 END) AS jumlah_ditolak,
    AVG(CASE WHEN NAME_CONTRACT_STATUS = 'Refused' THEN 1.0 ELSE 0.0 END) AS rasio_ditolak,
    AVG(AMT_APPLICATION) AS rata_nilai_pengajuan
FROM previous_application
GROUP BY SK_ID_CURR;