# Ansible 구성 자동화 (#5)

실습일: 2026-12-06 / 환경: AWS EC2, Amazon Linux 2023, ansible-core

## 목표

nginx의 설치, 설정, 페이지 배포, 서비스 실행을 플레이북으로 관리하고, 반복 실행해도 불필요한 변경이 없는지 확인한다.

## 구성

[ansible/site.yml](../ansible/site.yml)은 서버 자신(localhost)을 대상으로 nginx 설치, `/health` 설정 배포, 웹 페이지 배포, 서비스 실행과 자동 시작을 수행한다. 설정이 바뀐 경우에만 handler가 `nginx -t`로 검사한 뒤 reload한다.

## 결과

| 실행 | ok | changed | failed |
|---|---|---|---|
| 1차 | 7 | 3 | 0 |
| 2차 | 5 | 0 | 0 |

- 2차 실행에서 `changed=0`으로 멱등성을 확인했다. handler는 변경이 없어 실행되지 않았다.
- `curl http://localhost` 응답: `ops-lab managed by ansible`
- `curl http://localhost/health` 응답: `ok`

## 한계

- 이미 nginx가 설치된 서버에서 실행했으며, 새 서버에서의 처음부터 구축은 확인하지 않았다.
- 관리 대상이 서버 1대(localhost)이다.
- 백업 스크립트와 cron 설정은 아직 플레이북에 포함하지 않았다.
