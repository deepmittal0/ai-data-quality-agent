# Input dictionary

All rows are synthetic. Each CSV row represents one observation. Empty CSV fields are SQL NULL.

| Field | SQLite definition | Example |
|---|---|---|
| `batch` | TEXT NOT NULL | before |
| `field` | TEXT NOT NULL | email |
| `missing` | INTEGER NOT NULL | 4 |
| `total` | INTEGER NOT NULL | 20 |
| `limit_pct` | INTEGER NOT NULL | 5 |
