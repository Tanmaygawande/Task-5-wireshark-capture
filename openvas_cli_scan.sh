#!/usr/bin/env bash
# Task 3: Reference Linux OpenVAS / Greenbone Vulnerability Management (GVM) Setup & Check

set -e

echo "=== 1. Check GVM / OpenVAS service status ==="
sudo gvm-check-setup || true

echo "=== 2. List listening network sockets on local machine ==="
ss -tulnp

echo "=== 3. Check installed package updates available (Debian/Ubuntu) ==="
if command -v apt-get >/dev/null 2>&1; then
    apt list --upgradable 2>/dev/null | head -n 20
fi
