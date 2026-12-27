#!/bin/bash
# Puts the panel of a branch onto the computer that serves car.metehantech.com from a copy of its own (~/rover-panel, run
# by the user service rover-panel), without touching the repository's checkout there: that may be on another branch,
# with work of its own. On the car itself rover.service runs from the repository, and a git pull is enough.
#
#   C-Rover/software/deploy/panel-guncelle.sh [branch]        (main when not given)
#
# Copies only what git has in C-Rover/software; files that are only in the copy stay. When the service does not come
# back, the copy as it was is put back and started again.
set -euo pipefail
BRANCH=${1:-main}
REPO=${REPO:-$HOME/rc-car-stm32-fpga}
COPY=${COPY:-$HOME/rover-panel}
SERVICE=${SERVICE:-rover-panel}
PORT=${PORT:-8091}
TARGET="$COPY/C-Rover/software"
BEFORE="$COPY/software.onceki"

[ -d "$TARGET" ] || { echo "SORUN: $TARGET yok (COPY=... ile başka bir yer ver)"; exit 1; }
git -C "$REPO" fetch -q origin "$BRANCH"
COMMIT=$(git -C "$REPO" rev-parse --short FETCH_HEAD)
echo "== $BRANCH ($COMMIT) -> $TARGET"

rm -rf "$BEFORE"
cp -a "$TARGET" "$BEFORE"
git -C "$REPO" archive FETCH_HEAD C-Rover/software | tar -x -C "$COPY"
echo "$BRANCH $COMMIT $(date -Iseconds)" > "$TARGET/.surum"

systemctl --user restart "$SERVICE"
for _ in $(seq 20); do
  if [ "$(curl -s -o /dev/null -m 2 -w '%{http_code}' "http://127.0.0.1:$PORT/")" = 200 ]; then
    echo "tamam: panel $COMMIT ile açıldı (önceki kopya $BEFORE)"
    exit 0
  fi
  sleep 1
done

echo "SORUN: panel 20 saniyede açılmadı; önceki kopya geri konuyor"
journalctl --user -u "$SERVICE" -n 20 --no-pager || true
rm -rf "$TARGET"
cp -a "$BEFORE" "$TARGET"
systemctl --user restart "$SERVICE"
exit 1
