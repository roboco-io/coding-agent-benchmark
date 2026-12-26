# Vibecoding Token Experiments

🌐 [English](README.md) · [한국어](README.ko.md) · **日本語** · [中文](README.zh-CN.md)

本プロジェクトは**Ralphループを使うモデル・ハーネスの組み合わせによるバックエンド実装性能**を比較する。課題・品質・予算に応じた実務上の選択が目的である。初期の戦略比較は研究履歴として保存する。

## 実験方法論

- 比較単位：**モデル × ハーネス × 推論設定 × 提供者・接続環境**。Claude CodeとCodexを含む。組み合わせの差をモデル単独の効果と断定しない。
- 基本課題：[RealWorldバックエンド](tasks/realworld-backend/)。既存コードのバグ修正・機能追加・DB移行へ拡張する計画。
- 主指標：**予算内合格率・失敗込みの費用・時間・人の介入量**。トークン代理指標と請求費用は区別する。
- [品質規則](docs/experiment-quality-rules.md)、[訂正記録](docs/2026-09-21-corrections.md)、[ロードマップ](ROADMAP.md)。
- 次のパイロット：Claude Code + Fable 5.1 対 Codex + Astra。[設計](experiments/024-practical-combinations/README.md)。

## 研究軸

優先はモデル・ハーネスと課題タイプの比較。戦略(S)・トークン習慣(H)・言語(L)は診断軸として[カタログ](hypotheses/catalog.md)に保存する。

## 実験結果

> 以下の表と実験別要約は [`scripts/update_readme_results.py`](scripts/update_readme_results.py) が各実験の `report.md` から自動生成する（英・日・中の README は [`scripts/readme_i18n.json`](scripts/readme_i18n.json) の翻訳を使用）。実験が終わり `report.md` がコミットされる際に pre-commit フックが自動実行する（手動実行: `python3 scripts/update_readme_results.py`）。

