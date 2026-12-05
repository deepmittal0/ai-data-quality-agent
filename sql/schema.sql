CREATE TABLE observations (
    batch TEXT NOT NULL,
    field TEXT NOT NULL,
    missing INTEGER NOT NULL,
    total INTEGER NOT NULL,
    limit_pct INTEGER NOT NULL
) STRICT;
