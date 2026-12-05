# Reading the results

The email rule fails before remediation. A 5% missing rate is accepted at the inclusive limit.

## Metric definitions

- **Before failures** uses `sum(batch='before' AND result='fail')`.
- **After failures** uses `sum(batch='after' AND result='fail')`.
- **After checks** uses `sum(batch='after')`.
