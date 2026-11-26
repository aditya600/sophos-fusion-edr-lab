-- Baseline: record what a clean machine looks like BEFORE any test.
-- Run these in Live Discover and keep a screenshot of each result.

-- Local user accounts
SELECT username, uid, description FROM users;

-- Scheduled tasks
SELECT name, action, enabled FROM scheduled_tasks;

-- Programs that start automatically
SELECT name, path, source FROM startup_items;
