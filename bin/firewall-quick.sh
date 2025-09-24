#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

usage(){ cat <<EOF
Usage: $(basename "$0") <allow|deny|status> [ports...]
Examples:
  firewall-quick.sh allow 22 80 443
  firewall-quick.sh deny 25
  firewall-quick.sh status
EOF
}

ACTION="${1:-}"; shift || true
require_cmd ufw

case "$ACTION" in
  allow)
    for P in "$@"; do sudo ufw allow "$P"; log "Allowed $P"; done
    ;;
  deny)
    for P in "$@"; do sudo ufw deny "$P"; log "Denied $P"; done
    ;;
  status)
    sudo ufw status verbose
    ;;
  *) usage; exit 1;;
esac
