-- 005: drop notification tables
--
-- Applied on top of 004. The Google Chat digest was removed, so the dedup state
-- and send log that 002 created have no reader or writer left. Apply manually:
--   psql $DATABASE_URL -f src/lib/db/migrations/005_drop_notifications.sql
--
-- snapshots.updated_at (also added by 002) stays — the feed reads it.

DROP TABLE IF EXISTS repo_notification_state;
DROP TABLE IF EXISTS notification_events;
