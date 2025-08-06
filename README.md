# Infra-Lab-2025 🧪

> Personnal lab for learning, experimentation and validation of skills in System, Network and Cloud Administration.

While originally built for personal development, this lab is documented and versioned to be useful for others: students, technicians, or professionals needing reproducible testing environments.

## 🧭 Project origin & approach

This project builds upon three technical labs originally created in 2022 during my training (Active Directory setup, WDS deployment, and PowerShell scripting).  

After gaining initial field experience in environments with limited technical leverage (offshored workflows, repetitive tasks), I decided to redesign and consolidate everything in a self-managed lab.

The aim: to transition from a technician’s execution logic to a system administrator mindset — structured, secure, and documented — and gradually evolve toward modern practices like automation and cloud readiness.

📌 In building — work in progress   
📅 First start : August 2025  
📂 Goal : Proxmox, AD, Debian, scripting, versioning — all steps will be documented.

## 🧰 Technology stack (tools & services used)

### 🖥️ Operating Systems
- **Proxmox VE** *(virtualization host)*
- **Windows Server 2022** : Active Directoy, DNS, DHCP, GPO.
- **Debian 12** - Web Server (Nginx), monitoring (Zabbix), Mail server (in progress)
- **Windows 10 / 11** - Client machines joined to the domain

### 🧱 Virtualization & Infrastructure
- Proxmox VE with ISO templates and snapshots
- VPN WireGuard for remote secure access
- Virtual Switches (vmbr0 / vmbr1) and isolated internal LAN

### ⚙️ Scripting & automation
- Each script (PowerShell or Bash) includes its own README for context, parameters, use case, and expected output.
- **PowerShell** - Windows / AD Automation, GPO logic, task scheduling
- **Bash** - Debian service setup, installation de services, backups

### 🔁 Versioning & documentation
- Git & GitHub - Version control, changelogs, structured repos
- Markdown for all procedures with PDF export
- Screenshots, network diagrams, CSV logs, exports

### 🧩 Services
- Active Directory, 
- DNS / DHCP, 
- WDS + MDT (automated deployment)
- Nginx web server
- Postfix/Dovecot (internal mail)
- Zabbix monitoring
- Backup system (UrBackup or Veeam Community Edition)

### 🔐 Security & hardening *(ongoing)*
- BitLocker configuration (GPO + logs)
- User rights delegation (OU/GPO logic)
- Password policy via GPO (length, rotation)
- WireGuard VPN access only (restricted SSH/RDP)
- [Planned] Implementation of LAPS and audit policy
---

## 👥 Target audiance

This project may be useful to:

- 🎓 Students wanting to go beyond classroom projects
- 🧑‍💻 IT Technicians seeking realistic upskilling
- 🧠 Junior Sysadmins building confidence before production roles
- 🧪 Anyone needing a private, documented, reproducible lab for experiments
- 🧑‍🏫 **Experienced IT professionals** who want to explore, reuse or critique a complete lab setup

    📬 Contact me if you'd like to discuss, contribute, or replicate this setup.

---

## 📚 Skills aligned with real sysadmin responsibilities

- Installing and maintaining virtualization infrastructure (Proxmox)
- Managing identity services (Active Directory, DNS, DHCP)
- Applying GPOs aligned with company policies (security, mapping, sessions)
- Scripting daily tasks with PowerShell (users, reports)
- Monitoring services and infrastructure health (Zabbix)
- Documenting procedures for maintainability and reproducibility
- Implementing basic network segmentation and secured access (VPN, firewall)
- Versioning configuration changes and scripts (Git, changelogs)

---

## 🛠️ Roadmap

This roadmap is dynamic and updated regularly, based on technical priorities and lab constraints.

### ✅ Phase 1 — Work in progress

- Install Proxmox + base VM creation
- Configure internal LAN bridge (vmbr1)
- Set up WireGuard VPN for remote access
- Install Windows Server 2022 + 
- Configure AD DS, DNS, DHCP
- Deploy a Windows 10 test machine and join it to the domain
- Apply and validate basic GPOs (USB block, lock, mapped drives)
- Evaluate and document UrBackup (or alternatives like Veeam Community Edition) for automated VM/data backup

### 🔜 Phase 2 — Upcoming

- Add Debian VM - Web, mail and monitoring
- Test WDS / MDT for automated client deployment
- Publish and comment Powershell scripts with version update
- Document all procedures

### 📌 Phase 3 — Long terme
- Integrate a virtual firewall (pfSense)
- Tests advanced Zabbix scenarios (triggers, email alerts)
- Try basic Infrastructure as Code with Ansible
- Simulate failure/recovery scenarios (snapshots, logs, rebuild)

### 🚧 Future enhancements planned

- Documentation: WDS > Intune migration
- Disaster recovery: backup/restore from failure cases
- Integration of centralized log server (syslog/auditd)
- (Optional) Containerized services (Docker or Podman)

---

## 📂 Organisation du projet

```bash
infra-lab-2025/
├── README.md
├── CHANGELOG.md
├── 00_context.md               # Project origin and 2022 → 2025 evolution
├── 01_capacities.md            # What a sysadmin needs vs. what is shown
├── docs/                       # Procedures and setup
│   ├── install_proxmox.md
│   ├── install_wireguard.md
│   ├── ad_setup.md
│   ├── zabbix_setup.md
│   └── network_topology.png
├── scripts/
│   ├── powershell/
│   │   ├── create_users/
│   │   │   ├── create_users_v1.4.ps1
│   │   │   ├── create_users_v1.5.ps1
│   │   │   └── README.md
│   ├── list_groups/
│   │       ├── export_groups_v1.4.ps1
│   │       └── README.md
│   │
│   └── bash/
│       └── backups.sh
├── lab/
│   ├── VM-snapshots/
│   └── network-config/
├── portfolio/
│   └── index.html
├── validation/                 # Proof of work and technical validation
│   ├── logs/                   # Execution logs (Robocopy, scripts)
│   ├── gpo-results/            # gpresult HTML, screenshots
│   ├── ad-snapshots/           # CSV exports from AD
│   ├── zabbix/                 # Agent configs + dashboard screenshots
│   ├── screenshots/            # Misc. UI captures and verifications
│   └── tests/                  # Network tests (ping, netstat, dns lookup)


#### 📌 Tips:

- This lab evolves weekly. Each script or config includes changelogs.
- All scripts are tested on live VMs (no dry-run only).
- Feel free to fork, adapt, or open issues for suggestions.
