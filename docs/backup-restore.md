# nginx 백업 자동화와 복구 검증 (#4)

실습일: 2026-12-04 / 환경: AWS EC2, Amazon Linux 2023, nginx

## 목표

nginx 웹 파일과 설정을 백업하고, 파일이 삭제된 상황에서 복구되는지 확인한 뒤, cron으로 자동 실행한다.

## 구성

- `scripts/backup.sh`: `/usr/share/nginx/html`과 `/etc/nginx`를 tar.gz로 묶고 SHA-256 체크섬을 생성한다.
- `scripts/restore.sh`: 최신(또는 지정한) 백업의 체크섬을 확인한 뒤 복구한다.
- 백업 위치: `/var/backups/ops-lab`, 실행 기록: `backup.log`

## 복구 검증 (시각은 UTC)

1. 06:38:00 백업 성공.
2. 원본 `index.html`의 SHA-256 값을 기록한 뒤 파일을 삭제했다.
3. 06:39:20 `curl -I http://localhost` 결과 `403 Forbidden`.
4. 06:39:32 복구 성공. 압축 파일 체크섬 `OK`, 복구 스크립트 실행 시간 12ms.
5. 삭제 전 기록한 값과 비교해 `index.html: OK`, 웹 응답 `ops-lab backup test v1` 확인.

12ms는 복구 스크립트의 실행 시간이며, 장애 감지부터 정상화까지의 전체 시간이 아니다.

## 예약 실행

- 스크립트를 root 소유 경로 `/usr/local/bin/ops-backup.sh`에 설치했다.
- `/etc/cron.d/ops-backup`에 2분 간격으로 등록해 06:50, 06:52, 06:54, 06:56, 06:58에 백업이 자동 생성되는 것을 `backup.log`와 `crond` 로그로 확인했다.
- 확인 후 매일 18:00 UTC(한국시간 03:00) 실행으로 변경했다.

## 한계와 개선 과제

- 백업이 같은 서버에 저장되어 서버나 디스크 장애에는 대비하지 못한다. S3 등 외부 저장소 전송이 필요하다.
- 오래된 백업을 삭제하는 보관 주기 정책이 없다.
- 백업 실패 알림이 없다.
- 일일 예약(03:00 KST)의 실제 실행은 아직 확인하지 않았다.
