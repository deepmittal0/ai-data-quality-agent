-- Identify fields whose missing rate exceeds 5%.
SELECT field, ROUND(100.0*missing_count/NULLIF(row_count,0),1) AS missing_pct
FROM observations
ORDER BY missing_pct DESC;
