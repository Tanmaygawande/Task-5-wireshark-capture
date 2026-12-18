# Vulnerability Scanning Concepts & Interview Questions

### 1. What is vulnerability scanning?
Vulnerability scanning is an automated security assessment process that inspects hosts, networks, applications, or configurations against a database of known flaws (such as CVEs, missing patches, weak protocols, and default credentials) to identify security weaknesses before attackers can exploit them.

### 2. Difference between vulnerability scanning and penetration testing?
- **Vulnerability scanning** is primarily automated, broad, and non-intrusive—it identifies and classifies potential weaknesses and generates a report of known issues.
- **Penetration testing** is a manual, goal-oriented, human-led exercise that actively exploits vulnerabilities, chains weaknesses together, tests business logic flaws, and measures real-world impact.

### 3. What are some common vulnerabilities in personal computers?
- Outdated operating system components and unpatched third-party software (browsers, PDF readers, runtimes).
- Weak or reused passwords and enabled default/guest accounts.
- Unnecessary open network ports and legacy services (SMBv1, Telnet, FTP, unencrypted HTTP).
- Weak TLS/SSL cipher configurations, disabled SMB signing, or unquoted Windows service paths.
- Disabled host firewall or outdated antivirus/endpoint protection definitions.

### 4. How do scanners detect vulnerabilities?
- **Banner grabbing and service fingerprinting:** Connecting to open ports to read version strings and protocol responses.
- **Authenticated / credentialed checks:** Logging into the target OS locally (via SSH or SMB/WMI) to inspect exact installed package versions, registry keys, file permissions, and patch levels.
- **Safe probe checks:** Sending crafted non-destructive packets to test whether a service exhibits vulnerable behavior.

### 5. What is CVSS?
**CVSS (Common Vulnerability Scoring System)** is an open industry standard used to rate the severity of security vulnerabilities on a numeric scale from **0.0 to 10.0** (mapped to None, Low, Medium, High, and Critical) based on exploitability metrics (attack vector, complexity, privileges required, user interaction) and impact metrics (confidentiality, integrity, availability).

### 6. How often should vulnerability scans be performed?
At minimum **monthly** or **quarterly** for routine hygiene, and **immediately** after major system deployments, network changes, or the disclosure of critical zero-day vulnerabilities. High-risk or internet-facing environments often run **weekly** or continuous scans.

### 7. What is a false positive in vulnerability scanning?
A false positive occurs when a scanner flags a vulnerability that does not actually exist on the target—for example, when a Linux distribution backports a security patch without incrementing the upstream version number shown in a service banner.

### 8. How do you prioritize vulnerabilities?
Vulnerabilities are prioritized by combining **CVSS severity** with **real-world threat intelligence** (active exploitation in the wild, EPSS score, public exploit availability), **asset criticality** (internet-facing vs. isolated local host), and **compensating controls** already in place.
