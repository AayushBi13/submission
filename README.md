# Puppet Infrastructure - Windows Agent Challenge

## What This Project Does
This repo runs a Puppet Master in Docker and applies configuration policies to a Windows Puppet Agent.

The challenge is split into reusable manifests:
1. Digital fingerprint file + idempotency
2. Service lockdown policy
3. Registry key/value enforcement
4. Silent package installation
5. Facts-based machine identity report
6. Boss level IIS site with self-healing content

## Project Layout (Flat)
- docker-compose.yml
- Dockerfile
- puppet.conf
- autosign.conf
- site.pp
- site_level1_digital_fingerprint.pp
- site_level2_service_lock.pp
- site_level3_registry.pp
- site_level4_silent_installer.pp
- site_level5_identity_report.pp
- site_boss_self_healing_website.pp
- deploy-manifest.ps1
- MANIFEST-GUIDE.md

## Runtime Flow
1. Windows Agent contacts Puppet Master on 8140/TLS.
2. Master compiles catalog from site.pp.
3. Agent enforces resources and reports changes.

## Requirements
- Docker Desktop with Compose support
- Puppet Agent installed on Windows
- Admin PowerShell on Windows Agent
- Internet for Chocolatey/IIS related tasks

## Quick Start

### 1) Start Master
```powershell
docker-compose up -d --build
docker-compose logs -f puppet-server
```

### 2) Configure Agent
Edit C:\ProgramData\PuppetLabs\puppet\etc\puppet.conf:

```ini
[main]
server = <PUPPET_MASTER_IP>
certname = windows-agent
runinterval = 30m

[agent]
server = <PUPPET_MASTER_IP>
```

If needed, add hosts entry:

```text
<PUPPET_MASTER_IP> puppet puppet-server
```

### 3) First Agent Run
```powershell
puppet agent -t
```

## Install Needed Modules
```powershell
docker exec puppet-server puppet module install puppetlabs-registry
docker exec puppet-server puppet module install puppetlabs-chocolatey
docker exec puppet-server puppet module install puppetlabs-iis
```

Chocolatey bootstrap on the Windows agent:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

## Deploy a Challenge Level
Use the helper to activate a specific manifest into site.pp:

```powershell
.\deploy-manifest.ps1 -LevelManifest site_level1_digital_fingerprint.pp
```

Then apply from the Windows agent:

```powershell
puppet agent -t
```

## Level Summary
- site_level1_digital_fingerprint.pp: Creates C:\PuppetMission\hello.txt and restores it if deleted.
- site_level2_service_lock.pp: Keeps Spooler stopped + disabled.
- site_level3_registry.pp: Enforces HKLM\Software\PuppetMaster\MissionStatus=Success.
- site_level4_silent_installer.pp: Installs Notepad++ via Chocolatey.
- site_level5_identity_report.pp: Writes OS and RAM facts to C:\PuppetMission\spec_report.txt.
- site_boss_self_healing_website.pp: Enforces IIS, W3SVC, and managed index.html content.

## Useful Operations
Certificate checks:

```powershell
docker exec puppet-server puppetserver ca list --all
docker exec puppet-server puppetserver ca clean --certname <certname>
```

Manifest validation:

```powershell
puppet parser validate site.pp
```

Shutdown:

```powershell
docker-compose down
docker-compose down -v
```

## Author
Arnav - Honors Puppet Infrastructure Assignment
