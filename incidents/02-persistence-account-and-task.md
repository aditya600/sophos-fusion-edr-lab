# Incident 2: Persistence with a new admin account and scheduled task

| | |
| --- | --- |
| Date | 23 November 2026 |
| Device | Windows 10 Home endpoint |
| Tools | Sophos Fusion (EDR), Live Discover (osquery) |
| Category | Persistence (simulated) |

## Summary

An attacker who has gained access to a computer usually wants a way back in. Two common methods are creating a new local administrator account and creating a scheduled task that runs automatically. I simulated both on the lab laptop with harmless commands, then investigated them in Sophos Fusion using Live Discover.

Fusion did not raise an alert for either change, so I found them by hunting with Live Discover queries and comparing the results with my baseline.

## What I ran (simulated attacker activity)

```
net user labuser Lab123! /add
net localgroup administrators labuser /add
schtasks /create /tn LabTask /tr notepad.exe /sc onlogon
```

The scheduled task only opens Notepad when someone logs on. Nothing harmful was executed.

## Timeline

| Time | Event |
| --- | --- |
| Before 8:42 AM | Created the local account `labuser`, added it to the Administrators group, and created the scheduled task `LabTask`. |
| 8:42 AM | Ran the Live Discover queries to look for the changes. The users query returned `labuser`. |

## Evidence

Baseline (taken at 8:27 AM, before any test): the users query returned 8 accounts, made up of my own account and the Windows built-in and service accounts (Administrator, DefaultAccount, Guest, WDAGUtilityAccount, SYSTEM, LOCAL SERVICE, NETWORK SERVICE).

Query 1, user accounts:

```
SELECT username, uid, description FROM users;
```

Result: the list now included `labuser` with user ID 1004, which was not in the baseline.

Query 2, scheduled tasks:

```
SELECT name, action, enabled, last_run_time FROM scheduled_tasks WHERE name LIKE '%Lab%';
```

Result: `LabTask` appeared in the results, matching the task I created (it opens `notepad.exe` when a user logs on).

Baseline (before the test):

![Baseline users query](../screenshots/00-baseline-users.png)

After the test, showing `labuser`:

![Users query after the test](../screenshots/02-persistence-labuser.png)

## Analysis

The baseline made this easy. I had recorded the accounts on the clean machine, so anything new stood out immediately. Without a baseline, an analyst has to decide whether each account or task is normal, which is much harder.

Why attackers do this:

- A new administrator account gives them a login that survives even if the original entry point is closed.
- A scheduled task restarts their access automatically after a reboot or logon.

Other places an analyst would look in a real investigation: Windows Security log event 4720 (a user account was created), event 4732 (a member was added to a local group), and event 4698 (a scheduled task was created).

## Detection

Caught automatically: **No.** Fusion raised no alert. Found by hunting with Live Discover.

## Response

1. Deleted the account: `net user labuser /delete`
2. Deleted the task: `schtasks /delete /tn LabTask /f`
3. Re-ran the queries to confirm the account and task were gone.

In a real incident I would also reset credentials, check how the attacker got in, and look for the same changes on other devices.

## MITRE ATT&CK

- T1136.001: Create Account, Local Account
- T1053.005: Scheduled Task/Job, Scheduled Task

Adding the account to the Administrators group also relates to T1098 (Account Manipulation). Verify technique IDs on attack.mitre.org.

## What I would improve

- Create an alert for any new local administrator account.
- Keep a regular baseline of accounts and tasks so changes can be compared quickly.
- Limit local administrator rights and manage local admin passwords centrally.
