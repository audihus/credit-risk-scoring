SELECT
    TARGET,
    COUNT(*) AS jumlah_nasabah,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS persen
FROM application_train
GROUP BY TARGET
ORDER BY TARGET;