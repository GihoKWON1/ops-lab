#!/bin/bash
# nginx 웹 파일과 설정 백업 + SHA-256 체크섬
set -euo pipefail
ROOT="${ROOT:-/}"
DEST="${DEST:-/var/backups/ops-lab}"
NAME="nginx_$(date '+%Y%m%d_%H%M%S').tar.gz"

mkdir -p "$DEST"
tar -czf "$DEST/$NAME" -C "$ROOT" usr/share/nginx/html etc/nginx
(cd "$DEST" && sha256sum "$NAME" > "$NAME.sha256")
echo "$(date '+%F %T %Z') [백업 성공] $DEST/$NAME" | tee -a "$DEST/backup.log"