**📊 ライブダッシュボード**: [Ralphループ モデル別完走比較](https://roboco.io/coding-agent-benchmark/) —— 最新実験反映: EXP-076（2026-12-26）

**🔤 姉妹リポジトリ — 言語比較**: [language-benchmark](https://github.com/roboco-io/language-benchmark)([ダッシュボード](https://roboco.io/language-benchmark/))は、モデル・ハーネスを固定し、同じ RealWorld バックエンドを実装言語(TypeScript、Python、Go、Rust、C++)別に比較する。

**💬 異議・ベンチマーク依頼**: 結果（判定・測定値・コスト・実験条件）に異議がある場合は、[結果への異議](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=result-dispute.yml) issueに実験番号と根拠を書いてください。新しいモデルやエージェントの測定を希望する場合は、[ベンチマーク依頼](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=benchmark-request.yml) issueを作成してください。

> 外部ダッシュボードには2026-09-21の訂正が未反映。数値の判断は以下の報告書と訂正記録を参照。

<!-- RESULTS:BEGIN -->
<!-- このブロックは scripts/update_readme_results.py が experiments/*/report.md から自動生成する（翻訳は scripts/readme_i18n.json）。直接編集禁止。 -->

| 実験 | 仮説 | 判定 | クライアント |
|------|------|------|------|
| [EXP-001](experiments/001-ralph-vs-plan-then-execute/report.md) Ralphループ vs Plan-then-execute | S-01: Plan-then-executeはRalphループより同一課題でトークンを少なく使う | **観測範囲で棄却** | Claude Code 2.1.215 |
| [EXP-002](experiments/002-korean-vs-english/report.md) 韓国語 vs 英語パイプラインのトークン比較 | L-01: 全パイプラインを英語で進めると韓国語比でtoken proxyトークンが有意に減る | **保留** | Claude Code 2.1.216 |
| [EXP-003](experiments/003-pte-skills/report.md) PTE + スキル式の段階的開示 | S-02: コンテキストをスキル公式推奨（文書200行以下、スキルで必要なものだけロード）で構造化すればEXP-001のPTE比でtoken proxyが30%以上減る | **基準未達（訂正）** | Claude Code 2.1.216 |
| [EXP-004](experiments/004-ralph-skills/report.md) Ralphループ + スキル構造 | S-03: 単一セッションのralphにドメイン契約スキルを与えるとtoken proxyが減る | **保留** | Claude Code 2.1.216 |
| [EXP-005](experiments/005-solar-pro3-backend/report.md) Claude Code × Upstage Solar Pro 3 バックエンド | M-01: Claude CodeのバックエンドをSolar Pro 3に置き換えると同一課題（RealWorldバックエンド）を無介入で完走でき、完走時の総費用がOpus比で有意に低い。 | **保留** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-006](experiments/006-solar-open2-backend/report.md) Claude Code × Upstage Solar Open 2 バックエンド | M-02: Claude CodeのバックエンドをSolar Open 2に置き換えると同一課題（RealWorldバックエンド）を無介入で完走でき、完走時の総費用がOpus比で有意に低い。 | **保留** | Claude Code 2.1.220 (claude-code-router 1.0.73: open2-1 only) |
| [EXP-007](experiments/007-solar-open2-autopsy/report.md) Solar Open 2 未完走原因の検死 | M-03: EXP-006（Solar Open 2）の未完走は収束速度という単一ボトルネックではなく、複数の失敗要因（モデル行動欠陥・実験環境汚染・計測歪み）の重なりである。 | **検証** | 該当なし（EXP-006セッションの事後分析） |
| [EXP-008](experiments/008-solar-open2-clean-run/report.md) Solar Open 2 無汚染クリーンrun——完走検証 | M-04: 汚染除去（隔離設定）・無攪乱・上限30 iterの条件でsolar-open2はRalphループでRealWorldバックエンド（Hurl 154/154）を無介入で完走できる（課金は除外、完走可否の単一判定）。 | **検証** | Claude Code 2.1.220 |
| [EXP-009](experiments/009-opus5-ralph-en/report.md) Opus 5 Ralphループ（EXP-002 en条件、n=3） | M-05: Opus 5はEXP-002 en条件のRalphループで単一セッション完走を再現し、Opus 4.x基準線（en 6–7分・API 38–54回）比で同等以上の効率を示す。 | **部分検証（n=3）** | Claude Code 2.1.220 |
| [EXP-010](experiments/010-opus48-vs-opus5/report.md) Opus 4.8 vs Opus 5 純粋A/B（同時点、各n=3） | M-06: 完全同一条件でOpus 5の出力量拡大プロファイル（output・コミット↑）がOpus 4.8比で再現され、両モデルとも単一セッション完走を維持する。 | **検証** | Claude Code 2.1.220 |
| [EXP-011](experiments/011-codex-gpt56-sol/report.md) Codex CLI × gpt-5.6-sol RealWorldバックエンド完走検証 | M-07: Codex CLI（`codex exec`）ハーネスでgpt-5.6-sol（effort medium）は隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Codex CLI 0.144.0 |
| [EXP-012](experiments/012-ccr-gpt56-sol/report.md) Claude Code × gpt-5.6-sol バックエンド（ccr）RealWorldバックエンド完走検証 | M-08: Claude Codeのバックエンドをccrでgpt-5.6-solに接続すると（reasoning effort medium）、隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-013](experiments/013-qwen38max-direct/report.md) Claude Code × qwen3.8-max 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証 | M-09: Claude CodeをDashScopeのAnthropic互換エンドポイントでqwen3.8-maxに直結すると（thinkingデフォルト）、隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Claude Code 2.1.220 |
| [EXP-014](experiments/014-kimi-k3-direct/report.md) Claude Code × kimi-k3 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証 | M-10: Claude CodeをMoonshotのAnthropic互換エンドポイントでkimi-k3に直結すると（thinkingデフォルト）、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Claude Code 2.1.220 |
| [EXP-015](experiments/015-solar-open2-direct/report.md) Claude Code × solar-open2 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証 | M-11: Claude CodeをUpstageのAnthropic互換エンドポイントでsolar-open2に直結すると（thinkingデフォルト）、隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Claude Code 2.1.220 |
| [EXP-016](experiments/016-n3-replication/report.md) n=1完走条件3種の再現性拡充（各n=3） | M-12: EXP-011/013/014の3条件（Codex CLI × gpt-5.6-sol、qwen3.8-max直結、kimi-k3直結）の無介入完走は再現される：各条件の追加2 run（計n=3）が全て上限30 iteration以内にゲート+独立再検証一致で完走する。 | **検証** | Claude Code 2.1.220 (kimi, qwen), Codex CLI 0.144.0 (sol) |
| [EXP-017](experiments/017-ko-condition/report.md) qwen3.8-max・kimi-k3 韓国語条件Ralphループ完走検証（各n=3） | L-02: qwen3.8-max・kimi-k3（直結、thinkingデフォルト）は韓国語正本プロンプト（全成果物の韓国語指示を含む）条件でも隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる。 | **検証** | Claude Code 2.1.221 |
| [EXP-018](experiments/018-solar-n3-replication/report.md) solar-open2直結の再現性拡充——プロバイダのエンドポイント終了により再現不可 | M-13: EXP-015のsolar-open2直結の無介入完走は再現される：追加2 run（計n=3）が全て30 iteration以内にゲート（measure v4）+再検証で完走できる。 | **保留** | Claude Code 2.1.222 |
| [EXP-019](experiments/019-ko-native-codex/report.md) ネイティブOpus 4.8・Opus 5・Codex×gpt-5.6-sol 韓国語条件完走検証（各n=3） | L-03: ネイティブOpus 4.8・Opus 5（Claude Code）とgpt-5.6-sol（Codex CLI）は韓国語正本プロンプト（全成果物の韓国語指示を含む）条件でも隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限iteration以内に無介入で完走できる。 | **検証** | Codex CLI 0.144.0 (solko), Claude Code 未記録 (Opus runs) |
| [EXP-020](experiments/020-solar-pro4-direct/report.md) Claude Code × solar-pro4 直結完走検証（n=3） | M-14: Claude CodeをUpstageのAnthropic互換エンドポイントでsolar-pro4に直結すると（thinkingデフォルト）、隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる（n=3、完走率判定・課金除外）。 | **検証** | Claude Code 2.1.235 |
| [EXP-021](experiments/021-gpt6-astra-codex/report.md) Codex CLI × gpt-6-astra Ralphループ完走検証（n=3） | M-15: Codex CLI（`codex exec`）ハーネスでgpt-6-astra（effort medium）は隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration以内に無介入で完走できる（n=3、完走率判定・課金除外）。 | **検証** | Codex CLI 0.153.4 |
| [EXP-023](experiments/023-fable51-ralph/report.md) Claude Code × Fable 5.1 ネイティブRalphループ完走検証（n=3） | M-17: Claude CodeネイティブハーネスでFable 5.1（`claude-fable-5-1`、thinkingデフォルト）はEN正本のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限10 iteration以内に無介入で完走できる（n=3、完走率判定・課金除外）。 | **検証** | Claude Code 2.1.273 |
| [EXP-025](experiments/025-deepseek-direct/report.md) Claude Code × DeepSeek V4.1-Flash・V4-Pro 直結Ralphループ完走検証（EN・KO各n=3） | M-18: Claude CodeをDeepSeekのAnthropic互換エンドポイントで`deepseek-flash`（DeepSeek-V4.1-Flash）・`deepseek-v4-pro`（DeepSeek-V4-Pro-0813）に直結すると（thinkingデフォルト）、隔離・無攪乱のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に無介入で完走できる（EN・KO正本各n=3、完走率判定・課金除外）。 | **検証** | Claude Code 2.1.278 |
| [EXP-026](experiments/026-opus55-ralph/report.md) Claude Code × Opus 5.5 ネイティブRalphループ完走検証（EN・KO各n=3） | M-19: Claude Codeネイティブハーネスで、Opus 5.5（`claude-opus-5-5`、thinkingデフォルト）はEN正本・KO正本のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限10 iteration・4時間以内に無介入で完走できる（EN・KO各n=3、完走率判定・課金除外）。 | **検証** | Claude Code 2.1.280 |
| [EXP-027](experiments/027-gpt6-sol-luna-codex/report.md) Codex CLI × gpt-6-sol・gpt-6-luna Ralphループ完走検証（各n=3） | M-20: Codex CLI（`codex exec`）ハーネスで、gpt-6-sol・gpt-6-luna（effort medium）はそれぞれ隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（各n=3）。 | **検証** | Codex CLI 0.155.1 (sol-1, sol-2, luna-1), 0.156.1 (sol-3, luna-2, luna-3) |
| [EXP-028](experiments/028-sonnet5-ralph/report.md) Claude Code × Sonnet 5 ネイティブRalphループ完走検証（EN・KO各n=3） | M-21: Claude Codeネイティブハーネスで、Sonnet 5（`claude-sonnet-5`、thinkingデフォルト）はEN・KO正本のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限10 iteration・4時間以内に無介入で完走できる（EN・KO各n=3）。 | **検証** | Claude Code 2.1.281 |
| [EXP-029](experiments/029-pi-openweight/report.md) pi coding agent × kimi-k3・qwen3.8-max・deepseek-flash Ralphループ完走検証（EN各n=3） | M-22: pi coding agent（`pi -p` v0.87.1）を各提供者のOpenAI互換エンドポイントに直結して`kimi-k3`・`qwen3.8-max`・`deepseek-flash`（thinkingはpiデフォルト）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN各n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-030](experiments/030-pi-frontier/report.md) pi coding agent × Opus 5.5・gpt-6-sol Ralphループ完走検証（EN各n=3） | M-23: pi coding agent（`pi -p` v0.87.1）で`anthropic/claude-opus-5-5`（Anthropic APIキー直結）と`openai-codex/gpt-6-sol`（ChatGPT OAuth）をpiデフォルトのthinkingで動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN各n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-031](experiments/031-sonnet55-ralph/report.md) Claude Code × Sonnet 5.5 ネイティブ Ralphループ完走検証（EN・KO各n=3） | M-24: Claude Codeネイティブハーネスで Sonnet 5.5（`claude-sonnet-5-5`、thinkingデフォルト）は、EN・KO正本のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限10 iteration・4時間以内に無介入で完走できる（EN・KO各n=3、完走率で判定・課金は対象外）。 | **検証** | Claude Code 2.1.284 |
| [EXP-032](experiments/032-pi-sonnet55/report.md) pi coding agent × Sonnet 5.5 Ralphループ完走検証（EN n=3） | M-25: pi coding agent（`pi -p` v0.87.1）で`anthropic/claude-sonnet-5-5`（Anthropic APIキー直結、thinkingはpiデフォルト、pi内蔵の`claude-sonnet-5`定義を複製したユーザー定義モデル項目）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-033](experiments/033-gpt61-sol-codex/report.md) Codex CLI × gpt-6.1-sol Ralphループ完走検証（EN n=3） | M-26: Codex CLI（`codex exec` 0.160.0）ハーネスで`gpt-6.1-sol`（effort medium）は、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | Codex CLI 0.160.0 |
| [EXP-034](experiments/034-pi-gpt61-sol/report.md) pi coding agent × gpt-6.1-sol Ralphループ完走検証（EN n=3） | M-27: pi coding agent（`pi -p` 0.87.1）で`openai-codex/gpt-6.1-sol`（ChatGPT OAuth、thinkingはpiデフォルト、pi内蔵の`gpt-6-sol`定義を複製したユーザー定義モデル項目）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-035](experiments/035-agy-gemini38-flash/report.md) Antigravity CLI × gemini-3.8-flash Ralphループ完走検証（EN n=3） | M-28: Antigravity CLI（`agy -p`）で`gemini-3.8-flash`（effort high、Gemini APIキー）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | Antigravity CLI (agy) 1.3.1 |
| [EXP-036](experiments/036-pi-gemini38-flash/report.md) pi coding agent × gemini-3.8-flash Ralphループ完走検証（EN n=3） | M-29: pi coding agent（`pi -p` 0.87.1）で`google/gemini-3.8-flash`（thinking high、Gemini APIキー）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-037](experiments/037-haiku55-ralph/report.md) Claude Code × Haiku 5.5 ネイティブ Ralphループ完走検証（EN n=3） | M-30: Claude Codeネイティブハーネスで Haiku 5.5（`claude-haiku-5-5`、thinking既定値）は、EN正本Ralphループで RealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に無介入で完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | Claude Code 2.1.293 |
| [EXP-038](experiments/038-pi-haiku55/report.md) pi coding agent × Haiku 5.5 Ralphループ完走検証（EN n=3） | M-31: pi coding agent（`pi -p` 0.87.1）で`anthropic/claude-haiku-5-5`（Anthropic APIキー、thinkingはpi既定値、内蔵`claude-sonnet-5`定義をコピーしたユーザー定義モデル項目）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13・154/154）を上限30 iteration・4時間以内に完走できる（EN n=3、完走率で判定・課金は対象外）。 | **検証** | pi 0.87.1 |
| [EXP-042](experiments/042-spark-qwen-direct/report.md) Claude Code × Spark級 Qwen 3種 直結（中断） | M-35: Claude CodeをDashScopeのAnthropic互換エンドポイントに直結すると、DGX Spark 1台に載るオープンウェイトQwen 3種でRealWorldバックエンドを完走できる | **保留（実験中断）** | Claude Code 2.1.296 |
| [EXP-043](experiments/043-pi-gptoss120b-bedrock/report.md) pi × gpt-oss-120b（Amazon Bedrock） | M-36: piでDGX Spark 1台に載るオープンウェイトgpt-oss-120b（Bedrock）を動かすと、run 20分以内にRealWorldバックエンドを完走できる | **棄却（20分上限）** | pi 0.87.1 |
| [EXP-044](experiments/044-pi-spark-qwen/report.md) pi × Spark級 Qwen 3種（中断） | M-37: piをDashScopeのOpenAI互換エンドポイントに接続すると、Spark級Qwen 3種でrun 20分以内にRealWorldバックエンドを完走できる | **保留（実験中断）** | pi 0.87.1 |
| [EXP-045](experiments/045-pi-qwen38-27b/report.md) pi × Qwen 3.8 27B（DashScope） | M-38: piをDashScopeのOpenAI互換エンドポイントに接続すると、qwen3.8-27bでrun 30分以内にRealWorldバックエンドを完走できる | **検証** | pi 0.87.1 |
| [EXP-046](experiments/046-pi-glm53-flash/report.md) pi × GLM-5.3-Flash（Z.ai） | M-39: pi内蔵のZ.aiプロバイダー（Coding Planエンドポイント）を使うと、glm-5.3-flashでrun 20分以内にRealWorldバックエンドを完走できる | **検証** | pi 0.87.1 |
| [EXP-047](experiments/047-pi-gemini4-argon/report.md) pi × Gemini 4 Argon（Gemini API、ユーザー定義モデル項目）完走検証（EN n=3） | M-40: pi coding agent（`pi -p` 0.87.1）でGemini APIの`google/gemini-4-argon`（ユーザー定義models.json、thinking high）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13·154/154）を上限30 iteration·20分以内に完走できる（EN、コスト測定1 run先行後n=3、完走率判定・課金除外） | **検証** | pi 0.87.1 |
| [EXP-048](experiments/048-deepseek-flash-1017/report.md) Claude Code × DeepSeek V4.1-Flash-1017 直結 完走検証（EN n=3） | M-41: Claude CodeをDeepSeekのAnthropic互換エンドポイントで`deepseek-flash`（2026-10-17からDeepSeek-V4.1-Flash-1017、thinkingは既定値）に直結すると、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13·154/154）を上限30 iteration·20分以内に完走できる（EN n=3、完走率判定・課金除外） | **検証** | Claude Code 2.1.302 |
| [EXP-049](experiments/049-pi-muse-spark-open/report.md) pi × Muse Spark Open（OpenRouter、Together固定）完走検証（EN n=3） | M-42: pi coding agent（`pi -p` 0.87.1）でOpenRouterの`meta/muse-spark-open`（プロバイダーTogether固定、ユーザー定義models.json、thinking high）を動かすと、隔離・無介入のRalphループでRealWorldバックエンド（Hurl 13/13·154/154）を上限30 iteration·20分以内に完走できる（EN n=3、完走率判定・課金除外） | **検証** | pi 0.87.1 |
| [EXP-050](experiments/050-pi-deepseek-flash-1017/report.md) pi × DeepSeek V4.1-Flash-1017 完走検証（EN n=3） | M-43: pi coding agent(pi -p 0.87.1)でDeepSeekのOpenAI互換エンドポイントのdeepseek-flash(2026-10-17以降DeepSeek-V4.1-Flash-1017、内蔵provider、thinking high)を動かせば、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (EN n=3、完走率判定・課金除外) | **検証** | pi 0.87.1 |
| [EXP-051](experiments/051-pi-kimi-k31/report.md) pi × Kimi K3.1 Pro・Pro Highspeed 完走検証（EN n=3） | M-44: pi coding agent(pi -p 0.87.1)でMoonshotのOpenAI互換エンドポイントのkimi-k3.1-pro・kimi-k3.1-pro-highspeed(ユーザー定義models.json項目、thinking high)を動かせば、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (条件別EN n=3、完走率判定・課金除外) | **検証** | pi 0.87.1 |
| [EXP-052](experiments/052-kimi-k31-direct/report.md) Claude Code × Kimi K3.1 Pro・Pro Highspeed 直結 完走検証（EN n=3） | M-45: Claude CodeをMoonshotのAnthropic互換エンドポイントでkimi-k3.1-pro・kimi-k3.1-pro-highspeedに直結すれば(thinkingは既定値)、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (条件別EN n=3、完走率判定・課金除外) | **部分検証** | Claude Code 2.1.310 |
| [EXP-053](experiments/053-pi-glm53/report.md) pi × GLM-5.3・GLM-5.3-Prime（OpenRouter）完走検証（EN n=3） | M-46: pi coding agent(pi -p 0.87.1)でOpenRouter経由のz-ai/glm-5.3(Z.AI固定)・z-ai/glm-5.3-prime(Alibaba固定)を動かせば(thinking high、PROMPT v2)、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (条件別EN n=3、完走率判定・課金除外) | **検証** | pi 0.87.1 |
| [EXP-054](experiments/054-gpt61-terra-codex/report.md) Codex × gpt-6.1-terra 完走検証（EN n=3） | M-47: Codex CLI(codex exec 0.164.0、ChatGPTサブスクリプションOAuth)でgpt-6.1-terra(effort medium、PROMPT v2)を動かせば、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (EN n=3、完走率判定・課金除外) | **検証** | Codex CLI 0.164.0 |
| [EXP-055](experiments/055-pi-gpt61-terra/report.md) pi × gpt-6.1-terra 完走検証（EN n=3） | M-48: pi coding agent(pi -p 0.87.1)でopenai-codex/gpt-6.1-terra(ChatGPTサブスクリプションOAuth、thinking medium、ユーザー定義モデル項目、PROMPT v2)を動かせば、隔離・無介入のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を上限30イテレーション・20分以内に完走できる (EN n=3、完走率判定・課金除外) | **検証** | pi 0.87.1 |
| [EXP-056](experiments/056-pi-gpt61-terra-v1/report.md) pi × gpt-6.1-terra PROMPT v1 再実験（中断） | M-49: PROMPTをv1(EXP-032・034と同一)に戻せばpi × gpt-6.1-terraもイテレーション1で完走する。すなわちEXP-055の複数イテレーションはPROMPT v2の差による | **保留** | pi 0.87.1 |
| [EXP-057](experiments/057-pi-gpt61-terra-persist/report.md) pi × gpt-6.1-terra + 持続実行指示（EN n=3、持続指示入りpi正本の最初の結果） | M-50: --append-system-promptでpiのシステムプロンプトに持続実行指示(Codexの「Autonomy and persistence」節の要旨、113語)を追加すれば、pi × gpt-6.1-terra(EXP-055の条件、PROMPT v2)はイテレーション1で完走する | **検証** | pi 0.87.1 |
| [EXP-059](experiments/059-fable52-ralph/report.md) Claude Code × Fable 5.2 ネイティブ完走検証（EN n=3） | M-51: Claude Codeネイティブ(claude -p 2.1.321)でFable 5.2(claude-fable-5-2、thinking既定値)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる (EN n=3、完走率判定・サブスクリプション実行) | **検証** | Claude Code 2.1.321 |
| [EXP-060](experiments/060-pi-muse-ember/report.md) pi × Meta Muse Ember(OpenRouter)完走検証（EN n=3） | M-52: pi 0.87.1でOpenRouterのmeta/muse-ember(Meta固定、thinking high、pi正本の継続指示あり)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる (EN n=3) | **検証** | pi 0.87.1 |
| [EXP-061](experiments/061-pi-k-exaone25/report.md) pi × K-EXAONE 2.5（EXAONE API）完走検証 | M-53: pi 0.87.1 × EXAONE API k-exaone_v2.5（推論既定max、preserve_thinking、pi持続指示）はEN正本PROMPT v2でRealWorldバックエンド（Hurl 13/13）を60分上限（非正本）・30イテレーション内に完走できる（EN n=3） | **棄却** | pi 0.87.1 |
| [EXP-063](experiments/063-agy-gemini4/report.md) Antigravity CLI × Gemini 4 Carbon・Neon・Hydrogen(サブスクリプション認証)完走検証(モデルごとEN n=3) | M-54: agy 1.5.14でgemini-4-carbon・gemini-4-neon・gemini-4-hydrogen(effort high、Googleアカウントのサブスクリプション認証)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・30分以内に完走できる(モデルごとEN n=3) | **検証** | Antigravity CLI (agy) 1.5.14 |
| [EXP-064](experiments/064-pi-upstage-solar/report.md) pi × Upstage Solar Mini 4.5 Preview(ファイルシステム隔離、公開EN n=2・参考n=3)・Solar Pro 4・Solar Pro 4 Contributor(各EN n=1)完走探索 | M-55: pi 0.87.1でUpstage solar-mini-4-5-preview・solar-pro-4・solar-pro-4-contributor(thinking high、pi正本の継続実行指示)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・40分(非正本)以内に完走できる(モデルごとEN n=1、探索。のちにMini 4.5 Previewはファイルシステム隔離下で再測定し、スロットリングを受けた隔離runの後に追加した隔離2 run(n=2)のみ公開) | **探索 — 公開4/4完走** | pi 0.87.1 |
| [EXP-065](experiments/065-pi-inkling2-mini/report.md) pi × Inkling 2 Mini(OpenRouter、PrimeIntellect)完走検証(EN n=3) | M-56: pi 0.87.1でOpenRouterのthinkingmachines/inkling-2-mini(PrimeIntellect fp4に固定、thinking high、pi正本の継続実行指示、ファイルシステム隔離)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3) | **検証** | pi 0.87.1 |
| [EXP-066](experiments/066-pi-inkling2-mini-fast/report.md) pi × Inkling 2 Mini(OpenRouter、PrimeIntellect fastエンドポイント)完走検証(EN n=3) | M-57: pi 0.87.1でOpenRouterのthinkingmachines/inkling-2-miniをPrimeIntellect fastエンドポイントに固定して動かせば(thinking high、pi正本の継続実行指示、ファイルシステム隔離)、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3、EXP-065とはエンドポイントのみ異なる) | **検証** | pi 0.87.1 |
| [EXP-067](experiments/067-pi-solar-mini45/report.md) pi × Upstage Solar Mini 4.5(正式リリース版)完走検証(EN n=3) | M-58: pi 0.87.1で正式リリース版のUpstage Solar Mini 4.5(solar-mini-4-5-261203、直結、thinking high、pi正本の継続実行指示、ファイルシステム隔離)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3) | **検証** | pi 0.87.1 |
| [EXP-068](experiments/068-pi-qwen4/report.md) pi × Qwen 4(qwen4-35b-a3b・qwen4-max)完走検証(EN n=3) | M-59: pi 0.87.1でDashScopeのqwen4-35b-a3b(M-59)とqwen4-max(M-60)(直結、thinking high、pi正本の継続実行指示、ファイルシステム隔離)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(各EN n=3) | **検証(M-59 3/3、M-60 3/3)** | pi 0.87.1 |
| [EXP-069](experiments/069-gpt63-astra-low-codex/report.md) Codex × gpt-6.3-astra(effort low)完走検証(EN n=3) | M-61: Codex CLI 0.177.4でgpt-6.3-astra(effort low、ChatGPTサブスクリプションOAuth)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3) | **検証** | Codex CLI 0.177.4 |
| [EXP-070](experiments/070-gpt63-astra-medium-codex/report.md) Codex × gpt-6.3-astra(effort medium)完走検証(EN n=3) | M-62: Codex CLI 0.177.4でgpt-6.3-astra(effort medium、ChatGPTサブスクリプションOAuth)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3)。副次的な問い:同じCLI・ハーネスのeffort low(EXP-069)とセッション時間・出力・推論トークンがどう違うか | **検証** | Codex CLI 0.177.4 |
| [EXP-071](experiments/071-pi-gpt63-astra-low/report.md) pi × gpt-6.3-astra(thinking low)完走検証(EN n=3) | M-63: pi 0.87.1(openai-codexプロバイダー、ChatGPTサブスクリプションOAuth、持続指示・ファイルシステム隔離)でgpt-6.3-astra(thinking low)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3)。副次的な問い:同じモデル・effortのCodex実行(EXP-069)とセッション時間・トークンがどう違うか | **検証** | pi 0.87.1 |
| [EXP-072](experiments/072-agy-gemini-helium-high/report.md) Antigravity CLI × Gemini Helium(effort high、サブスクリプション)完走検証(EN n=3) | M-64: Antigravity CLI(agy)1.6.1でgemini-helium(effort high、Googleアカウントのサブスクリプション認証)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3) | **検証** | Antigravity CLI (agy) 1.6.1 |
| [EXP-073](experiments/073-agy-gemini-helium-low/report.md) Antigravity CLI × Gemini Helium(effort low、サブスクリプション)完走検証(EN n=3) | M-65: Antigravity CLI(agy)1.6.1でgemini-helium(effort low、Googleアカウントのサブスクリプション認証)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる(EN n=3)。副次的な問い:effort high(EXP-072)とセッション時間・出力・thinkingトークンがどう違うか | **検証** | Antigravity CLI (agy) 1.6.1 |
| [EXP-074](experiments/074-opus56-ralph/report.md) Claude Code × Opus 5.6 ネイティブ完走検証（EN n=3） | M-66: Claude CodeネイティブでOpus 5.6(claude-opus-5-6、effort medium)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる (EN n=3) | **検証** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-075](experiments/075-sonnet56-ralph/report.md) Claude Code × Sonnet 5.6 ネイティブ完走検証（EN n=3） | M-67: Claude CodeネイティブでSonnet 5.6(claude-sonnet-5-6、effort medium)を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド(Hurl 13/13・154/154)を無介入でrunあたり上限30イテレーション・20分以内に完走できる (EN n=3) | **検証** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-076](experiments/076-pi-qwen4-local-basalt/report.md) pi × ローカルQwen 4（Basalt、RTX 5060 Ti 16GB）完走検証（EN n=3） | M-68: pi 0.87.1でローカルのQwen4-35B-A3B 3.0bpw量子化（Basalt 0.11.0、RTX 5060 Ti 16GB、コンテキスト131,072、reasoning effort high、pi正本の継続実行指示、ファイルシステム隔離）を動かせば、EN正本PROMPT v2のラルフループでRealWorldバックエンド（Hurl 13/13・154/154）を無介入でrunあたり上限30イテレーション・20分以内に完走できる（EN n=3） | **検証** | pi 0.87.1 |

**EXP-001 — Ralphループ vs Plan-then-execute** (観測範囲で棄却)  
重複除去後のトークン代理指標はPTE 1,128,420、Ralph 136,506（8.27倍）。採点セットが異なるため同品質の費用比較ではない。 → [レポート](experiments/001-ralph-vs-plan-then-execute/report.md)

**EXP-002 — 韓国語 vs 英語パイプラインのトークン比較** (保留)  
KO平均114,605.5、EN平均112,463.5。平均差2,142は条件内の最大範囲23,033を下回る。 → [レポート](experiments/002-korean-vs-english/report.md)

**EXP-003 — PTE + スキル式の段階的開示** (基準未達（訂正）)  
トークン代理指標は22.45%減少（1,128,420 → 875,083）。事前基準30%未達のため検証判定を撤回。 → [レポート](experiments/003-pte-skills/report.md)

**EXP-004 — Ralphループ + スキル構造** (保留)  
スキルrunは117,352 / 118,311、KO基準比平均+2.81%。範囲は959で、無効果・2倍の変動という解釈を撤回。 → [レポート](experiments/004-ralph-skills/report.md)

**EXP-005 — Claude Code × Upstage Solar Pro 3 バックエンド** (保留)  
solar-1未完走（テスト実行0回・コミット0回、6/15 iteration時点で早期中断）：連携スタックは検証されたが、headless自律ループで許可待ち・コンテキスト超過の失敗モードが繰り返され完走軌道に乗らなかった。 → [レポート](experiments/005-solar-pro3-backend/report.md)

**EXP-006 — Claude Code × Upstage Solar Open 2 バックエンド** (保留)  
0/2完走だが完全プロトコルのrunは1回のみ（open2-1は1 iterで虚偽の完了申告により自己終了）：open2-2は15 iterationを使い切っても独立検証3/13ファイル（94/154リクエスト）に留まったが、solar-pro3に欠けていた自律TDDループを確立し単調収束したことで「行動層」のボトルネックが自律性から収束速度へ移った。 → [レポート](experiments/006-solar-open2-backend/report.md)

**EXP-007 — Solar Open 2 未完走原因の検死** (検証)  
3層を実証：①計測歪み（usage 3.07倍の過大計上——実際は483リクエスト・23.3M input、推定約$3.8でOpusの$6.41より低い）、②環境汚染（superpowersフック・グローバルCLAUDE.md注入で最低3 iterationを浸食）、③モデル行動欠陥（宣言のみで実行しないためコミット0回、thinking-only切断25回、課題逸脱の幻覚2件）。 → [レポート](experiments/007-solar-open2-autopsy/report.md)

**EXP-008 — Solar Open 2 無汚染クリーンrun——完走検証** (検証)  
**iteration 10/30で完走**：`.ralph-done`生成→ハーネスゲート13/13ファイル・154/154リクエスト通過→実験者の独立再検証2回一致。wall-clock約2時間53分、無介入・無中断、gitコミット4回（韓国語）まで履行。完走時点がEXP-006の上限（15）の内側なので、決定変数は上限増加ではなく**環境汚染の除去・無攪乱**だった。 → [レポート](experiments/008-solar-open2-clean-run/report.md)

**EXP-009 — Opus 5 Ralphループ（EXP-002 en条件、n=3）** (部分検証（n=3）)  
完走条項は検証：**3/3 run全てがiteration 1で単一セッション完走**（9分03秒–12分22秒、ゲート13/13・154/154 + 独立再検証各2回、コミット6–7個）。効率条項は未達で確定：時間分布（8.9–12.2分）が4.x（5.8–6.9分）と重ならない——ただし原因はサービング速度ではなく**一貫した出力量増加（+62%）を伴う行動プロファイルの変化**と判別。 → [レポート](experiments/009-opus5-ralph-en/report.md)

**EXP-010 — Opus 4.8 vs Opus 5 純粋A/B（同時点、各n=3）** (検証)  
完走6/6（全runがiteration 1、ゲート13/13・154/154）。事前登録指標を全て充足：**outputトークン分布の非重複**（4.8：29.6–37.1K vs 5：41.1–47.9K、平均+37%）・**gitコミット分布の非重複**（1–2個 vs 4–8個）、方向はEXP-009と同一（5 > 4.8）。世代差は時点・計測アーティファクトではなく実在するプロファイルと確定。 → [レポート](experiments/010-opus48-vs-opus5/report.md)

**EXP-011 — Codex CLI × gpt-5.6-sol RealWorldバックエンド完走検証** (検証)  
**iteration 1で完走**（ゲート13/13・154/154 + 独立再検証2回一致、codex exec 5分46秒・セッション1個・コミット3回、無介入）。 → [レポート](experiments/011-codex-gpt56-sol/report.md)

**EXP-012 — Claude Code × gpt-5.6-sol バックエンド（ccr）RealWorldバックエンド完走検証** (検証)  
**iteration 11/30で完走**（ゲート13/13・154/154 + 独立再検証2回一致、計58分・コミット11回）。ただしiteration 2でストリームのストール1件にハーネスレベルの介入（プロセス終了でiteration境界を復旧、モデル成果物には不介入）があった——下記のプロトコル課題を参照。 → [レポート](experiments/012-ccr-gpt56-sol/report.md)

**EXP-013 — Claude Code × qwen3.8-max 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証** (検証)  
**iteration 1で完走**（ゲート13/13・154/154 + 独立再検証2回一致、15分5秒・コミット4回・介入0、直結スタックのトラブルシューティング0件）。 → [レポート](experiments/013-qwen38max-direct/report.md)

**EXP-014 — Claude Code × kimi-k3 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証** (検証)  
**iteration 1で完走**（ゲート13/13・154/154 + 独立再検証2回一致、21分18秒・コミット4回・介入0、直結スタックのトラブルシューティング0件）。 → [レポート](experiments/014-kimi-k3-direct/report.md)

**EXP-015 — Claude Code × solar-open2 直結（ANTHROPIC_BASE_URL）RealWorldバックエンド完走検証** (検証)  
**iteration 2で完走**（成果物の直接再採点2回とも13/13・154/154一致、58分15秒・コミット2回。脚注：ゲート誤棄却1件——measure v3のポート検出欠陥で正当な完走を棄却、EXP-010 48-1の先例を適用）。 → [レポート](experiments/015-solar-open2-direct/report.md)

**EXP-016 — n=1完走条件3種の再現性拡充（各n=3）** (検証)  
**追加6 run全て完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0）。元のrunを含め3条件の完走率は**各3/3、合算9/9**。 → [レポート](experiments/016-n3-replication/report.md)

**EXP-017 — qwen3.8-max・kimi-k3 韓国語条件Ralphループ完走検証（各n=3）** (検証)  
**6/6 run全てiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0）。言語遵守も成立：全runのコミットメッセージ・READMEが韓国語。 → [レポート](experiments/017-ko-condition/report.md)

**EXP-018 — solar-open2直結の再現性拡充——プロバイダのエンドポイント終了により再現不可** (保留)  
モデル外的障害（事前登録基準）：実験開始時点でUpstageがAnthropic互換エンドポイント（`/v1/messages`）とsolar-open2 hosted APIを終了し、run自体が不可能。仮説は棄却ではなく**検証不可**。 → [レポート](experiments/018-solar-n3-replication/report.md)

**EXP-019 — ネイティブOpus 4.8・Opus 5・Codex×gpt-5.6-sol 韓国語条件完走検証（各n=3）** (検証)  
**9/9 run全てiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0）。言語遵守も全数成立：9 run全てコミットメッセージ・READMEが韓国語（英語圏モデルgpt-5.6-solを含む）。 → [レポート](experiments/019-ko-native-codex/report.md)

**EXP-020 — Claude Code × solar-pro4 直結完走検証（n=3）** (検証)  
**3/3完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、モデル介入0）。ただしpro4-1はゲート誤棄却（ハーネス起因）でループが延長——遡及再採点で有効完走iter 3を確定。 → [レポート](experiments/020-solar-pro4-direct/report.md)

**EXP-021 — Codex CLI × gpt-6-astra Ralphループ完走検証（n=3）** (検証)  
**3/3 run全てiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、セッション7分台・コミット3–4回）。 → [レポート](experiments/021-gpt6-astra-codex/report.md)

**EXP-023 — Claude Code × Fable 5.1 ネイティブRalphループ完走検証（n=3）** (検証)  
**3/3 run全てiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、セッション6–8分・コミット2–4回）。補助指標はOpus 5（EXP-009/010）比で**時間・output分布が重ならず下方へ**（6.2–7.8分 vs 8.9–17.6分、28.7–35.8K vs 41.1–48.4K）——Opus 5の出力量拡大プロファイルはFable 5.1では4.8水準に戻った。 → [レポート](experiments/023-fable51-ralph/report.md)

**EXP-025 — Claude Code × DeepSeek V4.1-Flash・V4-Pro 直結Ralphループ完走検証（EN・KO各n=3）** (検証)  
**12/12 run全てiteration 1で完走**（4条件各3/3、ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールド全件一致）。FlashはEN 4.6–6.0分で全条件最速帯・公開単価でrunあたり約$0.1、Proは12–16分・約$0.5。観測値であり一般的成功率・効率優位の証明ではない。 → [レポート](experiments/025-deepseek-direct/report.md)

**EXP-026 — Claude Code × Opus 5.5 ネイティブRalphループ完走検証（EN・KO各n=3）** (検証)  
**6/6 run全てiteration 1で完走**（EN 3/3・KO 3/3、ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールド全件`claude-opus-5-5`）。セッション4.0–8.4分（6 run中5 runが4.0–4.2分）・output 18.6–28.2Kでネイティブ Claude条件中最短・最低帯、Opus 5（8.9–17.6分・39–49K）とFable 5.1（6.2–7.8分・28.7–35.8K）の分布より下。観測値であり優位の確定ではない。 → [レポート](experiments/026-opus55-ralph/report.md)

**EXP-027 — Codex CLI × gpt-6-sol・gpt-6-luna Ralphループ完走検証（各n=3）** (検証)  
**sol 3/3・luna 3/3 全てiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、応答modelフィールド全件一致）。セッション: sol 4.8–5.2分・output 10.4–11.0K、luna 5.4–10.0分・output 13.4–21.5K。採点インフラのハング1件（D-1）はエージェントに介入せず処理し判定に影響なし。`ralph-model-benchmark`スキルで実施した最初の実験。観測値であり順位の確定ではない。 → [レポート](experiments/027-gpt6-sol-luna-codex/report.md)

**EXP-028 — Claude Code × Sonnet 5 ネイティブRalphループ完走検証（EN・KO各n=3）** (検証)  
**EN 3/3・KO 3/3 完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールドは全メッセージ`claude-sonnet-5`）。5 runはiteration 1で完走し、en-1はエージェント自身が作業を3 iterationに分けてiteration 3で完走（rejectedなし）。セッション11.2–16.8分・output 57.6–73.7Kで、同じハーネスのOpus 5.5（EXP-026）・Fable 5.1（EXP-023）の観測範囲より上。観測値であり順位の確定ではない。 → [レポート](experiments/028-sonnet5-ralph/report.md)

**EXP-029 — pi coding agent × kimi-k3・qwen3.8-max・deepseek-flash Ralphループ完走検証（EN各n=3）** (検証)  
**3条件すべて3/3完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールドは全件一致）。8 runはiteration 1で完走し、qwen-en-1は採点ポートを外部プロセスが占有していたためiteration 5で完走と記録された（iteration 1のコードも再採点で通過）。セッションはflash 1.9–4.1分（D-3再実行を反映）、kimi 9.5–9.9分、qwen 15.6–29.0分。このリポで初めての第3のハーネス（pi）であり、過去のClaude Code直結runとの比較はハーネスとAPI形式が交絡する。観測値であり順位の確定ではない。 → [レポート](experiments/029-pi-openweight/report.md)

**EXP-030 — pi coding agent × Opus 5.5・gpt-6-sol Ralphループ完走検証（EN各n=3）** (検証)  
**2条件とも3/3完走、6 runすべてiteration 1**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールドは全件一致）。セッションはOpus 5.5が3.1–4.9分、gpt-6-solが4.2–5.6分で、ネイティブエージェントの基準線（EXP-026 Opus 5.5 4.0–8.4分、EXP-027 gpt-6-sol 4.8–5.2分）と範囲が重なる。観測値であり順位の確定ではない。 → [レポート](experiments/030-pi-frontier/report.md)

**EXP-031 — Claude Code × Sonnet 5.5 ネイティブ Ralphループ完走検証（EN・KO各n=3）** (検証)  
**EN 3/3・KO 3/3、6 runすべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールドは全件`claude-sonnet-5-5`）。セッション2.5–4.2分、output 15.2–20.9K、API呼び出し16–24回、Bashのみ使用で、同じネイティブハーネスのOpus 5.5・Fable 5.1・Sonnet 5より短く少ない。ハーネスが空きポートを`PORT`で注入した最初の実験。日付・CLIバージョンが交絡する観測値であり順位の確定ではない。 → [レポート](experiments/031-sonnet55-ralph/report.md)

**EXP-032 — pi coding agent × Sonnet 5.5 Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3、すべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、介入0、応答modelフィールドは全件`claude-sonnet-5-5`）。セッション1.8–3.2分、output 10.9–14.7K、リクエスト13–23回で、同日のClaude Code × Sonnet 5.5（EXP-031 EN 2.9–4.2分・15.2–20.0K）やpi × Opus 5.5（EXP-030 3.1–4.9分）より短く少ない。エージェントとAPI経路が同時に異なるため組み合わせ全体の差であり、順位の確定ではない。 → [レポート](experiments/032-pi-sonnet55/report.md)

**EXP-033 — Codex CLI × gpt-6.1-sol Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3、すべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、応答modelフィールド15件すべて`gpt-6.1-sol`）。セッション6.2–9.8分・output 10.0–16.2Kで、同じハーネスのgpt-6-sol（EXP-027、4.8–5.2分）より長い。Codexにこのモデルのローカルメタデータがなく（fallback）、CLIバージョンと日付も異なるため、モデルの優劣は確定しない。 → [レポート](experiments/033-gpt61-sol-codex/report.md)

**EXP-034 — pi coding agent × gpt-6.1-sol Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3、すべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、応答modelフィールド96件すべて`gpt-6.1-sol`、thinking `medium`）。セッション8.3–9.2分・output 12.5–13.3Kで、pi × gpt-6-sol（EXP-030、4.2–5.6分）より長い。同日に両ハーネスで同じ傾向だが、日付とユーザー定義モデル項目が異なるため、モデルの優劣は確定しない。 → [レポート](experiments/034-pi-gpt61-sol/report.md)

**EXP-035 — Antigravity CLI × gemini-3.8-flash Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3完走**（run 1・2はiteration 1、run 3はエージェント自身が実行したハーネス採点器がagyを終了させたためiteration 2 — D-1）。ゲートpass + 独立再検証各2回13/13・154/154一致、全runでGemini APIキー認証・`gemini-3.8-flash-high`を確認。セッション15.5–22.4分。 → [レポート](experiments/035-agy-gemini38-flash/report.md)

**EXP-036 — pi coding agent × gemini-3.8-flash Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3、すべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、応答333件すべて`gemini-3.8-flash`、thinking `high`）。セッション13.1–15.6分。run 3はエージェントがハーネスファイルと以前のrunのログを読んだため注記対象（D-2）。 → [レポート](experiments/036-pi-gemini38-flash/report.md)

**EXP-037 — Claude Code × Haiku 5.5 ネイティブ Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3完走**（run 2・3はiteration 1、run 1はiteration 1がスキャフォールド後に自ら終了したためiteration 2）。ゲートpass + 独立再検証各2回13/13・154/154一致、応答はすべて`claude-haiku-5-5`。セッション5.1–7.9分、output 49.0–57.6K、公開単価換算でrun当たり$0.06–0.16とClaude系条件で最低。run 1は露出していたcontext7 MCPを呼び出した。 → [レポート](experiments/037-haiku55-ralph/report.md)

**EXP-038 — pi coding agent × Haiku 5.5 Ralphループ完走検証（EN n=3）** (検証)  
**EN 3/3、すべてiteration 1で完走**（ゲートpass + 独立再検証各2回13/13・154/154一致、応答はすべて`claude-haiku-5-5`、thinking `medium`）。セッション5.4–5.9分、output 50.0–55.4K、公開単価換算でrun当たり$0.05–0.09。run 1ではエージェントの`pgrep`出力で他プロセスの秘密値がセッション記録に残った（D-1）。保管版はマスキング済み。 → [レポート](experiments/038-pi-haiku55/report.md)

**EXP-042 — Claude Code × Spark級 Qwen 3種 直結（中断）** (保留（実験中断）)  
9 run中5 runで中断。flash 2/2、q27 1/1、coder 1/2が完走（すべて再検証13/13）。エンドポイントがtool_resultトークンをusageから除外するため自動圧縮が働かず、qwen3-coder-nextは入力上限204,800に達し、2 runの換算コストは下限で約$89（推定）。 → [レポート](experiments/042-spark-qwen-direct/report.md)

**EXP-043 — pi × gpt-oss-120b（Amazon Bedrock）** (棄却（20分上限）)  
0/3。上限内のiterationはすべて0/13で、上限を超えて実行した約120分でも合格なし。エージェントが`npm run dev`をフォアグラウンドで実行して停滞する失敗が繰り返された。上限は実行中に4時間から20分へ変更。Bedrock公開単価で約$2.2。 → [レポート](experiments/043-pi-gptoss120b-bedrock/report.md)

**EXP-044 — pi × Spark級 Qwen 3種（中断）** (保留（実験中断）)  
ユーザー判断で最初のrun（flash-en-1、iteration 1）開始7分後に中断し、9 run中0 runが終了。pi経由でこのエンドポイントのusageが正常に記録されることだけを確認した。 → [レポート](experiments/044-pi-spark-qwen/report.md)

**EXP-045 — pi × Qwen 3.8 27B（DashScope）** (検証)  
3/3 runがiteration 1で完走（セッション8.8–12.1分、API呼び出し43–49回、公開単価換算でrun当たり約$0.22–0.24）。ハーネス欠陥でコストガードが$0のみを記録した（D-1）が判定には影響せず、修正済み。 → [レポート](experiments/045-pi-qwen38-27b/report.md)

**EXP-046 — pi × GLM-5.3-Flash（Z.ai）** (検証)  
3/3 runがiteration 1で完走（セッション7.1–11.0分、API呼び出し30–54回、従量課金の公開単価換算でrun当たり約$0.04–0.07）。本リポジトリ初のGLM計測。 → [レポート](experiments/046-pi-glm53-flash/report.md)

**EXP-047 — pi × Gemini 4 Argon（Gemini API、ユーザー定義モデル項目）完走検証（EN n=3）** (検証)  
EN 3/3がすべてiteration 1で完走。ゲート通過と独立再検証2回がすべて13/13·154/154で一致し、介入なし。セッション12.2–16.2分、API呼び出し46–66回、公開単価換算でrunあたり約$0.85–0.89。 → [レポート](experiments/047-pi-gemini4-argon/report.md)

**EXP-048 — Claude Code × DeepSeek V4.1-Flash-1017 直結 完走検証（EN n=3）** (検証)  
EN 3/3がすべてiteration 1で完走。ゲート通過と独立再検証2回がすべて13/13·154/154で一致し、介入なし。セッション3.0–4.9分、公開ピーク単価換算でrunあたり約$0.06–0.08。outputとコストはEXP-025（9月の重み）の範囲下端以下だったが、クライアント版と実行時期も異なる。 → [レポート](experiments/048-deepseek-flash-1017/report.md)

**EXP-049 — pi × Muse Spark Open（OpenRouter、Together固定）完走検証（EN n=3）** (検証)  
EN 3/3がすべてiteration 1で完走。ゲート通過と独立再検証2回がすべて13/13·154/154で一致し、介入なし。セッション5.2–6.7分、OpenRouterの生成記録でrunあたり$0.45–0.67（公開単価換算と一致）。168回の呼び出しはすべてTogetherが処理。 → [レポート](experiments/049-pi-muse-spark-open/report.md)

**EXP-050 — pi × DeepSeek V4.1-Flash-1017 完走検証（EN n=3）** (検証)  
EN 3/3がすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、介入なし。セッション4.4–4.9分、公開単価(ピーク)換算でrunあたり$0.05–0.07。 → [レポート](experiments/050-pi-deepseek-flash-1017/report.md)

**EXP-051 — pi × Kimi K3.1 Pro・Pro Highspeed 完走検証（EN n=3）** (検証)  
両条件とも3/3、6 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、介入なし。セッションはPro 7.3–10.2分、Highspeed 3.7–5.2分、公開単価換算でrunあたりPro $0.45–0.60・Highspeed $0.57–0.98。 → [レポート](experiments/051-pi-kimi-k31/report.md)

**EXP-052 — Claude Code × Kimi K3.1 Pro・Pro Highspeed 直結 完走検証（EN n=3）** (部分検証)  
Highspeedは3/3(検証)、Proは2/3(部分検証)。Proの3番目のrunはコード上13/13・154/154を通過したが、ハードコードしたポート8000を待つループで2イテレーションが停滞し、20分の上限内に完了を宣言できなかった。停滞監視による終了は6 run中3 runで発生。公開単価換算でrunあたりPro $0.67–0.93・Highspeed $1.00–1.40。 → [レポート](experiments/052-kimi-k31-direct/report.md)

**EXP-053 — pi × GLM-5.3・GLM-5.3-Prime（OpenRouter）完走検証（EN n=3）** (検証)  
両条件とも3/3、6 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、介入・停滞なし。セッションはGLM-5.3 6.1–7.6分、Prime 5.8–8.1分、公開単価換算でrunあたりGLM-5.3 $0.41–0.50・Prime $0.92–1.95で、OpenRouterの呼び出し別請求記録と一致。PROMPT v2の最初の実験。 → [レポート](experiments/053-pi-glm53/report.md)

**EXP-054 — Codex × gpt-6.1-terra 完走検証（EN n=3）** (検証)  
3/3 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、介入・停滞なし。セッションは1分40秒–2分10秒でこのリポ最短帯、公開API単価換算でrunあたり約$0.09–0.12(サブスクリプションOAuthのため請求なし)。gpt-6.1-sol(EXP-033)との差はCodexバージョンとPROMPT v1→v2の交絡を含む。 → [レポート](experiments/054-gpt61-terra-codex/report.md)

**EXP-055 — pi × gpt-6.1-terra 完走検証（EN n=3）** (検証)  
3/3完走。ただし完走はイテレーション6・5・7。モデルは各イテレーションで機能群を1つ実装・コミットし、自らターンを終えた(stopReason stop、エラーなし)。セッション4分3秒–4分44秒、公開API単価換算でrunあたり約$0.11–0.15(請求なし)。同じモデルはCodex(EXP-054)ではイテレーション1で完走した。Codexの基本指示には「Autonomy and persistence」節があり、piの既定システムプロンプトにはない。 → [レポート](experiments/055-pi-gpt61-terra/report.md)

**EXP-056 — pi × gpt-6.1-terra PROMPT v1 再実験（中断）** (保留)  
run 1はイテレーション1で完走しなかった(イテレーション1–3で0/13→3→10ファイル)。EXP-055と同じく1イテレーションに機能群1つずつ進めた。ユーザーの指示で中断し、run 2・3は実行していない。観測は仮説に反する方向(n=1)。 → [レポート](experiments/056-pi-gpt61-terra-v1/report.md)

**EXP-057 — pi × gpt-6.1-terra + 持続実行指示（EN n=3、持続指示入りpi正本の最初の結果）** (検証)  
3/3がイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154。セッション1分38秒–1分47秒、公開API単価換算でrunあたり約$0.05–0.07(請求なし)。指示なし(EXP-055、同日)は5–7イテレーション・4–5分だった。実行時は非正本スタックだったが、2026-10-28に同じ指示がpiの正本に入り、新しいpi正本条件の最初の結果となった。それ以前のpi結果は指示なしで実行された。 → [レポート](experiments/057-pi-gpt61-terra-persist/report.md)

**EXP-059 — Claude Code × Fable 5.2 ネイティブ完走検証（EN n=3）** (検証)  
3/3 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、応答56件すべてclaude-fable-5-2。セッション4.2–4.8分、output 23.3–25.7K、公開API単価換算でrunあたり約$2.37–2.47(サブスクリプションのため請求なし)。Fable 5.1(EXP-023)より短くoutputも約20%少ないが、Claude CodeバージョンとPROMPT v1→v2の交絡を含む。 → [レポート](experiments/059-fable52-ralph/report.md)

**EXP-060 — pi × Meta Muse Ember(OpenRouter)完走検証（EN n=3）** (検証)  
AC電源の3/3 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、OpenRouter generation 114件すべてMetaが提供(meta/muse-ember-20261109)。セッション1分48秒–3分39秒、請求はrunあたり$0.028–0.056(公開単価換算と一致)。先にバッテリー・低電力モードで実行した3 runも3/3イテレーション1で完走したが、ローカルツール時間が約2倍(中央値62秒対30秒)で、比較記録として保管した。 → [レポート](experiments/060-pi-muse-ember/report.md)

**EXP-061 — pi × K-EXAONE 2.5（EXAONE API）完走検証** (棄却)  
上限を60分・停滞900秒に緩めても0/3。出力速度約20 tok/sで長い応答が停滞監視に繰り返し掛かり、最良runも60分で4/13ファイルに留まった。 → [レポート](experiments/061-pi-k-exaone25/report.md)

**EXP-063 — Antigravity CLI × Gemini 4 Carbon・Neon・Hydrogen(サブスクリプション認証)完走検証(モデルごとEN n=3)** (検証)  
9 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、全runでサブスクリプション認証(authMethod=consumer)と要求した-highモデルへの解決を確認。セッションはHydrogen 4:04–4:39、Neon 6:22–6:58、Carbon 12:51–14:36。サブスクリプション実行のためAPI請求なし、公開単価換算はrunあたりHydrogen約$0.5、Neon約$0.9、Carbon $0.8–1.0。更新されたOAuthトークンが隔離HOMEにコピーされず1 runが認証に失敗したため、トークンのコピーとrun前の認証確認をハーネスに追加して再実行した。 → [レポート](experiments/063-agy-gemini4/report.md)

**EXP-064 — pi × Upstage Solar Mini 4.5 Preview(ファイルシステム隔離、公開EN n=2・参考n=3)・Solar Pro 4・Solar Pro 4 Contributor(各EN n=1)完走探索** (探索 — 公開4/4完走)  
公開runはすべて完走し、ゲートと独立再検証2回がすべて13/13・154/154。Mini 4.5 Previewは、エージェント自身のリポジトリ外の読み取りを遮断するmacOSサンドボックス下で2/2がイテレーション1で5:49と6:52(6:52はHTTP 429エラー13件によるスロットリング待ち37秒を除いた値で、記録値は7:29。もう一方は429なし)。それ以前の隔離Mini 3 runはレート制限エラーが4・62・77件出たため、ユーザー指示で参考データに下げた(スロットリング待ちを除き4:06–7:38、記録値4:18–12:03)。さらに前の非隔離Mini 4 runは公開指標から除外した(ユーザー指示で除外1件、ハーネスと直前runのコードを読んだ1件、以前のrunのコードを見つけてコピーした代替run 1件は無効)。Pro 4はイテレーション2で38:26、Pro 4 Contributorはイテレーション1で17:22。Upstage定価基準の推定コストはrunあたりMini $0.07と$0.13、Pro 4 $1.73、Contributor $0.73(Pro 4定価で換算)。Miniの429の原因は確認できておらず、分あたりトークン上限(Miniは150万トークン/分)でのスロットリングの可能性があるため、スロットリングのないMini測定にはUpstageへの上限引き上げ依頼が必要になる可能性が高い。n=1のためcontributorモデルの性能がPro 4と同じかどうかは判定しない。以後のSolar Pro 4実験はcontributor版のみで実行する。 → [レポート](experiments/064-pi-upstage-solar/report.md)

**EXP-065 — pi × Inkling 2 Mini(OpenRouter、PrimeIntellect)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(3:49・4:20・6:12)。ゲートと独立再採点2回がすべて13/13・154/154で一致した。Inkling 2 Miniは活性3.4B(総26.4B)のオープンウェイトMoEである。194件の呼び出しはすべてPrimeIntellectが処理し、OpenRouterの請求額はrunあたり$0.037–0.075で公開単価(100万トークンあたり入力$0.06・出力$0.24、推論トークンは出力として課金)による換算と一致した。初回起動ではファイルシステム隔離がpi正本の継続実行指示ファイルの読み取りを拒否し、piが指示なしで実行していたため約45秒で停止した。ハーネスを修正して再実行した。同じ欠陥はEXP-064の隔離runにも該当する。 → [レポート](experiments/065-pi-inkling2-mini/report.md)

**EXP-066 — pi × Inkling 2 Mini(OpenRouter、PrimeIntellect fastエンドポイント)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(2:37・4:18・3:14)。ゲートと独立再採点2回がすべて13/13・154/154で一致した。212件の呼び出しはすべてPrimeIntellectが処理し、OpenRouterの請求額はrunあたり$0.101–0.224でfastエンドポイントの公開単価(100万トークンあたり入力$0.15・出力$0.60、標準の2.5倍)による換算と一致した。同日に標準fp4エンドポイントで実行したEXP-065と比べるとセッション時間の中央値は短かった(3:14対4:20)が、範囲が重なり各条件3 runのみのため、エンドポイント間の速度差は主張しない。runあたりのコストはEXP-065の約2–4倍だった。 → [レポート](experiments/066-pi-inkling2-mini-fast/report.md)

**EXP-067 — pi × Upstage Solar Mini 4.5(正式リリース版)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(6:40・7:13・6:20)。ゲートと独立再採点2回がすべて13/13・154/154で一致し、HTTP 429と接続エラーは0件だった。定価(100万トークンあたり入力$0.10・出力$0.40・キャッシュ$0.01)換算の推定コストはrunあたり$0.067–0.138で、実行時点の90%プロモーション価格では約$0.007–0.014になる(実際の請求額は未確認)。2026-12-04の初回実行で、隔離が共用の/tmpを対象にしていないハーネスの欠陥が見つかった。runが過去の実験の残した仕様コピーと直前runのサーバーログを読んでいたため、run開始時点で存在する/tmpの項目を拒否するよう修正し、同日の9 runは参考資料とした。 → [レポート](experiments/067-pi-solar-mini45/report.md)

**EXP-068 — pi × Qwen 4(qwen4-35b-a3b・qwen4-max)完走検証(EN n=3)** (検証(M-59 3/3、M-60 3/3))  
6 runすべてがイテレーション1で完走し、ゲートと独立した再採点2回はすべて13/13・154/154、APIエラーは0件。セッション時間はqwen4-35b-a3bが5:20–9:56、qwen4-maxが4:23–4:38。runあたりの換算コストはa3bが$0.017–0.032、maxが$0.27–0.28で、どちらもキャッシュ読み取り単価の仮定(a3bはモデル文書の$0.003で未確認、maxは入力の10%)を含み、実際の請求は未確認。各モデルn=3のため速度の優劣は判定しない。 → [レポート](experiments/068-pi-qwen4/report.md)

**EXP-069 — Codex × gpt-6.3-astra(effort low)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(2:55・2:39・2:39)。ゲートと独立した再採点2回はすべて13/13・154/154で、利用上限やストリームのエラーは0件。出力はrunあたり5.2–5.5Kトークンで、そのうち推論トークンは24–61のみ。Standard単価(100万トークンあたり入力$8・キャッシュ入力$0.40・出力$40)でのAPI換算コストはrunあたり$0.51–0.58。ChatGPTサブスクリプションOAuthで実行したため実際の支出はない。effort lowはユーザー指定(モデルの既定はmedium)。Codex 0.177.4は`codex exec`の承認ポリシー既定がon-request(0.164.0のログはnever)で、承認要求は0件だった。 → [レポート](experiments/069-gpt63-astra-low-codex/report.md)

**EXP-070 — Codex × gpt-6.3-astra(effort medium)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(3:48・3:43・3:55)。ゲートと独立した再採点2回はすべて13/13・154/154。出力はrunあたり7.0–7.5Kトークンで、そのうち推論トークンは97–195。effort low(EXP-069、同じCodex CLI 0.177.4・ハーネス・承認ポリシー既定、1日前に実行)と比べ、セッション時間・出力・モデル要求数(27–31対18–21)・総入力がすべて大きく、範囲は重ならなかった(各n=3)。Standard単価(100万トークンあたり入力$8・キャッシュ入力$0.40・出力$40)でのAPI換算コストはrunあたり$0.76–0.85(lowは$0.51–0.58)。ChatGPTサブスクリプションOAuthで実行したため実際の支出はない。 → [レポート](experiments/070-gpt63-astra-medium-codex/report.md)

**EXP-071 — pi × gpt-6.3-astra(thinking low)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(2:21・2:03・2:21)。ゲートと独立した再採点2回はすべて13/13・154/154。出力はrunあたり4.0–4.8Kトークン(推論0–26)。同じモデル・effortのCodex CLI 0.177.4(EXP-069、1日前)と比べ、セッション時間・総入力(104–190K対349–402K)・最大プロンプト(11.4–15.3K対25.4–27.0K)がすべて小さく範囲は重ならなかった。これはハーネスの組み合わせ全体(システムプロンプト、ツール、持続指示、隔離)の差であり、各n=3。Standard単価でのAPI換算コストはrunあたり$0.38–0.50で、ChatGPTサブスクリプションOAuthで実行したため実際の支出はない。起動前、smokeの持続指示プローブが偽の失敗を出した(モデルはシステム指示の引用要求にNONEと答えたが、合言葉テストでは指示が届いていた)ため、スキルのプローブを合言葉方式に変更した。 → [レポート](experiments/071-pi-gpt63-astra-low/report.md)

**EXP-072 — Antigravity CLI × Gemini Helium(effort high、サブスクリプション)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(2:58・2:24・2:31)。ゲートと独立した再採点2回はすべて13/13・154/154で、すべての要求がgemini-helium-highに送られた。出力はrunあたり26.7–29.4Kトークン(thinking 6.4–9.6K)。同じ単価のGemini 4 Hydrogen(EXP-063、agy 1.5.14、effort high:4:04–4:24、thinking 12.8–14.0K)と比べ、セッションは短くthinkingは約半分で範囲は重ならなかった。agyのバージョンと実行日も異なるため、組み合わせ全体の差である。API換算コストはrunあたり$0.41–0.46で、サブスクリプション認証のため実際の支出はない。agyは実行当日に1.5.30から1.6.1へ自動更新された。 → [レポート](experiments/072-agy-gemini-helium-high/report.md)

**EXP-073 — Antigravity CLI × Gemini Helium(effort low、サブスクリプション)完走検証(EN n=3)** (検証)  
3/3 runがイテレーション1で完走(3:19・2:51・2:49)。ゲートと独立した再採点2回はすべて13/13・154/154で、すべての要求がgemini-helium-lowに送られた。同じ朝に実行したeffort high(EXP-072)と比べ、thinkingは約1/3(2.2–3.3K対6.4–9.6K)、出力は約20%少なく(21.6–22.7K対26.7–29.4K)範囲は重ならなかった。しかしモデル応答回数が増えた(planner step 26–42対23–27)ため、セッション時間は短くならなかった(2:49–3:19対2:24–2:58、重なる)。API換算コストはrunあたり$0.37–0.49でhigh($0.41–0.46)と重なる。サブスクリプションのため実際の支出はない。各n=3。 → [レポート](experiments/073-agy-gemini-helium-low/report.md)

**EXP-074 — Claude Code × Opus 5.6 ネイティブ完走検証（EN n=3）** (検証)  
3/3 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、応答26件すべてclaude-opus-5-6。セッション3.6–3.9分、output 22.4–25.1K、公開API単価換算でrunあたり約$1.30–1.39(サブスクリプションのため請求なし)。最初の3 runは参考資料: ユーザーが導入したsuperliteプラグインが全runにOpus 5.6のレビュー用サブエージェントを追加したため、プロセス単位でプラグインを無効化して再実行した(D-1)。Opus 5.5(EXP-026)とは時点・Claude Codeバージョン・PROMPT v1→v2が交絡。 → [レポート](experiments/074-opus56-ralph/report.md)

**EXP-075 — Claude Code × Sonnet 5.6 ネイティブ完走検証（EN n=3）** (検証)  
3/3 runすべてイテレーション1で完走。ゲートと独立再検証2回がすべて13/13・154/154、応答44件すべてclaude-sonnet-5-6。セッション3.2–4.6分、output 24.8–30.0K、公開API単価換算でrunあたり約$0.70–0.85(サブスクリプションのため請求なし)。最初の3 runは参考資料: ユーザーが導入したsuperliteプラグインが全runにOpus 5.6のレビュー用サブエージェントを追加したため、プロセス単位でプラグインを無効化して再実行した(D-1)。Sonnet 5.5(EXP-031)とは時点・Claude Codeバージョン・PROMPT v1→v2が交絡。 → [レポート](experiments/075-sonnet56-ralph/report.md)

**EXP-076 — pi × ローカルQwen 4（Basalt、RTX 5060 Ti 16GB）完走検証（EN n=3）** (検証)  
16GBのコンシューマー向けGPU 1枚で動かした量子化モデルが3/3 runすべてイテレーション1で完走し、ゲートと独立した再採点2回はすべて13/13・154/154。run 1の実行中に別のクライアントがエンジンを同時に使ったため、その時間は参考資料とし、1 runを追加した（D-1、追加runも完走）。エンジンを単独で使った3 runのセッションは3:06–3:50、outputは24.1–31.8K。API課金はなく、電力コストは測定していない。 → [レポート](experiments/076-pi-qwen4-local-basalt/report.md)

<!-- RESULTS:END -->

### 総合インサイト（2026-09-21訂正反映）

- EXP-001の訂正後のPTE/Ralph比率は8.27倍。採点セットが異なり同品質の費用比較ではない。
- EXP-003は22.45%減で事前基準30%未達。EXP-004の2倍変動・無効果の解釈は撤回。
- 初回iterationの成功は当該条件での実装可能性を示す。反復による回復と保守性能は別途評価が必要。
- 3回の成功や異なる時点の時間から一般順位や因果関係を断定しない。サブスクリプション費用の未測定は無料を意味しない。

9. **DeepSeek V4.1-Flashは直結標準を無調整で通過し、全条件最速帯・最低コストのプロファイルを示した（EXP-025）。** env 3要素の差し替えだけでFlash・V4-ProともEN・KO各3/3、計12/12 iter 1完走（応答modelフィールド全件維持）。Flash EN 4.6–6.0分・runあたり換算約$0.1（キャッシュヒット入力$0.006/M）でCodex×sol（5.3–10.0分）より下の帯、Proは12–16分・約$0.5でoutputが1.5倍。時点・ハーネスの交絡により速度・コスト優位は確定せず、直結再利用性の事例（4社目）とプロファイル記録として残す。
10. **Opus 5.5はモデルIDの差し替えだけでネイティブハーネスを通過し、ネイティブClaude条件中で最短・最低出力のプロファイルを示した（EXP-026）。** EN・KO各3/3、計6/6 iter 1完走（再検証各2回一致）。6 run中5 runが4.0–4.2分・output約20KでFable 5.1（6.2–7.8分・28.7–35.8K）とOpus 5（8.9–17.6分・39–49K）の分布より下にあり、KOでも同じ帯を維持した。第8項の解釈（出力量拡大はOpus 5固有の特性）と整合する。ただし時点・CLIバージョンが異なる基準線との並置かつn=3の観測であり、速度優位は同時期の交差再測定まで確定しない。 （EXP-031でSonnet 5.5がこの最短・最少の基準をさらに更新した — 15番参照。）
11. **GPT-6系3モデル（astra・sol・luna）はいずれもCodexハーネスでモデルIDの差し替えだけで完走した（EXP-021・027）。** sol・luna各3/3 iter 1完走（応答modelフィールド全件一致）。solは3 run全て4.8–5.2分・output約11Kでばらつきが小さく、lunaは5.4–10.0分・output 13.4–21.5Kで、「fast」の位置付けに反しこの課題ではsolより短いrunはなかった。astra（EXP-021、7分台）とは時点・CLIバージョンが異なるためモデル差とは断定しない。EXP-027は新モデルのベンチマーク手順をまとめた`ralph-model-benchmark`スキルの初適用である。
12. **Sonnet 5もネイティブハーネスでEN・KOともに完走したが、同じハーネスの上位モデルより遅く出力が多かった（EXP-028）。** EN 3/3・KO 3/3完走（応答modelフィールドは全メッセージ`claude-sonnet-5`）。5 runはiteration 1で終わり、en-1はエージェントがスキャフォールド・テスト準備・実装を3 iterationに分けてiteration 3で完走した（rejectedなし）。セッション11.2–16.8分・output 57.6–73.7Kで、Opus 5.5（EXP-026、4.0–8.4分・18.6–28.2K）・Fable 5.1（EXP-023）の観測範囲より上。測定日・Claude Codeバージョンが異なるためモデル単独の差とは断定しない。
13. **第3のハーネスpiも変換レイヤーなしでオープンウェイト系3モデルで完走した（EXP-029）。** pi coding agentを各提供者のOpenAI互換エンドポイントに直結し、kimi-k3・qwen3.8-max・deepseek-flashが各EN 3/3、計9/9完走した（応答modelフィールド全件一致、ハーネスのトラブルシューティング0件）。8 runはiteration 1で終わり、qwen-en-1は採点ポートを外部プロセスが占有していたためiteration 5と記録された（iteration 1のコードも再採点で通過）。セッションはflash 1.9–4.1分（D-3再実行を反映）、kimi 9.5–9.9分、qwen 15.6–29.0分。同じモデルの過去のClaude Code直結run（EXP-013・014・025）とはハーネスとAPI形式（Anthropic互換とOpenAI互換）が同時に異なるため、差をpiの効果として分離しない。これによりRalphループベンチマークはClaude Code・Codex・piの3ハーネスで同じ手順で再現できる。
14. **piはベンダーの基準モデルでも完走した（EXP-030）。** piでOpus 5.5（Anthropic APIキー直結）とgpt-6-sol（ChatGPT OAuth）を動かし、各EN 3/3、6 runすべてiteration 1で完走した。セッションはOpus 5.5が3.1–4.9分、gpt-6-solが4.2–5.6分で、ネイティブエージェントの基準線（EXP-026 Claude Code 4.0–8.4分、EXP-027 Codex 4.8–5.2分）と範囲が重なり、outputはpi側が少なかった（Opus 5.5 16.6–19.8K対18.6–28.2K、gpt-6-sol 7.0–8.6K対10.4–11.0K）。エージェントとAPI経路（システムプロンプト・ツール・thinkingの渡し方・キャッシュTTL）が同時に異なるため、この差は組み合わせ全体の差であり、piの効果とは断定しない。
15. **Sonnet 5.5はネイティブハーネスでこれまでのClaude条件の中で最も短い経路で完走した（EXP-031）。** EN 3/3・KO 3/3、6 runすべてiteration 1で完走（再検証各2回一致、応答modelフィールドは全件`claude-sonnet-5-5`）。セッション2.5–4.2分・output 15.2–20.9K・API呼び出し16–24回で、同じネイティブハーネスのOpus 5.5（4.0–8.4分・22–41回）・Fable 5.1・Sonnet 5（11.2–16.8分・82–140回）の分布より下にあり、6 runすべてRead/Write/EditなしでBashだけでファイルを作成した。前世代Sonnet 5との差は大きいが、測定日・Claude Codeバージョン・ハーネスのポート注入（この実験から空きポートを`PORT`で注入）が同時に異なるため、モデル単独の効果とは断定しない。
16. **pi × Sonnet 5.5はこのリポで最も短い完走セッションを記録した（EXP-032）。**（最短記録はEXP-054で更新 — 21番） piでSonnet 5.5（Anthropic APIキー直結）を動かし、EN 3/3すべてiteration 1で完走した（再検証各2回一致、応答modelフィールドは全件`claude-sonnet-5-5`）。セッション1.8–3.2分（最短1分49秒）・output 10.9–14.7Kで、同日のネイティブClaude Code × Sonnet 5.5（EN 2.9–4.2分・15.2–20.0K）より短く少なかった。pi 0.87.1の内蔵リストにこのモデルがないため内蔵Sonnet 5定義を複製したユーザー定義項目で呼び出しており、エージェント・thinkingの渡し方・キャッシュTTLも同時に異なるため、この差をpi単独の効果とは断定しない。
17. **Gemini（gemini-3.8-flash）もAntigravity CLIとpiの両ハーネスで完走したが、他のFlash級モデルよりセッションが長かった（EXP-035・036）。** Gemini APIキーでAntigravity CLI（agy 1.3.1、effort high）とpi（thinking high）がそれぞれEN 3/3、計6/6完走した。agyはrun 1・2がiteration 1で、run 3はエージェント自身が実行したハーネス採点器がagyプロセスを終了させたためiteration 2で完走した。セッションはagy 15.5–22.4分、pi 13.1–15.6分で、runあたりのモデル応答は100–192回とpi × deepseek-flash（EXP-029、25–40回・1.9–4.1分）よりはるかに多かった。両実験でrunディレクトリがハーネスディレクトリ内にあり、エージェントが採点器や以前のrunの記録にアクセスできる構造問題が明らかになった（EXP-029のセッション3件でも確認）。分離が今後の課題である。
18. **Haiku 5.5はネイティブハーネスで完走し、公開単価換算コストはClaude系条件で最も低かった（EXP-037）。** EN 3/3完走（run 2・3はiteration 1、run 1はiteration 1がスキャフォールド後に完了宣言なしで終了したためiteration 2）。再検証各2回一致、応答modelフィールドはすべて`claude-haiku-5-5`。セッション5.1–7.9分・output 49.0–57.6K・API呼び出し38–59回とSonnet 5.5（EXP-031）より長く多かったが、単価がSonnet 5.5の1/20のためrun当たり換算は$0.06–0.16（中央値$0.09）。この値はプロンプト100K超リクエストの5倍単価を含む。シェルにexportされたAPIキーのため、この実験はサブスクリプションではなくAPIキーで実行された（D-1）。そのため実際に課金され、キャッシュは5分TTLで、サブスクリプションで実行した他のネイティブ条件とは認証方式が異なる。非隔離条件のためrun 1は露出したcontext7 MCPを呼び出した。日付・CLIバージョンの交絡があり優劣とは確定しない。
19. **pi × Haiku 5.5も3/3、すべてiteration 1で完走した（EXP-038）。** 同日のClaude Code × Haiku 5.5（EXP-037）とoutput（50.0–55.4K）・呼び出し回数（38–46回）は同程度の範囲で、セッションは5.4–5.9分とばらつきが小さかった。開始プロンプトが約3KとClaude Code（約32K）より小さく、100K超のリクエストは3件のみで、換算コストはrun当たり$0.05–0.09。run 1ではエージェントが`pgrep -fl`で同じマシンの他プロセスのコマンドラインを出力し、その中の秘密値がセッション記録に残った（D-1、保管版はマスキング済み）。環境変数の除去だけでは、エージェントが他プロセスの情報を読むことは防げない。
20. **DGX Spark 1台に載るオープンウェイトモデルで、初めて完走失敗と提供者の計測欠陥が出た（EXP-042・043・044）。** pi × Bedrock gpt-oss-120bは20分上限で0/3だった（EXP-043）。開発サーバーをフォアグラウンドで実行して停滞する失敗と、起動しないコードのコミットが繰り返され、上限を超えて約120分実行しても合格しなかった。Claude Code × DashScope直結のQwen 3種（EXP-042）はflash 2/2・q27 1/1・coder 1/2の完走後に中断した。DashScopeのAnthropic互換エンドポイントがusageからtool_resultトークンを除外して報告するため自動圧縮が働かず、入力上限が小さいqwen3-coder-nextは400エラーを繰り返し、2 runの換算コストは下限で約$89だった。同じエンドポイントを使った過去の実験（EXP-013・016・017）のトークン数値は再点検が必要。EXP-044（pi × Qwen 3種）は最初のrunで中断した。このまとまりからrun上限を4時間から20分に短縮したため、完走率を以前の実験と直接比較しない。その後、pi × qwen3.8-27b（EXP-045、30分上限）は3/3をiteration 1で完走した（セッション8.8–12.1分、公開単価換算でrun当たり約$0.22–0.24）。同じ27bのClaude Code直結（EXP-042、25.3分・$1.29）より短く安価だったが、ハーネス・API形式・時期が同時に異なる組み合わせの差であり、nも小さい。
21. **Codex × gpt-6.1-terraがpi × Sonnet 5.5の最短記録より短い完走セッションを出した（EXP-054）。** Codex CLI 0.164.0（ChatGPTサブスクリプションOAuth、effort medium、PROMPT v2）でgpt-6.1-terraを動かし、EN 3/3すべてiteration 1で完走した（再検証各2回一致、応答modelフィールドはすべて`gpt-6.1-terra`）。セッション1分40秒–2分10秒・output 6.3–7.2Kで16番のEXP-032（最短1分49秒）より短く、公開API単価換算でrunあたり$0.09–0.12（サブスクリプションのため請求なし）。同じCodexハーネスのgpt-6.1-sol（EXP-033、6–10分）より大幅に短いが、Codexバージョン（0.160.0→0.164.0）・クライアントのモデルメタデータ（fallback→登録値）・PROMPT（v1→v2）が同時に変わったため、この差をモデルの差と断定しない。ハーネス・モデルが異なるEXP-032との順序もn=3の観測値であり、順位として解釈しない。
22. **同じモデルでも、ハーネスのシステム指示によって「一度で終える」か「ループで分けて終える」かが分かれた（EXP-054–057）。** gpt-6.1-terraはCodex（EXP-054）では3/3イテレーション1で完走したが、piの正本条件（EXP-055）では各イテレーションで機能群を1つだけ実装・コミットして自らターンを終え、イテレーション6・5・7（4–5分）で完走した。正本PROMPTの「pick the single most important remaining piece of work … and do it」を1回の実行に作業1つと読んだとみられ、PROMPT v1に戻しても同じだった（EXP-056、n=1で中断）。Codexの基本指示には「Autonomy and persistence」節があり、piの既定システムプロンプトにはない。その要旨を移した113語の指示を`--append-system-prompt`で追加すると（EXP-057）、同日・同条件で3/3イテレーション1・1分38秒–1分47秒に変わった。同じpiでSonnet 5.5・gpt-6.1-solは指示なしでもイテレーション1で終えたため、この行動はモデルとハーネス指示の組み合わせから生じる。ラルフループはこのモデルでも各イテレーションの進捗を引き継いで完走させた（ループ寄与を観測）。EXP-057は実行時は非正本スタックだったが、2026-10-28のユーザー決定で同じ指示がpiの正本に入り、新しいpi正本条件の最初の結果となった。指示追加前のpi結果（EXP-029–056）と比べるときは指示の有無を交絡変数として記す。
23. **提供者のサービング速度がモデル能力より先に完走を阻んだ初の事例が出た (EXP-061)。** pi × K-EXAONE 2.5（EXAONE API、無料・OpenAI互換直結）の出力速度は約20 tok/s（reasoning_effort max・high同等）だった。piは応答完了後にセッションを記録するため長い応答1つが停滞監視に掛かり、正本上限（20分・300秒）では最初のrunの2イテレーションとも停滞終了して中断した。上限を60分・900秒に緩めても0/3で、最良runも4/13ファイルに留まった。429は0件。停滞応答の内容が残らず長い生成とストリーム停止を区別できなかったため、当日のサービング条件での観測であり、モデル能力の限界とは断定しない。
24. **Gemini 4の3モデル(Carbon・Neon・Hydrogen)はAntigravity CLIのサブスクリプション認証経路ですべて最初のイテレーションで完走し、同じ世代でも所要時間に約3倍の差があった (EXP-063)。** agy 1.5.14(effort high、Googleアカウントのサブスクリプション認証)で各モデルEN 3/3、計9/9がイテレーション1で完走した。セッションはHydrogen 4:04–4:39、Neon 6:22–6:58、Carbon 12:51–14:36。Carbonはoutput・thinkingトークンが他の2モデルの約1.5–2倍で、応答あたりのモデル待ちも28–41秒とHydrogen(7–9秒)より長かった。モデル待ち1秒あたりのoutputはCarbon約70–76、Hydrogen約188–207トークン。サブスクリプション実行のため請求はなく、公開単価換算はrunあたりHydrogen約$0.5、Neon・Carbon約$0.9。EXP-035(agy × gemini-3.8-flash、15.5–22.4分)より短いが、agyのバージョン・認証経路・PROMPTバージョンも同時に変わったため、モデル差とは断定しない。
25. **推論強度(effort)を変えても完走結果は同じで、時間・コストへの効果はモデルによって異なった(EXP-069・070・072・073)。** 同じハーネスでeffortだけを変えた2組はすべて3/3でイテレーション1に完走した。Codex × gpt-6.3-astraはlowからmediumに上げるとセッションが約1.4倍(2:39–2:55 → 3:43–3:55)、API換算コストが約1.5倍になり、範囲は重ならなかった。推論トークンはmediumでもrunあたり200未満で、増えた分は通常の出力と入力から来た。agy × Gemini Heliumはhighからlowに下げるとthinkingが約1/3、出力が約20%減ったが、モデル応答回数が増え、セッション時間(2:24–2:58対2:49–3:19)と換算コストは範囲が重なった。この課題ではeffortを下げても完走は失われなかったが、時間・コストの削減はモデルによってあったりなかったりした。各条件は3 runである。
26. **16GBのコンシューマー向けGPU 1枚で動かした量子化モデルも、この課題を最初のiterationで完走した（EXP-076）。** piでローカルのQwen4-35B-A3B（3.0bpw、Basalt 0.11.0、RTX 5060 Ti 16GB、コンテキスト131,072）を動かし、EN 3/3で完走した（再検証は各2回一致）。最初のrunは別のクライアントがエンジンを同時に使ったため時間を参考資料とし、1 runを追加した。追加runも完走した。エンジンを単独で使った3 runはセッション3分06秒–3分50秒・output 24.1–31.8Kだった。コンテキストは事前点検の基準（200K）より小さいが、最大プロンプトは57K以下だった。開始プロンプトが小さいpiでの結果なので、他のハーネスにそのまま当てはめない。同じモデルのDashScope実行（EXP-068、5.3–9.9分）より短かったが、量子化・エンジン・サンプリング・時点がともに異なるため原因を帰属しない。API課金はなく、電力コストは測定していない。

## 実験ライフサイクル

1. `templates/experiment-readme.md` をコピーして `experiments/NNN-名前/README.md` に実験設計を書く（仮説、条件、測定方法、成功基準）
2. 条件ごとにセッションを実行し、セッションログ・測定結果を `runs/<条件名>/` に保存
3. `report.md` にトークン差の分析と結論を書く——ヘッダーに `- 가설: [코드](...) — ...` と `- **판정: ...** — <要約一文>` の形式を守る（README自動生成がこの2行をパースする）
4. `hypotheses/catalog.md` の状態を更新（未実験 → 進行中 → 検証/棄却）
5. `scripts/readme_i18n.json` に新実験の英・日・中翻訳（タイトル・仮説・判定・要約）を追加する——欠落時は該当言語のREADMEに韓国語原文が入り、スクリプトが警告する
6. `report.md` のコミット時にpre-commitフックが4つのREADME（ko/en/ja/zh-CN）の実験結果セクションを自動更新する。新規クローンしたら最初に1回 `git config core.hooksPath hooks` を実行（手動更新: `python3 scripts/update_readme_results.py`）

## ディレクトリ構成

```
├── ideation.md            # 最初のアイデーション（原本維持）
├── ROADMAP.md             # 段階別ロードマップ
├── hypotheses/catalog.md  # 仮説カタログ + 実験状態表
├── experiments/           # 実験単位ディレクトリ（NNN-名前/）
│   └── 001-ralph-vs-plan-then-execute/
├── tasks/                 # 共通課題仕様（条件間で再利用）
│   └── realworld-backend/
├── templates/             # 実験設計・報告書テンプレート
├── scripts/               # 測定・集計ラッパースクリプト
└── docs/specs/            # 設計文書
```
