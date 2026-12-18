# EXP-072 이탈 기록

- 이탈 없음. 3 run 모두 iteration 1에서 게이트 pass, 정체·상한·인증 중단 없음.
- 기록 사항: agy가 실험 당일 07:51에 1.5.30 → 1.6.1로 자동 업데이트됐다. 설계·model-specs.json의 provider 문구는 조사 시점 값(1.5.30)이고 실제 실행은 1.6.1이다.
- 기록 사항: 에이전트는 업스트림 RealWorld 저장소를 `/tmp` 아래(`realworld-spec`, `rw-hurl` 등)에 직접 clone해 Hurl 파일을 복사하고 지웠다. run 시작 전부터 `/tmp`에 있던 이전 실험 잔존 항목(`realworld-49998`, `rw-40687` 등)을 참조한 기록은 없다(세션 transcript 전수 검사).
