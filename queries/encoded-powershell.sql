-- Hunt: PowerShell started with an encoded command.
-- ATT&CK: T1059.001 (PowerShell), T1027 (Obfuscated Files or Information)
-- Live Discover only sees processes that are running right now.
-- For commands that already finished, search the Data Lake instead.

SELECT pid, name, cmdline, parent
FROM processes
WHERE cmdline LIKE '%EncodedCommand%';
