# 🛡️ Automated SOC Incident Response & Endpoint Threat Hunting Lab

![FortiGate](https://img.shields.io/badge/FortiGate-NGFW%20v7.4-EE3124?style=for-the-badge&logo=fortinet&logoColor=white)
![Osquery](https://img.shields.io/badge/Osquery-Endpoint%20Forensics-0052CC?style=for-the-badge)
![Kali Linux](https://img.shields.io/badge/Kali%20Linux-Threat%20Simulation-557C94?style=for-the-badge&logo=kalilinux&logoColor=white)
![Nmap](https://img.shields.io/badge/Nmap-Network%20Recon-4682B4?style=for-the-badge)

## 📌 Project Overview
This lab simulates an end-to-end **Security Operations Center (SOC)** analyst workflow, bridging **automated perimeter defense (SOAR)** with **host-level forensic investigation (Endpoint Threat Hunting)**.

To combat alert fatigue and minimize **Mean Time to Respond (MTTR)** during brute-force attacks, an event-driven **Automation Stitch** was engineered on **FortiGate NGFW** to dynamically isolate threat actors at Layer 3. Following containment, **Osquery** was utilized on **Kali Linux** to treat the operating system as a relational database and hunt for post-exploitation artifacts.

---

## 🏗️ Lab Architecture & Workflow

```text
[ Kali Linux (Attacker / Endpoint) ] 
       │
       ├──► 1. Brute-Force Login Simulation (HTTPS) ──► [ FortiGate NGFW (192.168.1.7) ]
       │                                                         │
       │◄── 2. Automated IP Quarantine (SOAR Stitch) ◄───────────┘ (Event: Admin login failed)
       │
       ├──► 3. Stealth SYN Scan Verification (Nmap) ───► [ Ports: 22, 80, 443 -> FILTERED ]
       │
       └──► 4. Host Forensics & Persistence Audit ─────► [ Osquery SQL Engine ]

⚙️ Phase 1: SOAR Automation Setup (FortiGate NGFW)
Configured an event-driven Automation Stitch (Auto_Block_Attacker) in FortiOS to eliminate manual triage latency:

Trigger: Monitors System Event logs for repeated Admin login failed events.

Action (CLI Script): Extracts the dynamic source IP (%%log.srcip%%) from the event payload and executes an immediate 3600-second quarantine ban.

📂 Script Location: scripts/fortigate-soar-ban.cli

🎯 Phase 2: Threat Simulation & Containment Verification
Attack Simulation: Executed consecutive failed administrative login attempts against the FortiGate management interface, triggering both the built-in GUI lockout and the SOAR automation playbook.

Quarantine Verification: Confirmed that the attacker IP was dynamically added to the FortiGate Quarantine / Banned IP monitor.

Perimeter Verification (Nmap): Ran a stealth SYN scan from the isolated host:

Bash
nmap -sS -p 22,80,443,8080 192.168.1.7
Result: Target ports transitioned to filtered, confirming silent packet drops by the firewall.

📸 Evidence & Lab Screenshots
(Upload your saved screenshots to a screenshots/ folder in this repo to display them here)

FortiGate Quarantine Dashboard: screenshots/quarantine-dashboard.png

Nmap Containment Verification: screenshots/nmap-filtered.png

🔍 Phase 3: Endpoint Threat Hunting (Osquery)
After network containment, Osquery (osqueryi) was used on Kali Linux to investigate potential host compromise across three key vectors:

Privilege Escalation: Auditing active processes running with UID 0 (root).

Hidden Backdoors: Correlating listening_ports with active processes via PID joins.

Persistence Mechanisms: Inspecting scheduled crontab jobs for unauthorized scripts.

📂 SQL Queries Location: scripts/threat-hunting.sql

🚀 Key Takeaways
Near-Zero MTTR: Replaced manual log review and IP blocking with automated playbook execution.

Defense-in-Depth: Combined perimeter firewall quarantine with granular endpoint visibility.
```
### 📸 Evidence & Lab Screenshots

![FortiGate Quarantine Dashboard](screenshots/quarantine-dashboard.png)
