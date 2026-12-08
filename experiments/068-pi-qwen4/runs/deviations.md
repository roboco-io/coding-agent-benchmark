# EXP-068 이탈·특이 사항

- 사람 개입, 정체 종료(exit 124), run 상한 종료(125), 비용 상한 종료(126)는 없었다. 6 run의 세션 기록에 API `errorMessage`는 0건이다.
- **D-1 `/tmp` 격리 거부와 재시도 (EXP-067 D-4와 같은 부작용, 이탈 아님)**: q4a3b 3 run 모두 서버 로그를 `/tmp/server.log`로 보내려 했으나, 이 파일은 2026-12-05부터 남아 있던 항목이라 격리가 쓰기·읽기를 거부했다(`Operation not permitted`). q4a3b-en-1은 이전 실험이 남긴 `/tmp/realworld` 삭제도 거부당했고, 새 이름 `/tmp/realworld-rw-97314`로 스펙을 clone했다. 세 run 모두 다른 경로로 바꿔 진행했다. q4max 3 run은 `/tmp`를 쓰지 않았다. 격리가 없던 EXP-029–066 pi 결과와 비교할 때 교란 변수로 적는다.
- **D-2 에이전트가 찾은 Hurl 바이너리**: q4a3b-en-1은 자체 확인에 `~/.local/bin/hurl`(8.0.1, 실 Hurl)을 썼다. 판정은 하네스 절대 경로 채점기(`/opt/homebrew/bin/hurl` 8.1.0)로 했으므로 판정에 영향이 없다.
- 세션 기록에서 자기 리포(`app-<run>`) 밖의 하네스 경로를 참조한 호출은 없었다(`ralph-exp068/` 하위 참조는 전부 자기 `app-<run>`).
