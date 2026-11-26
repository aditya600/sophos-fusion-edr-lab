# Lab setup

## Environment

| Item | Detail |
| --- | --- |
| Lab endpoint | Windows 10 Home endpoint |
| Security platform | Sophos Fusion free trial |
| Agent | Sophos endpoint agent installed on the endpoint |

## Safety measures

- A System Restore point was created before testing, so the endpoint could be rolled back if needed.
- The commands were harmless: a standard antivirus test file, a local account and scheduled task that only opens Notepad, and a PowerShell command that only waits.
- The test account used a throwaway password and was deleted after the test, along with the scheduled task.
- No sensitive browsing or work was done on the laptop while the agent was installed.
- At the end of the lab the agent was uninstalled and the device was removed from the console.

## Build steps

1. Registered for the Sophos Fusion free trial.
2. Downloaded the Windows endpoint installer from the Fusion console and installed it on the laptop.
3. Confirmed the laptop showed as online in Live Discover (Windows 10 Home, one workstation).
4. Recorded a baseline in Live Discover: user accounts, scheduled tasks, and startup items (see `queries/baseline.sql`).
5. Ran the three incidents one at a time, investigated each, and cleaned up afterward.
6. Removed the agent when finished.

## Baseline (before any test)

- **User accounts:** 8 (my own account plus the Windows built-in and service accounts), recorded at 8:27 AM.
- **Scheduled tasks:** the usual tasks from installed software, such as Adobe and HP update and service tasks, recorded at 8:30 AM.
- **Startup items:** a normal set of software auto-starts such as OneDrive, Edge, and HP and Adobe helpers, recorded at 8:33 AM.

![Baseline users](screenshots/00-baseline-users.png)

![Baseline scheduled tasks](screenshots/00-baseline-tasks.png)

![Baseline startup items](screenshots/00-baseline-startup.png)
