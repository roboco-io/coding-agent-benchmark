# EXP-070 이탈·특이 사항

이 실험에서 설계 대비 이탈은 없다.

- 승인 정책: run 로그 헤더는 3 run 모두 `approval: on-request`다. EXP-069와 같은 CLI 기본값이며 설계에서 의도한 조건이다. 승인 요청·거절 이벤트는 3 run 모두 0건이다.
- 하네스 밖 경로 참조: 세션 기록에서 자기 리포 밖 경로는 격리 `CODEX_HOME`(자기 세션 기록)과 `/tmp/realworld-$PORT`·`/tmp/server-$PORT.log`·`/tmp/clean-$PORT.log` 같은 run 안에서 새로 만든 경로뿐이다. 이전 실험이 `/tmp`에 남긴 항목(`/tmp/realworld-fresh`·`-src`·`-tests`·`-rw-97314`, `/tmp/server-40687.log`)과 다른 실험 하네스 디렉터리는 참조하지 않았다. Codex 하네스에는 pi의 `/tmp` 격리가 없으므로 이 확인은 사후 검사다.
- 부작용: en-1·en-2가 만든 `/tmp/realworld-48849.log`·`/tmp/realworld-49998`·`/tmp/server-49998.log`가 실험 뒤에도 남아 있다.
