#!/bin/bash
# 최신(또는 지정한) 백업의 체크섬 확인 후 복구
set -euo pipefail
ROOT="${ROOT:-/}"
DEST="${DEST:-/var/backups/ops-lab}"
FILE="${1:-$(ls -1 "$DEST"/nginx_*.tar.gz | tail -n 1)}"
START=$(date +%s%N)

(cd "$(dirname "$FILE")" && sha256sum -c "$(basename "$FILE").sha256")
tar -xzf "$FILE" -C "$ROOT"

MS=$(( ($(date +%s%N) - START) / 1000000 ))
echo "$(date '+%F %T %Z') [복구 성공] $FILE (${MS}ms)" | tee -a "$DEST/backup.log"
