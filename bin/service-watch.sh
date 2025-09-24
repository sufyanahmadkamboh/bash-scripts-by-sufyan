#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

NAME=""; AUTORESTART=false
usage(){ cat <<EOF
Usage: $(basename "$0") -n <service> [-r]
Check systemd service; restart if failed (when -r).
EOF
}
while getopts ":n:rh" o; do
  case "$o" in
    n) NAME="$OPTARG";;
    r) AUTORESTART=true;;
    h) usage; exit 0;;
    *) usage; exit 1;;
  esac
done
[[ -n "$NAME" ]] || die "Service name required (-n)"

require_cmd systemctl
STATE="$(systemctl is-active "$NAME" || true)"
if [[ "$STATE" != "active" ]]; then
  warn "Service $NAME is $STATE"
  if $AUTORESTART; then
    warn "Attempting restart..."
    sudo systemctl restart "$NAME" || die "Restart failed"
    sleep 2
    systemctl is-active "$NAME" >/dev/null && log "Service $NAME is back up." || die "Still not active."
  else
    exit 1
  fi
else
  log "Service $NAME is active."
fi
