# ops-lab

AWS EC2(Amazon Linux 2023, nginx)에서 서버 점검, 장애 재현, 백업·복구, 구성 자동화를 실습한 저장소입니다. 작업은 GitHub Issues와 Projects 보드로 관리하고, 커밋에 이슈 번호를 연결해 트러블슈팅 과정을 기록했습니다.

## 실습 내용

| 이슈 | 내용 | 결과물 |
|---|---|---|
| [#1](https://github.com/GihoKWON1/ops-lab/issues/1) | SSH 접속 시간 초과 해결 (보안 그룹 소스 IP) | 이슈 기록 |
| [#2](https://github.com/GihoKWON1/ops-lab/issues/2) | 서버 상태 점검 스크립트 | [health_check.sh](scripts/health_check.sh) |
| [#3](https://github.com/GihoKWON1/ops-lab/issues/3) | nginx 중지 장애 재현과 복구 | [보고서](docs/nginx-incident.md) |
| [#4](https://github.com/GihoKWON1/ops-lab/issues/4) | 백업 자동화와 복구 검증 | [backup.sh](scripts/backup.sh), [restore.sh](scripts/restore.sh), [보고서](docs/backup-restore.md) |
| [#5](https://github.com/GihoKWON1/ops-lab/issues/5) | Ansible 구성 자동화 | [site.yml](ansible/site.yml), [보고서](docs/ansible.md) |

## 실행 방법 (서버에서)

```bash
sudo ./scripts/health_check.sh nginx
sudo ./scripts/backup.sh
sudo ./scripts/restore.sh
ansible-playbook ansible/site.yml
```

Windows에서 올린 스크립트는 실행 권한이 없을 수 있으므로 `chmod +x scripts/*.sh`를 먼저 실행합니다. `restore.sh`는 운영 중인 파일을 덮어쓰므로 실습 서버에서만 실행합니다.

## 개선 과제

- 백업의 외부 저장(S3), 보관 주기, 실패 알림
- Ansible로 백업 스크립트와 cron 설정까지 관리

## 참고

- 부트캠프에서 안내받은 영상: https://www.youtube.com/watch?v=YVFa5VljCDY
