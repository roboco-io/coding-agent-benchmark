# EXP-069 이탈·특이 사항

- 사람 개입, 정체 종료(exit 124), run 상한 종료(125), 비용 상한 종료(126)는 없었다. 3 run 로그에 사용량 한도·속도 제한·스트림 오류 문구는 0건이다.
- **D-1 `codex exec` 승인 정책 기본값 차이 (클라이언트 버전 차이, 결과 영향 미관측)**: Codex CLI 0.177.4는 run 로그 헤더에 `approval: on-request`를 기록했고, 시작 시 "`codex exec`는 승인 요청을 즉시 거절한다"는 경고를 냈다. EXP-054(Codex 0.164.0)의 로그는 `approval: never`였다. 하네스의 실행 명령(`--sandbox danger-full-access`)은 같다. 3 run 로그에서 승인 요청·거절은 0건이었다(해당 문구는 시작 경고 1줄뿐). 이전 Codex 실험과 비교할 때 조건 차이로 적는다. 다음 Codex 실험 전에 하네스에 `approval_policy="never"`를 명시할지 결정이 필요하다.
