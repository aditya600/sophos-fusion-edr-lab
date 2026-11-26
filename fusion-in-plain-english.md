# Sophos Fusion in plain English

## What it is

Sophos Fusion is Sophos's security platform, announced in July 2026. It is the evolution of Sophos Central: one console that brings together endpoint protection, EDR, XDR, next-gen SIEM, identity threat detection, managed detection and response, and other tools. It is built on a single open architecture and includes analytics from Secureworks Taegis, following Sophos's acquisition of Secureworks in 2025.

## The EDR inside it

EDR stands for endpoint detection and response. Think of it as a camera and a detective on every computer: it records what programs do, raises alerts, and lets an analyst investigate and respond, for example by isolating a device from the network.

## How investigation works

- **Live Discover** lets an analyst ask devices questions right now, using osquery. For example, which processes are running, or which user accounts exist. It needs an EDR, XDR, or MDR licence.
- **osquery** is a tool that turns an operating system into a set of tables you can search with SQL. Sophos uses a customized version with extra tables.
- **The Data Lake** stores activity that devices uploaded earlier, so an analyst can search what happened in the past, not only what is happening now.

## Why it matters

Alerts tell you something happened. Investigation tools tell you what happened, how, and where else. Having live queries, history, and response actions in one console shortens that process.

## What I used in my lab

The EDR, Live Discover, and the alerts in the Fusion console. I did not use the other parts of the platform, so I am not describing them in detail here.

## Sources

- Sophos announcement: https://www.globenewswire.com/news-release/2026/07/15/3327762/0/en/Sophos-Launches-Sophos-Fusion-the-Industry-s-First-and-Most-Complete-AI-Native-Cybersecurity-Defense-System.html
- Sophos documentation on Live Discover: https://docs.sophos.com/fusion/Customer/help/en-us/ManageYourProducts/ThreatAnalysisCenter/LiveDiscover/
