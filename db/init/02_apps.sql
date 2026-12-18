CREATE TABLE apps (
    appid               INTEGER PRIMARY KEY,
    name                TEXT,
    last_modified       BIGINT,                       -- Unix time from GetAppList
    price_change_number BIGINT,
    first_seen          TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_seen           TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_run_id         BIGINT REFERENCES crawl_runs (run_id)
);