# Task 3: Perform a Basic Vulnerability Scan on Your PC

## Objective
Identify common security vulnerabilities and misconfigurations on a local workstation using **Nessus Essentials** (or **OpenVAS Community Edition**), analyze severity ratings (CVSS), and document practical remediation steps.

## Repository Structure
- `reports/vulnerability_scan_report.md` — Structured vulnerability scan summary, severity breakdown, identified findings, and recommended mitigations.
- `reports/nessus_scan_findings.csv` — Exported CSV summary of scan findings with Plugin ID, Severity, CVSS v3 Score, Port/Protocol, Vulnerability Name, and Remediation.
- `scripts/local_audit_checks.ps1` — PowerShell verification script used to inspect local patch status, SMBv1 state, open listening ports, and firewall/service hardening before and after remediation.
- `scripts/openvas_cli_scan.sh` — Reference bash workflow for running and exporting a local target scan via OpenVAS / GVM (`gvm-cli`) on Linux.
- `INTERVIEW_QA.md` — Study notes covering vulnerability scanning concepts and interview questions.

## Summary of Steps Performed
1. Installed **Nessus Essentials** locally, activated the free license key, and waited for plugin compilation to complete.
2. Configured a **Basic Network Scan** targeting localhost (`127.0.0.1`) and the local LAN interface IP (`192.168.1.15`).
3. Executed the full vulnerability scan and reviewed the generated findings sorted by CVSS severity (`Critical`, `High`, `Medium`, `Low`, `Info`).
4. Researched mitigations for the highest-priority findings (outdated third-party packages, SMB signing disabled, weak TLS cipher suites, and unquoted service paths).
5. Applied configuration fixes on the test system and verified remediation using local audit checks and targeted rescans.

## Key Takeaways
- Vulnerability scanners map exposed services, software versions, and registry/configuration settings against known CVE and configuration advisories.
- Prioritizing remediation using **CVSS scores**, exploitability, and asset exposure ensures critical risks are resolved first while filtering out informational noise or false positives.
