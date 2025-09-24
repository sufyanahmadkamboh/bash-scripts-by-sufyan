#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

usage(){ cat <<EOF
Usage: $(basename "$0")
Show memory summary and top 10 mem-hungry processes.
EOF
}
[[ "${1:-}" =~ ^-h|--help$ ]] && { usage; exit 0; }

require_cmd free ps head
echo "=== free -h ==="; free -h; echo
echo "=== Top by %MEM ==="
ps -eo pid,ppid,user,%mem,%cpu,cmd --sort=-%mem | head -n 15
