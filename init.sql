CREATE TABLE game (
  id         TEXT PRIMARY KEY,
  name       TEXT NOT NULL,
  secret     INTEGER NOT NULL,
  attempts   INTEGER NOT NULL DEFAULT 0,
  found_at   TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);