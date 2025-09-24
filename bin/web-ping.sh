#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

URL=""; RETRIES=5; TIMEOUT=3
usage(){ cat <<EOF
Usage: $(basename "$0") -u <url> [-r retries] [-t timeout]
Return 0 if HTTP 200..399 within retries; else non-zero.
EOF
}
while getopts ":u:r:t:h" o; do
  case "$o" in
    u) URL="$OPTARG";;
    r) RETRIES="$OPTARG";;
    t) TIMEOUT="$OPTARG";;
    h) usage; exit 0;;
    *) usage; exit 1;;
  esac
done
[[ -n "$URL" ]] || die "URL required (-u)"
require_cmd curl

i=0
while (( i < RETRIES )); do
  CODE="$(curl -s -o /dev/null -m "$TIMEOUT" -w "%{http_code}" "$URL" || echo 000)"
  if [[ "$CODE" =~ ^2|3[0-9]{2}$ ]]; then
    log "OK ($CODE) $URL"; exit 0
  fi
  warn "Attempt $((i+1))/$RETRIES: HTTP $CODE"
  sleep 1
  ((i++))
done
die "Unhealthy after $RETRIES attempts."
