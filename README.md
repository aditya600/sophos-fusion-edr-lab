# Sophos Fusion EDR Home Lab

A small hands-on lab where I used the EDR in Sophos Fusion to investigate three simulated incidents on a Windows 10 laptop that I set up as a home lab endpoint.

## Why I built this

I have worked with Sophos Endpoint Protection before, and I wanted to learn the investigation side: how an analyst uses an EDR to find and understand suspicious activity. Sophos Fusion, the platform that evolved from Sophos Central and was announced in July 2026, brings the EDR, Live Discover, and the Data Lake into one console. This lab is my hands-on practice with that workflow.

## Setup

- A Windows 10 Home laptop used as the lab endpoint
- Sophos Fusion free trial with the endpoint agent installed on the laptop
- Investigation with Live Discover (osquery) and the alerts in Fusion

Details: [lab-setup.md](lab-setup.md)

## Incidents

| # | Scenario | What it simulates | ATT&CK | Caught automatically? | Report |
| --- | --- | --- | --- | --- | --- |
| 1 | EICAR malware test file | Malware arriving on a device | Not applicable (test file) | Yes | [incidents/01-malware-test-file.md](incidents/01-malware-test-file.md) |
| 2 | New admin account and scheduled task | Persistence | T1136.001, T1053.005 | No (found by hunting) | [incidents/02-persistence-account-and-task.md](incidents/02-persistence-account-and-task.md) |
| 3 | Encoded PowerShell command | Execution with obfuscation | T1059.001, T1027 | No (found by hunting) | [incidents/03-encoded-powershell.md](incidents/03-encoded-powershell.md) |

## Key takeaways

- Sophos caught the EICAR test file automatically as it was written to disk. The persistence activity and the encoded PowerShell command raised no alert, so I had to find them by hunting with Live Discover.
- A baseline of a clean machine makes changes easy to spot.
- Live Discover shows what is happening now. The Data Lake is for activity that already happened.
- Every incident ended with a clean-up step and at least one improvement idea.

## Skills demonstrated

EDR investigation, osquery and SQL queries, threat hunting, incident documentation, MITRE ATT&CK mapping, safe lab practice (restore point, harmless test commands, full clean-up)

## Repository layout

```
incidents/   one report per scenario
queries/     the osquery searches I used
screenshots/ redacted evidence
lab-setup.md how the lab was built
fusion-in-plain-english.md  a short explainer of Sophos Fusion
```

## Safety

All activity was simulated on a single Windows 10 laptop that I own, using harmless commands and the standard EICAR test file. No real malware was used. The test account and scheduled task were deleted afterward, and the agent was removed at the end of the trial. Tenant names, email addresses, and device identifiers have been removed from the screenshots.

The queries in this repository are my own work, written for learning. For production-grade hunting queries, see the community collection shared by the Sophos Rapid Response team.
