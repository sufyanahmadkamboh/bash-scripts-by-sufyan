#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
. "$DIR/lib/common.sh"

USERN=""; GROUPS=""; PUBKEY=""
usage(){ cat <<EOF
Usage: $(basename "$0") -u <username> [-g group1,group2] [-k ~/.ssh/id_rsa.pub]
Creates a user, optional groups, home, and authorized_keys.
EOF
}
while getopts ":u:g:k:h" o; do
  case "$o" in
    u) USERN="$OPTARG";;
    g) GROUPS="$OPTARG";;
    k) PUBKEY="$OPTARG";;
    h) usage; exit 0;;
    *) usage; exit 1;;
  esac
done
[[ -n "$USERN" ]] || die "Username is required."

if id "$USERN" &>/dev/null; then
  warn "User $USERN already exists."
else
  sudo useradd -m -s /bin/bash "$USERN"
  log "Created user $USERN"
fi

if [[ -n "$GROUPS" ]]; then
  sudo usermod -aG "$GROUPS" "$USERN"
  log "Added $USERN to groups: $GROUPS"
fi

if [[ -n "${PUBKEY:-}" && -f "$PUBKEY" ]]; then
  sudo mkdir -p /home/"$USERN"/.ssh
  sudo install -m 600 <(cat "$PUBKEY") /home/"$USERN"/.ssh/authorized_keys
  sudo chown -R "$USERN":"$USERN" /home/"$USERN"/.ssh
  log "Installed SSH public key."
fi

log "Done."
