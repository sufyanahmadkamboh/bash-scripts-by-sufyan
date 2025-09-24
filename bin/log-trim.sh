#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

PATH_TO="/var/log"; SIZE_MAX="200M"; KEEP_DAYS=7
usage(){ cat <<EOF
Usage: $(basename "$0") [-p path] [-s maxSize] [-k keepDays]
Trim/rotate logs larger than maxSize and delete .gz older than keepDays.
Examples:
  $(basename "$0") -p /var/log -s 200M -k 7
EOF
}
while getopts ":p:s:k:h" o; do
  case "$o" in
    p) PATH_TO="$OPTARG";;
    s) SIZE_MAX="$OPTARG";;
    k) KEEP_DAYS="$OPTARG";;
    h) usage; exit 0;;
    *) usage; exit 1;;
  esac
done

require_cmd find gzip
[[ -d "$PATH_TO" ]] || die "No such directory: $PATH_TO"

log "Rotating files > $SIZE_MAX under $PATH_TO"
while IFS= read -r -d '' f; do
  log "Compressing $f"
  gzip -f "$f"
done < <(find "$PATH_TO" -type f -name "*.log" -size +"$SIZE_MAX" -print0)

log "Deleting compressed logs older than $KEEP_DAYS days"
find "$PATH_TO" -type f -name "*.gz" -mtime +"$KEEP_DAYS" -print -delete
