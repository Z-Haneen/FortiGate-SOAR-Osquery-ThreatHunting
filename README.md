# FortiGate-SOAR-Osquery-ThreatHunting
End-to-end SOC Incident Response lab integrating FortiGate NGFW automated brute-force containment (SOAR) and Linux endpoint threat hunting using Osquery SQL.(soc fortinet project)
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
