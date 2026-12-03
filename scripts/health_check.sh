#!/bin/bash
# 서버 상태 점검: 서비스, 디스크, 메모리, 최근 오류 로그
SERVICE="${1:-nginx}"
LIMIT=80
STATUS=0

echo "== 점검 시각: $(date '+%F %T %Z') / 호스트: $(hostname)"

if systemctl is-active --quiet "$SERVICE"; then
  echo "[정상] $SERVICE 서비스 실행 중"
else
  echo "[경고] $SERVICE 서비스 중지"; STATUS=1
fi

DISK=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')
if [ "$DISK" -lt "$LIMIT" ]; then
  echo "[정상] 디스크 사용률 ${DISK}%"
else
  echo "[경고] 디스크 사용률 ${DISK}%"; STATUS=1
fi

MEM=$(free | awk '/^Mem:/ {printf "%d", ($2-$7)/$2*100}')
if [ "$MEM" -lt "$LIMIT" ]; then
  echo "[정상] 메모리 사용률 ${MEM}%"
else
  echo "[경고] 메모리 사용률 ${MEM}%"; STATUS=1
fi

echo "== 최근 1시간 오류 로그 (최대 5줄)"
journalctl -p err --since "1 hour ago" -n 5 --no-pager

exit $STATUS
