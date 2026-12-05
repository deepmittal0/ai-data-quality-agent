SELECT
    sum(batch='before' AND result='fail') AS "Before failures",
    sum(batch='after' AND result='fail') AS "After failures",
    sum(batch='after') AS "After checks"
FROM result;
