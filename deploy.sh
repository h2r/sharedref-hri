#!/usr/bin/env bash
# Deploy the workshop site to Brown web space.
#
# Set the three variables below, then run:
#   ./deploy.sh            deploy for real
#   ./deploy.sh --dry-run  show what would change, touch nothing
#
# Confirm HOST and the resulting public URL with Brown CS staff before the
# first real deploy.

set -euo pipefail

LOGIN="your_brown_login"            # e.g. jsmith
HOST="ssh.cs.brown.edu"             # Brown CS login host
REMOTE_DIR="public_html/hri-workshop"   # relative to your home directory

if [[ "$LOGIN" == "your_brown_login" ]]; then
  echo "error: edit LOGIN (and check HOST/REMOTE_DIR) in deploy.sh first." >&2
  exit 1
fi

DRY=()
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY=(--dry-run)
  echo "DRY RUN — no files will be changed."
fi

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

rsync -avz --delete "${DRY[@]}" \
  --exclude '.git' \
  --exclude '.DS_Store' \
  --exclude 'deploy.sh' \
  --exclude 'README.md' \
  "$HERE/" "$LOGIN@$HOST:$REMOTE_DIR/"

echo
echo "Done. Site mirrored to $LOGIN@$HOST:$REMOTE_DIR/"
