#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

PATH_TO="/"; N=20
usage(){ cat <<EOF
Usage: $(basename "$0") [-p path] [-n topN]
Show top-N largest items under path (du summary).
EOF
}
while getopts ":p:n:h" o; do
  case "$o" in
    p) PATH_TO="$OPTARG";;
    n) N="$OPTARG";;
    h) usage; exit 0;;
    *) usage; exit 1;;
  esac
done

require_cmd du sort head
[[ -d "$PATH_TO" ]] || die "No such directory: $PATH_TO"
log "Scanning $PATH_TO (this can take time)"
du -xhd1 "$PATH_TO" | sort -hr | head -n "$N"
