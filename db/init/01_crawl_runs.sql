CREATE TABLE crawl_runs (
    run_id            BIGSERIAL PRIMARY KEY,
    run_type          TEXT NOT NULL
                      CHECK (run_type IN ('full', 'incremental')),
    if_modified_since BIGINT,                         -- Unix time sent to Steam; NULL for full runs
    started_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
    finished_at       TIMESTAMPTZ,                    -- NULL while running or if it crashed
    status            TEXT NOT NULL DEFAULT 'running'
                      CHECK (status IN ('running', 'success', 'failed')),
    apps_returned     INTEGER,
    error             TEXT
);