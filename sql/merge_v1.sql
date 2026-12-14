CREATE OR REPLACE TABLE features_v1 AS
SELECT
    a.*,
    b.* EXCLUDE (SK_ID_CURR),
    i.* EXCLUDE (SK_ID_CURR),
    l.* EXCLUDE (SK_ID_CURR),
    p.* EXCLUDE (SK_ID_CURR)
FROM application_train a
LEFT JOIN fitur_bureau b ON a.SK_ID_CURR = b.SK_ID_CURR
LEFT JOIN fitur_installments i ON a.SK_ID_CURR = i.SK_ID_CURR
LEFT JOIN fitur_installments_last3 l ON a.SK_ID_CURR = l.SK_ID_CURR
LEFT JOIN fitur_prev p ON a.SK_ID_CURR = p.SK_ID_CURR;

COPY features_v1 TO 'data/features_v1.csv' (HEADER, DELIMITER ',');