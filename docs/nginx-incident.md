# nginx 중지 장애 재현과 복구

## 개요
실습 서버에서 nginx를 의도적으로 중지해 탐지와 복구 절차를 확인했다.

## 타임라인 (KST, 2026-12-03)
| 시각 | 내용 |
|---|---|
| 12:07:07 | nginx 중지 (`systemctl stop nginx`) |
| 12:07:13 | 점검 스크립트 수동 실행: [경고] nginx 서비스 중지, 종료코드 1 |
| 12:09:43 | 재시작 후 점검: [정상], 종료코드 0 |
| 12:10:17 | `curl -I http://localhost`: HTTP/1.1 200 OK |

## 원인
장애 재현을 위한 수동 중지. journalctl에서 Stopping, Deactivated successfully, Stopped 기록을 확인했다.

## 조치
`sudo systemctl start nginx`

## 확인한 한계
- 정상 중지는 오류 등급 로그가 아니어서 점검 스크립트의 오류 로그에는 나타나지 않았다. `journalctl -u nginx`를 함께 봐야 한다.
- 점검을 사람이 직접 실행해야 탐지된다.

## 개선 과제
- 점검 스크립트 주기적 자동 실행
- 경고 발생 시 알림 전송
- 서비스 중지 시 해당 서비스의 최근 로그 함께 출력
