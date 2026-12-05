SELECT batch,field,round(100.0*missing/nullif(total,0),1) AS missing_pct, CASE WHEN total=0 THEN 'review' WHEN 100.0*missing/total > limit_pct THEN 'fail' ELSE 'pass' END AS result
FROM observations
ORDER BY field,batch DESC;
