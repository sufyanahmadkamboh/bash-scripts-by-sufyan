#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
# shellcheck source=../lib/common.sh
. "$DIR/lib/common.sh"

usage(){ cat <<EOF
Usage: $(basename "$0")
Show host, OS, kernel, uptime, CPU, memory, disks, IPs.
EOF
}
[[ "${1:-}" =~ ^-h|--help$ ]] && { usage; exit 0; }

require_cmd uname lsb_release awk free df ip

echo "=== Host & OS ==="
hostnamectl 2>/dev/null || true
lsb_release -a 2>/dev/null || true
echo "Kernel: $(uname -srmo)"
echo

echo "=== Uptime ==="
uptime -p || true
echo

echo "=== CPU ==="
grep -m1 'model name' /proc/cpuinfo | cut -d: -f2- | sed 's/^ *//'
echo "Cores: $(nproc)"
echo

echo "=== Memory ==="
free -h
echo

echo "=== Disks ==="
df -hT -x tmpfs -x devtmpfs
echo

echo "=== IPs ==="
ip -o -4 addr show | awk '{print $2,$4}'
