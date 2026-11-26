-- Hunt: persistence through a new account or scheduled task.
-- ATT&CK: T1136.001 (Create Account: Local Account), T1053.005 (Scheduled Task)
-- Compare the output with the baseline results.

SELECT username, uid, description FROM users;

SELECT name, action, enabled, last_run_time
FROM scheduled_tasks
WHERE name LIKE '%Lab%';
