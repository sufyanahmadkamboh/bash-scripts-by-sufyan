#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

HOST=""; PORT=443; WARN_DAYS=20; CRIT_DAYS=7
usage(){ cat <<EOF
Usage: $(basename "$0") -h <host> [-p 443] [-w warnDays] [-c critDays]
Exit codes: 0=OK, 1=Warn, 2=Critical, 3=Unknown.
EOF
}
while getopts ":h:p:w:c:h" o; do
  case "$o" in
    h) HOST="$OPTARG";;
    p) PORT="$OPTARG";;
    w) WARN_DAYS="$OPTARG";;
    c) CRIT_DAYS="$OPTARG";;
    \?|:) usage; exit 3;;
  esac
done
[[ -n "$HOST" ]] || { usage; exit 3; }

require_cmd openssl date awk
EXP="$(echo | openssl s_client -servername "$HOST" -connect "$HOST:$PORT" 2>/dev/null \
      | openssl x509 -noout -enddate | cut -d= -f2 || true)"
[[ -n "$EXP" ]] || die "Cannot fetch certificate."

EXP_EPOCH="$(date -d "$EXP" +%s)"
NOW_EPOCH="$(date +%s)"
DAYS_LEFT=$(( (EXP_EPOCH - NOW_EPOCH) / 86400 ))
log "Cert for $HOST:$PORT expires on $EXP ($DAYS_LEFT days left)."

if (( DAYS_LEFT <= CRIT_DAYS )); then err "CRITICAL: $DAYS_LEFT days"; exit 2
elif (( DAYS_LEFT <= WARN_DAYS )); then warn "WARNING: $DAYS_LEFT days"; exit 1
else log "OK"; exit 0
fi
