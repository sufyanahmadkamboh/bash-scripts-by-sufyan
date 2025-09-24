#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

SRC=""; DST=""; PREFIX="$(hostname)"; COMPRESS="gz"

usage(){ cat <<EOF
Usage: $(basename "$0") -s <source_dir> -d <dest_dir> [-p prefix] [--xz|--gz]
Create dated tar archive of a directory.
Examples:
  $(basename "$0") -s /etc -d /var/backups
  $(basename "$0") -s /var/www -d /backups -p web --xz
EOF
}
while [[ $# -gt 0 ]]; do
  case "$1" in
    -s) SRC="$2"; shift 2;;
    -d) DST="$2"; shift 2;;
    -p) PREFIX="$2"; shift 2;;
    --xz) COMPRESS="xz"; shift;;
    --gz) COMPRESS="gz"; shift;;
    -h|--help) usage; exit 0;;
    *) die "Unknown arg: $1";;
  esac
done

[[ -d "$SRC" ]] || die "Source not found: $SRC"
mkdir -p "$DST"
STAMP="$(date +%F_%H%M%S)"
ARCHIVE="$DST/${PREFIX}-$(basename "$SRC")-$STAMP.tar.${COMPRESS}"
log "Creating $ARCHIVE"
if [[ "$COMPRESS" == "xz" ]]; then
  tar -C "$(dirname "$SRC")" -c "$(basename "$SRC")" | xz -T0 > "$ARCHIVE"
else
  tar -C "$(dirname "$SRC")" -czf "$ARCHIVE" "$(basename "$SRC")"
fi
log "Done: $ARCHIVE"
