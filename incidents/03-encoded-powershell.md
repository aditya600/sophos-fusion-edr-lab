# Incident 3: Suspicious encoded PowerShell

| | |
| --- | --- |
| Date | 23 November 2026 |
| Device | Windows 10 Home endpoint |
| Tools | Sophos Fusion (EDR), Live Discover (osquery) |
| Category | Execution with obfuscation (simulated) |

## Summary

Attackers often hide what a PowerShell command does by encoding it in Base64. Security teams watch for this pattern because legitimate use is much less common. I ran a harmless encoded PowerShell command on the lab laptop and investigated it in Sophos Fusion. The command only waits for 15 minutes, which kept the process alive long enough to find with a live query.

Fusion did not raise an alert for it, so I found it by hunting with Live Discover.

## What I ran (simulated attacker activity)

```
powershell -NoProfile -EncodedCommand UwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBTAGUAYwBvAG4AZABzACAAOQAwADAA
```

Decoded, this is `Start-Sleep -Seconds 900`. It can be verified with:

```
[System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String("UwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBTAGUAYwBvAG4AZABzACAAOQAwADAA"))
```

## Timeline (laptop clock, 23 November 2026)

| Time | Event |
| --- | --- |
| Before 8:48 AM | Started the encoded PowerShell command from a PowerShell window. |
| 8:48 AM | Ran the Live Discover query below and found the process. |
| Afterward | Closed the window to end the sleeping process. |

## Evidence

```
SELECT pid, name, cmdline, parent FROM processes WHERE cmdline LIKE '%EncodedCommand%';
```

Result: the query returned one `powershell.exe` process with process ID **18664** and parent process ID **13240**. Its command line began with `C:\Windows\System32\WindowsPowerShell` and contained the `-EncodedCommand` argument. The parent process was `powershell.exe`, the PowerShell window I started it from.

![Live Discover query finding the encoded PowerShell process](../screenshots/03-encoded-powershell-query.png)

## Analysis

Three things made this command suspicious: PowerShell was started with `-NoProfile`, the command was passed as `-EncodedCommand`, and it was launched by another PowerShell process instead of being run as a normal script. None of these proves malicious intent alone, but together they are a classic pattern worth investigating.

An important lesson: Live Discover shows what is happening on the device right now. If the command had finished before I ran the query, I would not have found it that way. In that case I would search the Data Lake, which stores earlier activity from the device. That difference between live and historical searching is the main thing I learned from this incident.

An analyst would also check what the decoded command did, what started the parent process, and whether the same pattern appears on other devices.

## Detection

Caught automatically: **No.** Fusion raised no alert. Found by hunting with Live Discover.

## Response

1. Decoded the command to confirm it was harmless.
2. Ended the process by closing its window.

## MITRE ATT&CK

- T1059.001: Command and Scripting Interpreter, PowerShell
- T1027: Obfuscated Files or Information (the more specific sub-technique for encoded commands is Command Obfuscation, T1027.010)

Verify technique IDs on attack.mitre.org.

## What I would improve

- Create an alert for PowerShell started with `-EncodedCommand`, with an allowlist for known admin scripts.
- Turn on PowerShell script block logging so decoded commands are recorded.
- Save the query as a reusable hunt and run it on a schedule.
