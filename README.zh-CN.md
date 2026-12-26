# Vibecoding Token Experiments

🌐 [English](README.md) · [한국어](README.ko.md) · [日本語](README.ja.md) · **中文**

本项目比较**使用 Ralph 循环的模型与执行框架组合的后端实现性能**，目标是根据任务、质量和预算选择实用组合。最初的策略对比保留为研究历史。

## 实验方法论

- 比较单位：**模型 × 执行框架 × 推理设置 × 提供方与连接环境**，涵盖 Claude Code 和 Codex。组合差异不等于模型的独立效果。
- 基本任务：[RealWorld 后端](tasks/realworld-backend/)。计划扩展至现有代码的缺陷修复、功能添加和数据库迁移。
- 主要指标：**预算内通过率、含失败的成本、时间及人工介入量**。token 是诊断指标，不等于计费成本。
- [质量规则](docs/experiment-quality-rules.md)、[更正记录](docs/2026-09-21-corrections.md)、[路线图](ROADMAP.md)。
- 下一轮试验：Claude Code + Fable 5.1 对比 Codex + Astra。[设计](experiments/024-practical-combinations/README.md)。

## 研究维度

优先比较模型与框架组合以及任务类型。策略(S)、token 习惯(H)、语言(L)作为诊断维度保留在[目录](hypotheses/catalog.md)中。

## 实验结果

> 下表与各实验摘要由 [`scripts/update_readme_results.py`](scripts/update_readme_results.py) 根据各实验的 `report.md` 自动生成（英·日·中 README 使用 [`scripts/readme_i18n.json`](scripts/readme_i18n.json) 中的翻译）。实验结束提交 `report.md` 时，pre-commit 钩子会自动执行（手动执行：`python3 scripts/update_readme_results.py`）。

**📊 实时仪表板**：[Ralph 循环各模型完成率对比](https://roboco.io/coding-agent-benchmark/) —— 最新实验：EXP-076（2026-12-26）

**🔤 姊妹仓库 — 语言比较**: [language-benchmark](https://github.com/roboco-io/language-benchmark)([仪表板](https://roboco.io/language-benchmark/))固定模型与工具组合,按实现语言(TypeScript、Python、Go、Rust、C++)比较同一个 RealWorld 后端。

**💬 异议与基准测试委托**：如果对结果（判定、测量值、成本或实验条件）有异议，请提交 [结果异议](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=result-dispute.yml) issue，并写明实验编号和依据。如果希望测试新的模型或智能体，请提交 [基准测试委托](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=benchmark-request.yml) issue。

> 外部仪表板尚未反映2026-09-21更正。数值判断请参考下方报告及更正记录。

<!-- RESULTS:BEGIN -->
<!-- 此区块由 scripts/update_readme_results.py 根据 experiments/*/report.md 自动生成（翻译来自 scripts/readme_i18n.json）。请勿手动编辑。 -->

| 实验 | 假设 | 判定 | 客户端 |
|------|------|------|------|
| [EXP-001](experiments/001-ralph-vs-plan-then-execute/report.md) Ralph 循环 vs Plan-then-execute | S-01: Plan-then-execute 在同一任务上比 Ralph 循环使用更少 token | **在观测范围内否定** | Claude Code 2.1.215 |
| [EXP-002](experiments/002-korean-vs-english/report.md) 韩文 vs 英文流水线 token 比较 | L-01: 全流程用英文进行可比韩文显著减少 token proxy token | **保留** | Claude Code 2.1.216 |
| [EXP-003](experiments/003-pte-skills/report.md) PTE + 技能式渐进披露 | S-02: 按技能官方建议（文档不超过 200 行、通过技能只加载所需内容）组织上下文，可比 EXP-001 的 PTE 减少 30% 以上 token proxy | **未达标准（更正）** | Claude Code 2.1.216 |
| [EXP-004](experiments/004-ralph-skills/report.md) Ralph 循环 + 技能结构 | S-03: 为单会话 ralph 提供领域契约技能可减少 token proxy | **保留** | Claude Code 2.1.216 |
| [EXP-005](experiments/005-solar-pro3-backend/report.md) Claude Code × Upstage Solar Pro 3 后端 | M-01: 将 Claude Code 后端替换为 Solar Pro 3 后可无人干预完成同一任务（RealWorld 后端），且完成时总成本显著低于 Opus。 | **保留** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-006](experiments/006-solar-open2-backend/report.md) Claude Code × Upstage Solar Open 2 后端 | M-02: 将 Claude Code 后端替换为 Solar Open 2 后可无人干预完成同一任务（RealWorld 后端），且完成时总成本显著低于 Opus。 | **保留** | Claude Code 2.1.220 (claude-code-router 1.0.73: open2-1 only) |
| [EXP-007](experiments/007-solar-open2-autopsy/report.md) Solar Open 2 未完成原因剖析 | M-03: EXP-006（Solar Open 2）未完成不是收敛速度这一单一瓶颈，而是多重失败因素（模型行为缺陷·实验环境污染·计量失真）的叠加。 | **验证** | 不适用（EXP-006 会话事后分析） |
| [EXP-008](experiments/008-solar-open2-clean-run/report.md) Solar Open 2 无污染干净 run——完成验证 | M-04: 在去除污染（隔离配置）·无干扰·上限 30 iter 的条件下，solar-open2 能以 Ralph 循环无人干预完成 RealWorld 后端（Hurl 154/154）（排除计费，仅判定是否完成）。 | **验证** | Claude Code 2.1.220 |
| [EXP-009](experiments/009-opus5-ralph-en/report.md) Opus 5 Ralph 循环（EXP-002 en 条件，n=3） | M-05: Opus 5 在 EXP-002 en 条件的 Ralph 循环中复现单会话完成，且效率不低于 Opus 4.x 基线（en 6–7 分钟·API 38–54 次）。 | **部分验证（n=3）** | Claude Code 2.1.220 |
| [EXP-010](experiments/010-opus48-vs-opus5/report.md) Opus 4.8 vs Opus 5 纯 A/B（同时点，各 n=3） | M-06: 在完全相同条件下，Opus 5 的输出量扩大特征（output·提交 ↑）相对 Opus 4.8 可复现，且两模型均保持单会话完成。 | **验证** | Claude Code 2.1.220 |
| [EXP-011](experiments/011-codex-gpt56-sol/report.md) Codex CLI × gpt-5.6-sol RealWorld 后端完成验证 | M-07: 在 Codex CLI（`codex exec`）框架中，gpt-5.6-sol（effort medium）能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Codex CLI 0.144.0 |
| [EXP-012](experiments/012-ccr-gpt56-sol/report.md) Claude Code × gpt-5.6-sol 后端（ccr）RealWorld 后端完成验证 | M-08: 通过 ccr 将 Claude Code 后端连接到 gpt-5.6-sol（reasoning effort medium）后，能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-013](experiments/013-qwen38max-direct/report.md) Claude Code × qwen3.8-max 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证 | M-09: 通过 DashScope 的 Anthropic 兼容端点将 Claude Code 直连到 qwen3.8-max（thinking 默认）后，能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Claude Code 2.1.220 |
| [EXP-014](experiments/014-kimi-k3-direct/report.md) Claude Code × kimi-k3 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证 | M-10: 通过 Moonshot 的 Anthropic 兼容端点将 Claude Code 直连到 kimi-k3（thinking 默认）后，能在隔离·无干预的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Claude Code 2.1.220 |
| [EXP-015](experiments/015-solar-open2-direct/report.md) Claude Code × solar-open2 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证 | M-11: 通过 Upstage 的 Anthropic 兼容端点将 Claude Code 直连到 solar-open2（thinking 默认）后，能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Claude Code 2.1.220 |
| [EXP-016](experiments/016-n3-replication/report.md) 3 种 n=1 完成条件的可复现性扩充（各 n=3） | M-12: EXP-011/013/014 三个条件（Codex CLI × gpt-5.6-sol、qwen3.8-max 直连、kimi-k3 直连）的无人干预完成可复现：每个条件追加 2 个 run（共 n=3）均在上限 30 iteration 内以门控+独立复验一致完成。 | **验证** | Claude Code 2.1.220 (kimi, qwen), Codex CLI 0.144.0 (sol) |
| [EXP-017](experiments/017-ko-condition/report.md) qwen3.8-max·kimi-k3 韩文条件 Ralph 循环完成验证（各 n=3） | L-02: qwen3.8-max·kimi-k3（直连，thinking 默认）在韩文标准提示词（含全部产出用韩文的指示）条件下也能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Claude Code 2.1.221 |
| [EXP-018](experiments/018-solar-n3-replication/report.md) solar-open2 直连可复现性扩充——提供商端点下线导致无法复现 | M-13: EXP-015 的 solar-open2 直连无人干预完成可复现：追加 2 个 run（共 n=3）均在 30 iteration 内通过门控（measure v4）+复验完成。 | **保留** | Claude Code 2.1.222 |
| [EXP-019](experiments/019-ko-native-codex/report.md) 原生 Opus 4.8·Opus 5·Codex×gpt-5.6-sol 韩文条件完成验证（各 n=3） | L-03: 原生 Opus 4.8·Opus 5（Claude Code）与 gpt-5.6-sol（Codex CLI）在韩文标准提示词（含全部产出用韩文的指示）条件下也能在隔离·无干扰的 Ralph 循环中于上限 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）。 | **验证** | Codex CLI 0.144.0 (solko), Claude Code 未记录 (Opus runs) |
| [EXP-020](experiments/020-solar-pro4-direct/report.md) Claude Code × solar-pro4 直连完成验证（n=3） | M-14: 通过 Upstage 的 Anthropic 兼容端点将 Claude Code 直连到 solar-pro4（thinking 默认）后，能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（n=3，完成率判定·排除计费）。 | **验证** | Claude Code 2.1.235 |
| [EXP-021](experiments/021-gpt6-astra-codex/report.md) Codex CLI × gpt-6-astra Ralph 循环完成验证（n=3） | M-15: 在 Codex CLI（`codex exec`）框架中，gpt-6-astra（effort medium）能在隔离·无干扰的 Ralph 循环中于上限 30 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（n=3，完成率判定·排除计费）。 | **验证** | Codex CLI 0.153.4 |
| [EXP-023](experiments/023-fable51-ralph/report.md) Claude Code × Fable 5.1 原生 Ralph 循环完成验证（n=3） | M-17: 在 Claude Code 原生框架中，Fable 5.1（`claude-fable-5-1`，thinking 默认）能以 EN 标准 Ralph 循环在上限 10 iteration 内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（n=3，完成率判定·排除计费）。 | **验证** | Claude Code 2.1.273 |
| [EXP-025](experiments/025-deepseek-direct/report.md) Claude Code × DeepSeek V4.1-Flash·V4-Pro 直连 Ralph 循环完成验证（EN·KO 各 n=3） | M-18: 通过 DeepSeek 的 Anthropic 兼容端点将 Claude Code 直连到 `deepseek-flash`（DeepSeek-V4.1-Flash）和 `deepseek-v4-pro`（DeepSeek-V4-Pro-0813）（thinking 默认）后，能在隔离·无干扰的 Ralph 循环中于上限 30 iteration·4 小时内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（EN·KO 标准版各 n=3，完成率判定·排除计费）。 | **验证** | Claude Code 2.1.278 |
| [EXP-026](experiments/026-opus55-ralph/report.md) Claude Code × Opus 5.5 原生 Ralph 循环完成验证（EN·KO 各 n=3） | M-19: 在 Claude Code 原生框架中，Opus 5.5（`claude-opus-5-5`，thinking 默认）使用 EN 与 KO 标准版提示的 Ralph 循环，能在上限 10 iteration·4 小时内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（EN·KO 各 n=3，完成率判定·排除计费）。 | **验证** | Claude Code 2.1.280 |
| [EXP-027](experiments/027-gpt6-sol-luna-codex/report.md) Codex CLI × gpt-6-sol·gpt-6-luna Ralph 循环完成验证（各 n=3） | M-20: 在 Codex CLI（`codex exec`）框架中，gpt-6-sol 与 gpt-6-luna（effort medium）各自能在隔离、无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（各 n=3）。 | **验证** | Codex CLI 0.155.1 (sol-1, sol-2, luna-1), 0.156.1 (sol-3, luna-2, luna-3) |
| [EXP-028](experiments/028-sonnet5-ralph/report.md) Claude Code × Sonnet 5 原生 Ralph 循环完成验证（EN·KO 各 n=3） | M-21: 在 Claude Code 原生框架中，Sonnet 5（`claude-sonnet-5`，默认 thinking）能以 EN·KO 正本 Ralph 循环提示在上限 10 iteration·4 小时内无人干预完成 RealWorld 后端（Hurl 13/13·154/154）（EN·KO 各 n=3）。 | **验证** | Claude Code 2.1.281 |
| [EXP-029](experiments/029-pi-openweight/report.md) pi coding agent × kimi-k3·qwen3.8-max·deepseek-flash Ralph 循环完成验证（EN 各 n=3） | M-22: 将 pi coding agent（`pi -p` v0.87.1）直连各提供方的 OpenAI 兼容端点运行 `kimi-k3`·`qwen3.8-max`·`deepseek-flash`（thinking 为 pi 默认值），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN 各 n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-030](experiments/030-pi-frontier/report.md) pi coding agent × Opus 5.5·gpt-6-sol Ralph 循环完成验证（EN 各 n=3） | M-23: 用 pi coding agent（`pi -p` v0.87.1）以 pi 默认 thinking 运行 `anthropic/claude-opus-5-5`（Anthropic API 密钥直连）和 `openai-codex/gpt-6-sol`（ChatGPT OAuth），两者都能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN 各 n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-031](experiments/031-sonnet55-ralph/report.md) Claude Code × Sonnet 5.5 原生 Ralph 循环完成验证（EN·KO 各 n=3） | M-24: 在 Claude Code 原生框架中，Sonnet 5.5（`claude-sonnet-5-5`，thinking 默认值）能用 EN·KO 标准 Ralph 循环提示，在上限 10 iteration·4 小时内无人干预地完成 RealWorld 后端（Hurl 13/13·154/154）（EN·KO 各 n=3，按完成率判定，不含计费）。 | **验证** | Claude Code 2.1.284 |
| [EXP-032](experiments/032-pi-sonnet55/report.md) pi coding agent × Sonnet 5.5 Ralph 循环完成验证（EN n=3） | M-25: 用 pi coding agent（`pi -p` v0.87.1）运行 `anthropic/claude-sonnet-5-5`（Anthropic API 密钥直连，thinking 为 pi 默认值，复制 pi 内置 `claude-sonnet-5` 定义的自定义模型条目），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-033](experiments/033-gpt61-sol-codex/report.md) Codex CLI × gpt-6.1-sol Ralph 循环完成验证（EN n=3） | M-26: 在 Codex CLI（`codex exec` 0.160.0）框架中，`gpt-6.1-sol`（effort medium）能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | Codex CLI 0.160.0 |
| [EXP-034](experiments/034-pi-gpt61-sol/report.md) pi coding agent × gpt-6.1-sol Ralph 循环完成验证（EN n=3） | M-27: 用 pi coding agent（`pi -p` 0.87.1）运行 `openai-codex/gpt-6.1-sol`（ChatGPT OAuth，thinking 为 pi 默认值，复制 pi 内置 `gpt-6-sol` 定义的自定义模型条目），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-035](experiments/035-agy-gemini38-flash/report.md) Antigravity CLI × gemini-3.8-flash Ralph 循环完成验证（EN n=3） | M-28: 用 Antigravity CLI（`agy -p`）运行 `gemini-3.8-flash`（effort high，Gemini API 密钥），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | Antigravity CLI (agy) 1.3.1 |
| [EXP-036](experiments/036-pi-gemini38-flash/report.md) pi coding agent × gemini-3.8-flash Ralph 循环完成验证（EN n=3） | M-29: 用 pi coding agent（`pi -p` 0.87.1）运行 `google/gemini-3.8-flash`（thinking high，Gemini API 密钥），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-037](experiments/037-haiku55-ralph/report.md) Claude Code × Haiku 5.5 原生 Ralph 循环完成验证（EN n=3） | M-30: 在 Claude Code 原生框架中，Haiku 5.5（`claude-haiku-5-5`，thinking 默认值）能用 EN 标准 Ralph 循环在上限 30 iteration·4 小时内无人干预地完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | Claude Code 2.1.293 |
| [EXP-038](experiments/038-pi-haiku55/report.md) pi coding agent × Haiku 5.5 Ralph 循环完成验证（EN n=3） | M-31: 用 pi coding agent（`pi -p` 0.87.1）运行 `anthropic/claude-haiku-5-5`（Anthropic API 密钥，thinking 为 pi 默认值，复制内置 `claude-sonnet-5` 定义的自定义模型条目），能在隔离·无人干预的 Ralph 循环中于上限 30 iteration·4 小时内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费）。 | **验证** | pi 0.87.1 |
| [EXP-042](experiments/042-spark-qwen-direct/report.md) Claude Code × Spark 级 Qwen 三款直连（中止） | M-35: 将 Claude Code 直连 DashScope 的 Anthropic 兼容端点，可用三款能装进一台 DGX Spark 的开放权重 Qwen 模型完成 RealWorld 后端 | **搁置（实验中止）** | Claude Code 2.1.296 |
| [EXP-043](experiments/043-pi-gptoss120b-bedrock/report.md) pi × gpt-oss-120b（Amazon Bedrock） | M-36: 用 pi 运行可装进一台 DGX Spark 的开放权重 gpt-oss-120b（Bedrock），可在每 run 20 分钟内完成 RealWorld 后端 | **否定（20 分钟上限）** | pi 0.87.1 |
| [EXP-044](experiments/044-pi-spark-qwen/report.md) pi × Spark 级 Qwen 三款（中止） | M-37: 将 pi 连接到 DashScope 的 OpenAI 兼容端点，可用三款 Spark 级 Qwen 模型在每 run 20 分钟内完成 RealWorld 后端 | **搁置（实验中止）** | pi 0.87.1 |
| [EXP-045](experiments/045-pi-qwen38-27b/report.md) pi × Qwen 3.8 27B（DashScope） | M-38: 将 pi 连接到 DashScope 的 OpenAI 兼容端点，可用 qwen3.8-27b 在每 run 30 分钟内完成 RealWorld 后端 | **已验证** | pi 0.87.1 |
| [EXP-046](experiments/046-pi-glm53-flash/report.md) pi × GLM-5.3-Flash（Z.ai） | M-39: 使用 pi 内置的 Z.ai provider（Coding Plan 端点），可用 glm-5.3-flash 在每 run 20 分钟内完成 RealWorld 后端 | **已验证** | pi 0.87.1 |
| [EXP-047](experiments/047-pi-gemini4-argon/report.md) pi × Gemini 4 Argon（Gemini API，自定义模型条目）完成验证（EN n=3） | M-40: 用 pi coding agent（`pi -p` 0.87.1）通过 Gemini API 运行 `google/gemini-4-argon`（自定义 models.json，thinking high），可在隔离、无人干预的 Ralph 循环中于 30 次 iteration·20 分钟上限内完成 RealWorld 后端（Hurl 13/13·154/154）（EN，先跑 1 次测成本后 n=3，按完成率判定，不含计费） | **已验证** | pi 0.87.1 |
| [EXP-048](experiments/048-deepseek-flash-1017/report.md) Claude Code × DeepSeek V4.1-Flash-1017 直连完成验证（EN n=3） | M-41: 将 Claude Code 通过 DeepSeek 的 Anthropic 兼容端点直连 `deepseek-flash`（自 2026-10-17 起为 DeepSeek-V4.1-Flash-1017，thinking 默认值），可在隔离、无人干预的 Ralph 循环中于 30 次 iteration·20 分钟上限内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费） | **已验证** | Claude Code 2.1.302 |
| [EXP-049](experiments/049-pi-muse-spark-open/report.md) pi × Muse Spark Open（OpenRouter，固定 Together）完成验证（EN n=3） | M-42: 用 pi coding agent（`pi -p` 0.87.1）运行 OpenRouter 的 `meta/muse-spark-open`（提供方固定为 Together，自定义 models.json，thinking high），可在隔离、无人干预的 Ralph 循环中于 30 次 iteration·20 分钟上限内完成 RealWorld 后端（Hurl 13/13·154/154）（EN n=3，按完成率判定，不含计费） | **已验证** | pi 0.87.1 |
| [EXP-050](experiments/050-pi-deepseek-flash-1017/report.md) pi × DeepSeek V4.1-Flash-1017 完成验证（EN n=3） | M-43: 用 pi coding agent(pi -p 0.87.1)在 DeepSeek 的 OpenAI 兼容端点上运行 deepseek-flash(2026-10-17 起为 DeepSeek-V4.1-Flash-1017，内置 provider，thinking high)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3，仅判定完成率，不含计费) | **已验证** | pi 0.87.1 |
| [EXP-051](experiments/051-pi-kimi-k31/report.md) pi × Kimi K3.1 Pro・Pro Highspeed 完成验证（EN n=3） | M-44: 用 pi coding agent(pi -p 0.87.1)在 Moonshot 的 OpenAI 兼容端点上运行 kimi-k3.1-pro 与 kimi-k3.1-pro-highspeed(用户自定义 models.json 条目，thinking high)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (每个条件 EN n=3，仅判定完成率，不含计费) | **已验证** | pi 0.87.1 |
| [EXP-052](experiments/052-kimi-k31-direct/report.md) Claude Code × Kimi K3.1 Pro・Pro Highspeed 直连完成验证（EN n=3） | M-45: 将 Claude Code 通过 Moonshot 的 Anthropic 兼容端点直连 kimi-k3.1-pro 与 kimi-k3.1-pro-highspeed(thinking 默认值)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (每个条件 EN n=3，仅判定完成率，不含计费) | **部分验证** | Claude Code 2.1.310 |
| [EXP-053](experiments/053-pi-glm53/report.md) pi × GLM-5.3・GLM-5.3-Prime（OpenRouter）完成验证（EN n=3） | M-46: 用 pi coding agent(pi -p 0.87.1)经 OpenRouter 运行 z-ai/glm-5.3(固定 Z.AI)与 z-ai/glm-5.3-prime(固定 Alibaba)(thinking high，PROMPT v2)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (每个条件 EN n=3，仅判定完成率，不含计费) | **已验证** | pi 0.87.1 |
| [EXP-054](experiments/054-gpt61-terra-codex/report.md) Codex × gpt-6.1-terra 完成验证（EN n=3） | M-47: 在 Codex CLI(codex exec 0.164.0，ChatGPT 订阅 OAuth)中运行 gpt-6.1-terra(effort medium，PROMPT v2)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3，仅判定完成率，不含计费) | **已验证** | Codex CLI 0.164.0 |
| [EXP-055](experiments/055-pi-gpt61-terra/report.md) pi × gpt-6.1-terra 完成验证（EN n=3） | M-48: 用 pi coding agent(pi -p 0.87.1)运行 openai-codex/gpt-6.1-terra(ChatGPT 订阅 OAuth，thinking medium，自定义模型条目，PROMPT v2)，可在隔离、无人干预的 Ralph 循环中于 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3，仅判定完成率，不含计费) | **已验证** | pi 0.87.1 |
| [EXP-056](experiments/056-pi-gpt61-terra-v1/report.md) pi × gpt-6.1-terra 使用 PROMPT v1 重做（已中止） | M-49: 将 PROMPT 恢复为 v1(与 EXP-032、034 相同)后，pi × gpt-6.1-terra 也会在第 1 次迭代完成，即 EXP-055 的多次迭代源于 PROMPT v2 | **暂缓** | pi 0.87.1 |
| [EXP-057](experiments/057-pi-gpt61-terra-persist/report.md) pi × gpt-6.1-terra + 持续执行指令（EN n=3，含持续指令的 pi 正本首个结果） | M-50: 通过 --append-system-prompt 在 pi 系统提示后追加持续执行指令(Codex“Autonomy and persistence”一节的要点，113 词)，pi × gpt-6.1-terra(EXP-055 条件，PROMPT v2)将在第 1 次迭代完成 | **已验证** | pi 0.87.1 |
| [EXP-059](experiments/059-fable52-ralph/report.md) Claude Code × Fable 5.2 原生完成验证（EN n=3） | M-51: 在 Claude Code 原生(claude -p 2.1.321)中运行 Fable 5.2(claude-fable-5-2，默认 thinking)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3，仅判定完成率，订阅运行) | **已验证** | Claude Code 2.1.321 |
| [EXP-060](experiments/060-pi-muse-ember/report.md) pi × Meta Muse Ember(OpenRouter)完成验证（EN n=3） | M-52: 在 pi 0.87.1 中通过 OpenRouter 运行 meta/muse-ember(固定 Meta，thinking high，含 pi 正本持续执行指令)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3) | **已验证** | pi 0.87.1 |
| [EXP-061](experiments/061-pi-k-exaone25/report.md) pi × K-EXAONE 2.5（EXAONE API）完成验证 | M-53: pi 0.87.1 × EXAONE API k-exaone_v2.5（默认 max 推理、preserve_thinking、pi 持续指令）可用 EN 正本 PROMPT v2 在 60 分钟上限（非正本）和 30 次迭代内完成 RealWorld 后端（Hurl 13/13）（EN n=3） | **否定** | pi 0.87.1 |
| [EXP-063](experiments/063-agy-gemini4/report.md) Antigravity CLI × Gemini 4 Carbon・Neon・Hydrogen(订阅认证)完成验证(每个模型 EN n=3) | M-54: 在 agy 1.5.14 中运行 gemini-4-carbon、gemini-4-neon、gemini-4-hydrogen(effort high，Google 账号订阅认证)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、30 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154)(每个模型 EN n=3) | **已验证** | Antigravity CLI (agy) 1.5.14 |
| [EXP-064](experiments/064-pi-upstage-solar/report.md) pi × Upstage Solar Mini 4.5 Preview(文件系统隔离，公开 EN n=2、参考 n=3)・Solar Pro 4・Solar Pro 4 Contributor(各 EN n=1)完成探索 | M-55: 在 pi 0.87.1 中运行 Upstage solar-mini-4-5-preview、solar-pro-4、solar-pro-4-contributor(thinking high，pi 正本持续执行指令)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、40 分钟(非正本)上限内完成 RealWorld 后端(Hurl 13/13・154/154)(每个模型 EN n=1，探索；之后 Mini 4.5 Preview 在文件系统隔离下重新测量，仅公开在受限流 run 之后追加的 2 个隔离 run，n=2) | **探索 — 公开 4/4 完成** | pi 0.87.1 |
| [EXP-065](experiments/065-pi-inkling2-mini/report.md) pi × Inkling 2 Mini（OpenRouter，PrimeIntellect）完成验证（EN n=3） | M-56: 使用 pi 0.87.1 通过 OpenRouter 运行 thinkingmachines/inkling-2-mini（固定 PrimeIntellect fp4，thinking high，pi 规范持续执行指令，文件系统隔离），可在 EN 规范 PROMPT v2 的 Ralph 循环中无人工干预、每个 run 30 次迭代与 20 分钟上限内完成 RealWorld 后端（Hurl 13/13 · 154/154）（EN n=3） | **已验证** | pi 0.87.1 |
| [EXP-066](experiments/066-pi-inkling2-mini-fast/report.md) pi × Inkling 2 Mini（OpenRouter，PrimeIntellect fast 端点）完成验证（EN n=3） | M-57: 使用 pi 0.87.1 通过 OpenRouter 运行 thinkingmachines/inkling-2-mini 并固定到 PrimeIntellect fast 端点（thinking high，pi 规范持续执行指令，文件系统隔离），可在 EN 规范 PROMPT v2 的 Ralph 循环中无人工干预、每个 run 30 次迭代与 20 分钟上限内完成 RealWorld 后端（Hurl 13/13 · 154/154）（EN n=3，与 EXP-065 仅端点不同） | **已验证** | pi 0.87.1 |
| [EXP-067](experiments/067-pi-solar-mini45/report.md) pi × Upstage Solar Mini 4.5(正式发布版)完成验证(EN n=3) | M-58: 用 pi 0.87.1 运行正式发布的 Upstage Solar Mini 4.5(solar-mini-4-5-261203,直连,thinking high,pi 正本持续执行指令,文件系统隔离),可以在 EN 正本 PROMPT v2 的 Ralph 循环中无人干预地完成 RealWorld 后端(Hurl 13/13・154/154),每个 run 上限 30 次迭代、20 分钟(EN n=3) | **验证** | pi 0.87.1 |
| [EXP-068](experiments/068-pi-qwen4/report.md) pi × Qwen 4(qwen4-35b-a3b · qwen4-max)完成验证(EN n=3) | M-59: 用 pi 0.87.1 运行 DashScope 的 qwen4-35b-a3b(M-59)和 qwen4-max(M-60)(直连、thinking high、pi 标准持续执行指示、文件系统隔离),可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地在每个 run 上限 30 次迭代·20 分钟内完成 RealWorld 后端(Hurl 13/13 · 154/154)(各 EN n=3) | **验证(M-59 3/3,M-60 3/3)** | pi 0.87.1 |
| [EXP-069](experiments/069-gpt63-astra-low-codex/report.md) Codex × gpt-6.3-astra(effort low)完成验证(EN n=3) | M-61: 用 Codex CLI 0.177.4 运行 gpt-6.3-astra(effort low,ChatGPT 订阅 OAuth),可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地在每个 run 上限 30 次迭代·20 分钟内完成 RealWorld 后端(Hurl 13/13 · 154/154)(EN n=3) | **验证** | Codex CLI 0.177.4 |
| [EXP-070](experiments/070-gpt63-astra-medium-codex/report.md) Codex × gpt-6.3-astra(effort medium)完成验证(EN n=3) | M-62: Codex CLI 0.177.4 搭配 gpt-6.3-astra(effort medium,ChatGPT 订阅 OAuth)可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地完成 RealWorld 后端(Hurl 13/13·154/154),每个 run 上限 30 次迭代、20 分钟(EN n=3)。次要问题:与同一 CLI 和执行框架下的 effort low(EXP-069)相比,会话时间、输出和推理 token 有何不同 | **已验证** | Codex CLI 0.177.4 |
| [EXP-071](experiments/071-pi-gpt63-astra-low/report.md) pi × gpt-6.3-astra(thinking low)完成验证(EN n=3) | M-63: pi 0.87.1(openai-codex provider,ChatGPT 订阅 OAuth,持续执行指令与文件系统隔离)搭配 gpt-6.3-astra(thinking low)可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地完成 RealWorld 后端(Hurl 13/13·154/154),每个 run 上限 30 次迭代、20 分钟(EN n=3)。次要问题:与同一模型和 effort 的 Codex 运行(EXP-069)相比,会话时间和 token 有何不同 | **已验证** | pi 0.87.1 |
| [EXP-072](experiments/072-agy-gemini-helium-high/report.md) Antigravity CLI × Gemini Helium(effort high,订阅)完成验证(EN n=3) | M-64: Antigravity CLI(agy)1.6.1 搭配 gemini-helium(effort high,Google 账号订阅认证)可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地完成 RealWorld 后端(Hurl 13/13·154/154),每个 run 上限 30 次迭代、20 分钟(EN n=3) | **已验证** | Antigravity CLI (agy) 1.6.1 |
| [EXP-073](experiments/073-agy-gemini-helium-low/report.md) Antigravity CLI × Gemini Helium(effort low,订阅)完成验证(EN n=3) | M-65: Antigravity CLI(agy)1.6.1 搭配 gemini-helium(effort low,Google 账号订阅认证)可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地完成 RealWorld 后端(Hurl 13/13·154/154),每个 run 上限 30 次迭代、20 分钟(EN n=3)。次要问题:与 effort high(EXP-072)相比,会话时间、输出和 thinking token 有何不同 | **已验证** | Antigravity CLI (agy) 1.6.1 |
| [EXP-074](experiments/074-opus56-ralph/report.md) Claude Code × Opus 5.6 原生完成验证（EN n=3） | M-66: 在 Claude Code 原生中运行 Opus 5.6(claude-opus-5-6，effort medium)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3) | **已验证** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-075](experiments/075-sonnet56-ralph/report.md) Claude Code × Sonnet 5.6 原生完成验证（EN n=3） | M-67: 在 Claude Code 原生中运行 Sonnet 5.6(claude-sonnet-5-6，effort medium)，可用 EN 正本 PROMPT v2 的 Ralph 循环在无人干预下于每 run 30 次迭代、20 分钟上限内完成 RealWorld 后端(Hurl 13/13・154/154) (EN n=3) | **已验证** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-076](experiments/076-pi-qwen4-local-basalt/report.md) pi × 本地 Qwen 4（Basalt，RTX 5060 Ti 16GB）完成验证（EN n=3） | M-68: 用 pi 0.87.1 运行本地 Qwen4-35B-A3B 3.0bpw 量化版（Basalt 0.11.0，RTX 5060 Ti 16GB，上下文 131,072，reasoning effort high，pi 标准持续执行指示，文件系统隔离），可在 EN 标准 PROMPT v2 的 Ralph 循环中无人干预地在每个 run 上限 30 次迭代·20 分钟内完成 RealWorld 后端（Hurl 13/13 · 154/154）（EN n=3） | **验证** | pi 0.87.1 |

**EXP-001 — Ralph 循环 vs Plan-then-execute** (在观测范围内否定)  
去重后的 token 代理指标：PTE 1,128,420，Ralph 136,506（8.27倍）。评分集不同，不能作为同等质量的成本比较。 → [报告](experiments/001-ralph-vs-plan-then-execute/report.md)

**EXP-002 — 韩文 vs 英文流水线 token 比较** (保留)  
KO均值114,605.5，EN均值112,463.5。均值差2,142低于条件内最大范围23,033。 → [报告](experiments/002-korean-vs-english/report.md)

**EXP-003 — PTE + 技能式渐进披露** (未达标准（更正）)  
token 代理指标下降22.45%（1,128,420 → 875,083），未达预设30%标准，撤回已验证判定。 → [报告](experiments/003-pte-skills/report.md)

**EXP-004 — Ralph 循环 + 技能结构** (保留)  
技能run为117,352 / 118,311，相对KO基线均值+2.81%。范围为959，撤回无效果及两倍波动的结论。 → [报告](experiments/004-ralph-skills/report.md)

**EXP-005 — Claude Code × Upstage Solar Pro 3 后端** (保留)  
solar-1 未完成（测试执行 0 次·提交 0 次，在 iteration 6/15 时提前中止）：集成栈已验证，但在 headless 自主循环中反复出现等待许可·上下文超限的失败模式，未能进入完成轨道。 → [报告](experiments/005-solar-pro3-backend/report.md)

**EXP-006 — Claude Code × Upstage Solar Open 2 后端** (保留)  
0/2 完成，但完整协议的 run 只有 1 次（open2-1 在 1 个 iteration 后以虚假完成申报自行终止）：open2-2 用尽 15 个 iteration 仍只达到独立验证 3/13 文件（94/154 请求），但建立了 solar-pro3 所缺的自主 TDD 循环并单调收敛，“行为层”瓶颈从自主性转移到收敛速度。 → [报告](experiments/006-solar-open2-backend/report.md)

**EXP-007 — Solar Open 2 未完成原因剖析** (验证)  
证实三层：① 计量失真（usage 高估 3.07 倍——实际 483 个请求·23.3M input，估算约 $3.8，低于 Opus 的 $6.41），② 环境污染（superpowers 钩子·全局 CLAUDE.md 注入至少侵蚀 3 个 iteration），③ 模型行为缺陷（只声明不执行导致提交 0 次、thinking-only 截断 25 次、偏离任务的幻觉 2 起）。 → [报告](experiments/007-solar-open2-autopsy/report.md)

**EXP-008 — Solar Open 2 无污染干净 run——完成验证** (验证)  
**在 iteration 10/30 完成**：生成 `.ralph-done` → 通过框架门控 13/13 文件·154/154 请求 → 实验者 2 次独立复验一致。wall-clock 约 2 小时 53 分，无干预·无中断，完成 git 提交 4 次（韩文）。完成点在 EXP-006 的上限（15）之内，因此决定变量是**去除环境污染·无干扰**而非提高上限。 → [报告](experiments/008-solar-open2-clean-run/report.md)

**EXP-009 — Opus 5 Ralph 循环（EXP-002 en 条件，n=3）** (部分验证（n=3）)  
完成条款已验证：**3/3 run 均在 iteration 1 单会话完成**（9 分 03 秒–12 分 22 秒，门控 13/13·154/154 + 各 2 次独立复验，提交 6–7 次）。效率条款确认未达成：时间分布（8.9–12.2 分钟）与 4.x（5.8–6.9 分钟）不重叠——但原因不是服务速度，而是**伴随一致输出量增加（+62%）的行为特征变化**。 → [报告](experiments/009-opus5-ralph-en/report.md)

**EXP-010 — Opus 4.8 vs Opus 5 纯 A/B（同时点，各 n=3）** (验证)  
完成 6/6（所有 run 均在 iteration 1，门控 13/13·154/154）。预先登记指标全部满足：**output token 分布不重叠**（4.8：29.6–37.1K vs 5：41.1–47.9K，均值 +37%）·**git 提交分布不重叠**（1–2 次 vs 4–8 次），方向与 EXP-009 相同（5 > 4.8）。世代差异是真实存在的特征，而非时点·计量伪影。 → [报告](experiments/010-opus48-vs-opus5/report.md)

**EXP-011 — Codex CLI × gpt-5.6-sol RealWorld 后端完成验证** (验证)  
**在 iteration 1 完成**（门控 13/13·154/154 + 2 次独立复验一致，codex exec 5 分 46 秒·1 个会话·提交 3 次，无干预）。 → [报告](experiments/011-codex-gpt56-sol/report.md)

**EXP-012 — Claude Code × gpt-5.6-sol 后端（ccr）RealWorld 后端完成验证** (验证)  
**在 iteration 11/30 完成**（门控 13/13·154/154 + 2 次独立复验一致，共 58 分钟·提交 11 次）。但 iteration 2 出现 1 次流停滞并进行了框架级干预（终止进程以恢复 iteration 边界，未干预模型产出）——见下文协议问题。 → [报告](experiments/012-ccr-gpt56-sol/report.md)

**EXP-013 — Claude Code × qwen3.8-max 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证** (验证)  
**在 iteration 1 完成**（门控 13/13·154/154 + 2 次独立复验一致，15 分 5 秒·提交 4 次·干预 0，直连栈故障排查 0 起）。 → [报告](experiments/013-qwen38max-direct/report.md)

**EXP-014 — Claude Code × kimi-k3 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证** (验证)  
**在 iteration 1 完成**（门控 13/13·154/154 + 2 次独立复验一致，21 分 18 秒·提交 4 次·干预 0，直连栈故障排查 0 起）。 → [报告](experiments/014-kimi-k3-direct/report.md)

**EXP-015 — Claude Code × solar-open2 直连（ANTHROPIC_BASE_URL）RealWorld 后端完成验证** (验证)  
**在 iteration 2 完成**（对产出直接重评 2 次均为 13/13·154/154，58 分 15 秒·提交 2 次。脚注：门控误判 1 起——measure v3 端口探测缺陷拒绝了合法完成，适用 EXP-010 48-1 先例）。 → [报告](experiments/015-solar-open2-direct/report.md)

**EXP-016 — 3 种 n=1 完成条件的可复现性扩充（各 n=3）** (验证)  
**追加的 6 个 run 全部完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0）。含原 run 在内三个条件完成率**各 3/3，合计 9/9**。 → [报告](experiments/016-n3-replication/report.md)

**EXP-017 — qwen3.8-max·kimi-k3 韩文条件 Ralph 循环完成验证（各 n=3）** (验证)  
**6/6 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0）。语言遵从也成立：所有 run 的提交信息·README 均为韩文。 → [报告](experiments/017-ko-condition/report.md)

**EXP-018 — solar-open2 直连可复现性扩充——提供商端点下线导致无法复现** (保留)  
模型外部故障（预先登记标准）：实验开始时 Upstage 下线了 Anthropic 兼容端点（`/v1/messages`）和 solar-open2 托管 API，run 本身无法进行。假设并非被否定，而是**无法验证**。 → [报告](experiments/018-solar-n3-replication/report.md)

**EXP-019 — 原生 Opus 4.8·Opus 5·Codex×gpt-5.6-sol 韩文条件完成验证（各 n=3）** (验证)  
**9/9 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0）。语言遵从全部成立：9 个 run 的提交信息·README 均为韩文（含英语系模型 gpt-5.6-sol）。 → [报告](experiments/019-ko-native-codex/report.md)

**EXP-020 — Claude Code × solar-pro4 直连完成验证（n=3）** (验证)  
**3/3 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，模型干预 0）。但 pro4-1 因门控误判（框架责任）延长了循环——追溯重评确认有效完成为 iter 3。 → [报告](experiments/020-solar-pro4-direct/report.md)

**EXP-021 — Codex CLI × gpt-6-astra Ralph 循环完成验证（n=3）** (验证)  
**3/3 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0，会话 7 分钟级·提交 3–4 次）。 → [报告](experiments/021-gpt6-astra-codex/report.md)

**EXP-023 — Claude Code × Fable 5.1 原生 Ralph 循环完成验证（n=3）** (验证)  
**3/3 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0，会话 6–8 分钟·提交 2–4 次）。辅助指标相对 Opus 5（EXP-009/010）**时间·output 分布不重叠地下移**（6.2–7.8 分钟 vs 8.9–17.6 分钟，28.7–35.8K vs 41.1–48.4K）——Opus 5 的输出量扩大特征在 Fable 5.1 中回到 4.8 水平。 → [报告](experiments/023-fable51-ralph/report.md)

**EXP-025 — Claude Code × DeepSeek V4.1-Flash·V4-Pro 直连 Ralph 循环完成验证（EN·KO 各 n=3）** (验证)  
**12/12 run 全部在 iteration 1 完成**（四个条件各 3/3，门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0，响应 model 字段全部一致）。Flash：EN 4.6–6.0 分钟，为全部条件中最快一档，按公开单价每 run 约 $0.1；Pro：12–16 分钟，约 $0.5。为观测值，不证明普遍成功率或效率优势。 → [报告](experiments/025-deepseek-direct/report.md)

**EXP-026 — Claude Code × Opus 5.5 原生 Ralph 循环完成验证（EN·KO 各 n=3）** (验证)  
**6/6 run 全部在 iteration 1 完成**（EN 3/3·KO 3/3，门控通过 + 各 2 次独立复验 13/13·154/154 一致，干预 0，响应 model 字段全部为 `claude-opus-5-5`）。会话 4.0–8.4 分钟（6 个 run 中 5 个为 4.0–4.2 分钟），output 18.6–28.2K，为原生 Claude 条件中最短·最低一档，低于 Opus 5（8.9–17.6 分钟·39–49K）和 Fable 5.1（6.2–7.8 分钟·28.7–35.8K）。为观测值，并非确定的优势。 → [报告](experiments/026-opus55-ralph/report.md)

**EXP-027 — Codex CLI × gpt-6-sol·gpt-6-luna Ralph 循环完成验证（各 n=3）** (验证)  
**sol 3/3·luna 3/3 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，响应 model 字段全部一致）。会话：sol 4.8–5.2 分钟·output 10.4–11.0K；luna 5.4–10.0 分钟·output 13.4–21.5K。评分基础设施挂起 1 次（D-1）在未干预代理的情况下处理，不影响判定。首个使用 `ralph-model-benchmark` 技能执行的实验。为观测值，并非确定的排名。 → [报告](experiments/027-gpt6-sol-luna-codex/report.md)

**EXP-028 — Claude Code × Sonnet 5 原生 Ralph 循环完成验证（EN·KO 各 n=3）** (验证)  
**EN 3/3·KO 3/3 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，零干预，所有消息的响应 model 字段均为 `claude-sonnet-5`）。5 个 run 在 iteration 1 完成；en-1 由代理自行把工作拆成 3 个 iteration，在 iteration 3 完成（无 rejected）。会话 11.2–16.8 分钟·output 57.6–73.7K，高于同一框架下 Opus 5.5（EXP-026）与 Fable 5.1（EXP-023）的观测范围。为观测值，并非确定的排名。 → [报告](experiments/028-sonnet5-ralph/report.md)

**EXP-029 — pi coding agent × kimi-k3·qwen3.8-max·deepseek-flash Ralph 循环完成验证（EN 各 n=3）** (验证)  
**三个条件均 3/3 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，零干预，响应 model 字段全部一致）。8 个 run 在 iteration 1 完成；qwen-en-1 因评分端口被外部进程占用而记录为 iteration 5 完成（其 iteration 1 代码复评也通过）。会话时长：flash 1.9–4.1 分钟（已反映 D-3 重跑），kimi 9.5–9.9 分钟，qwen 15.6–29.0 分钟。这是本仓库首次使用第三种框架（pi）；与此前 Claude Code 直连 run 的比较同时混杂了框架与 API 格式。为观测值，并非确定的排名。 → [报告](experiments/029-pi-openweight/report.md)

**EXP-030 — pi coding agent × Opus 5.5·gpt-6-sol Ralph 循环完成验证（EN 各 n=3）** (验证)  
**两个条件均 3/3 完成，6 个 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，零干预，响应 model 字段全部一致）。会话时长：Opus 5.5 为 3.1–4.9 分钟，gpt-6-sol 为 4.2–5.6 分钟，与原生代理基线（EXP-026 Opus 5.5 4.0–8.4 分钟，EXP-027 gpt-6-sol 4.8–5.2 分钟）范围重叠。为观测值，并非确定的排名。 → [报告](experiments/030-pi-frontier/report.md)

**EXP-031 — Claude Code × Sonnet 5.5 原生 Ralph 循环完成验证（EN·KO 各 n=3）** (验证)  
**EN 3/3·KO 3/3，6 个 run 全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，零干预，响应 model 字段全部为 `claude-sonnet-5-5`）。会话 2.5–4.2 分钟、output 15.2–20.9K、API 调用 16–24 次、仅使用 Bash，比同一原生框架的 Opus 5.5·Fable 5.1·Sonnet 5 更短更少。首次由框架注入空闲 `PORT`。观测值受日期与 CLI 版本混杂，并非确定的排名。 → [报告](experiments/031-sonnet55-ralph/report.md)

**EXP-032 — pi coding agent × Sonnet 5.5 Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3，全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，零干预，响应 model 字段全部为 `claude-sonnet-5-5`）。会话 1.8–3.2 分钟、output 10.9–14.7K、请求 13–23 次，比同日的 Claude Code × Sonnet 5.5（EXP-031 EN 2.9–4.2 分钟·15.2–20.0K）和 pi × Opus 5.5（EXP-030 3.1–4.9 分钟）更短更少。代理与 API 路径同时不同，因此是整个组合的差异，并非确定的排名。 → [报告](experiments/032-pi-sonnet55/report.md)

**EXP-033 — Codex CLI × gpt-6.1-sol Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3，全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，15 条响应 model 字段全部为 `gpt-6.1-sol`）。会话 6.2–9.8 分钟、output 10.0–16.2K，比同一框架的 gpt-6-sol（EXP-027，4.8–5.2 分钟）更长。Codex 没有该模型的本地元数据（fallback），且 CLI 版本与日期不同，因此不能确定模型优劣。 → [报告](experiments/033-gpt61-sol-codex/report.md)

**EXP-034 — pi coding agent × gpt-6.1-sol Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3，全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，96 条响应 model 字段全部为 `gpt-6.1-sol`，thinking `medium`）。会话 8.3–9.2 分钟、output 12.5–13.3K，比 pi × gpt-6-sol（EXP-030，4.2–5.6 分钟）更长。同日两个框架方向一致，但日期与自定义模型条目不同，因此不能确定模型优劣。 → [报告](experiments/034-pi-gpt61-sol/report.md)

**EXP-035 — Antigravity CLI × gemini-3.8-flash Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3 完成**（run 1·2 在 iteration 1，run 3 因代理自行运行的框架评分器终止了 agy 而在 iteration 2 完成 — D-1）。门控通过 + 各 2 次独立复验 13/13·154/154 一致，所有 run 均确认使用 Gemini API 密钥认证并解析为 `gemini-3.8-flash-high`。会话 15.5–22.4 分钟。 → [报告](experiments/035-agy-gemini38-flash/report.md)

**EXP-036 — pi coding agent × gemini-3.8-flash Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3，全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，333 条响应全部为 `gemini-3.8-flash`，thinking `high`）。会话 13.1–15.6 分钟。run 3 因代理读取了框架文件和之前 run 的日志而被标注（D-2）。 → [报告](experiments/036-pi-gemini38-flash/report.md)

**EXP-037 — Claude Code × Haiku 5.5 原生 Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3 完成**（run 2、3 在 iteration 1；run 1 的 iteration 1 在搭建脚手架后自行结束，于 iteration 2 完成）。门控通过 + 各 2 次独立复验 13/13·154/154 一致，所有响应均为 `claude-haiku-5-5`。会话 5.1–7.9 分钟，output 49.0–57.6K，按公开单价折算每 run $0.06–0.16，为 Claude 系列条件中最低。run 1 调用了暴露的 context7 MCP。 → [报告](experiments/037-haiku55-ralph/report.md)

**EXP-038 — pi coding agent × Haiku 5.5 Ralph 循环完成验证（EN n=3）** (验证)  
**EN 3/3，全部在 iteration 1 完成**（门控通过 + 各 2 次独立复验 13/13·154/154 一致，所有响应均为 `claude-haiku-5-5`，thinking `medium`）。会话 5.4–5.9 分钟，output 50.0–55.4K，按公开单价折算每 run $0.05–0.09。run 1 中代理的 `pgrep` 输出使其他进程的密钥留在会话记录中（D-1），存档已脱敏。 → [报告](experiments/038-pi-haiku55/report.md)

**EXP-042 — Claude Code × Spark 级 Qwen 三款直连（中止）** (搁置（实验中止）)  
9 个 run 中执行 5 个后中止：flash 2/2、q27 1/1、coder 1/2 完成（均复检 13/13）。该端点在 usage 中漏报 tool_result token，导致自动压缩从未触发；qwen3-coder-next 撞上 204,800 输入上限，两个 run 折算成本下限约 $89（估算）。 → [报告](experiments/042-spark-qwen-direct/report.md)

**EXP-043 — pi × gpt-oss-120b（Amazon Bedrock）** (否定（20 分钟上限）)  
0/3。上限内的所有 iteration 均为 0/13，超出上限多运行约 120 分钟也没有通过。智能体反复在前台运行 `npm run dev` 导致停滞。上限在实验中从 4 小时改为 20 分钟。按 Bedrock 公开单价约 $2.2。 → [报告](experiments/043-pi-gptoss120b-bedrock/report.md)

**EXP-044 — pi × Spark 级 Qwen 三款（中止）** (搁置（实验中止）)  
按用户决定在第一个 run（flash-en-1，iteration 1）开始 7 分钟后中止，9 个 run 中 0 个完成。仅确认了经 pi 时该端点能正确记录 usage。 → [报告](experiments/044-pi-spark-qwen/report.md)

**EXP-045 — pi × Qwen 3.8 27B（DashScope）** (已验证)  
3/3 个 run 均在 iteration 1 完成（会话 8.8–12.1 分钟，API 调用 43–49 次，按公开单价折算每 run 约 $0.22–0.24）。因 harness 缺陷，成本守护只记录了 $0（D-1），不影响判定，已修复。 → [报告](experiments/045-pi-qwen38-27b/report.md)

**EXP-046 — pi × GLM-5.3-Flash（Z.ai）** (已验证)  
3/3 个 run 均在 iteration 1 完成（会话 7.1–11.0 分钟，API 调用 30–54 次，按按量计费公开单价折算每 run 约 $0.04–0.07）。本仓库首次测量 GLM。 → [报告](experiments/046-pi-glm53-flash/report.md)

**EXP-047 — pi × Gemini 4 Argon（Gemini API，自定义模型条目）完成验证（EN n=3）** (已验证)  
EN 3/3 均在 iteration 1 完成；门禁与两次独立复检均为 13/13·154/154，无人干预。会话 12.2–16.2 分钟，API 调用 46–66 次，按公开单价折算每次 run 约 $0.85–0.89。 → [报告](experiments/047-pi-gemini4-argon/report.md)

**EXP-048 — Claude Code × DeepSeek V4.1-Flash-1017 直连完成验证（EN n=3）** (已验证)  
EN 3/3 均在 iteration 1 完成；门禁与两次独立复检均为 13/13·154/154，无人干预。会话 3.0–4.9 分钟，按公开高峰单价折算每次 run 约 $0.06–0.08。output 与成本处于或低于 EXP-025（9 月权重）范围的下端，但客户端版本与运行时间也不同。 → [报告](experiments/048-deepseek-flash-1017/report.md)

**EXP-049 — pi × Muse Spark Open（OpenRouter，固定 Together）完成验证（EN n=3）** (已验证)  
EN 3/3 均在 iteration 1 完成；门禁与两次独立复检均为 13/13·154/154，无人干预。会话 5.2–6.7 分钟，按 OpenRouter 生成记录每次 run $0.45–0.67（与公开单价折算一致）。168 次调用全部由 Together 处理。 → [报告](experiments/049-pi-muse-spark-open/report.md)

**EXP-050 — pi × DeepSeek V4.1-Flash-1017 完成验证（EN n=3）** (已验证)  
EN 3/3 均在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，无人工干预。会话 4.4–4.9 分钟，按公开(高峰)单价折算每 run $0.05–0.07。 → [报告](experiments/050-pi-deepseek-flash-1017/report.md)

**EXP-051 — pi × Kimi K3.1 Pro・Pro Highspeed 完成验证（EN n=3）** (已验证)  
两个条件均为 3/3，6 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，无人工干预。会话 Pro 7.3–10.2 分钟、Highspeed 3.7–5.2 分钟，按公开单价折算每 run Pro $0.45–0.60、Highspeed $0.57–0.98。 → [报告](experiments/051-pi-kimi-k31/report.md)

**EXP-052 — Claude Code × Kimi K3.1 Pro・Pro Highspeed 直连完成验证（EN n=3）** (部分验证)  
Highspeed 3/3(已验证)，Pro 2/3(部分验证)。Pro 的第 3 个 run 代码已通过 13/13・154/154，但有两次迭代卡在等待硬编码端口 8000 的循环中，未能在 20 分钟上限内声明完成。6 个 run 中有 3 个出现停滞监控终止。按公开单价折算每 run Pro $0.67–0.93、Highspeed $1.00–1.40。 → [报告](experiments/052-kimi-k31-direct/report.md)

**EXP-053 — pi × GLM-5.3・GLM-5.3-Prime（OpenRouter）完成验证（EN n=3）** (已验证)  
两个条件均为 3/3，6 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，无人工干预或停滞。会话 GLM-5.3 6.1–7.6 分钟、Prime 5.8–8.1 分钟，按公开单价折算每 run GLM-5.3 $0.41–0.50、Prime $0.92–1.95，与 OpenRouter 逐次调用计费记录一致。首个使用 PROMPT v2 的实验。 → [报告](experiments/053-pi-glm53/report.md)

**EXP-054 — Codex × gpt-6.1-terra 完成验证（EN n=3）** (已验证)  
3/3 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，无人工干预或停滞。会话 1 分 40 秒–2 分 10 秒，为本仓库最短区间；按公开 API 单价折算每 run 约 $0.09–0.12(订阅 OAuth，无实际计费)。与 gpt-6.1-sol(EXP-033)的差异混有 Codex 版本与 PROMPT v1→v2 的干扰。 → [报告](experiments/054-gpt61-terra-codex/report.md)

**EXP-055 — pi × gpt-6.1-terra 完成验证（EN n=3）** (已验证)  
3/3 完成，但分别在第 6、5、7 次迭代完成：模型每次迭代只实现并提交一个功能组，然后自行结束回合(stopReason stop，无错误)。会话 4 分 3 秒–4 分 44 秒，按公开 API 单价折算每 run 约 $0.11–0.15(无实际计费)。同一模型在 Codex(EXP-054)中第 1 次迭代即完成；Codex 基础指令含“Autonomy and persistence”一节，pi 默认系统提示没有。 → [报告](experiments/055-pi-gpt61-terra/report.md)

**EXP-056 — pi × gpt-6.1-terra 使用 PROMPT v1 重做（已中止）** (暂缓)  
run 1 未在第 1 次迭代完成(第 1–3 次迭代通过 0/13→3→10 个文件)，重复了 EXP-055 每次迭代一个功能组的模式。按用户指示中止，未执行 run 2、3。观测结果与假设方向相反(n=1)。 → [报告](experiments/056-pi-gpt61-terra-v1/report.md)

**EXP-057 — pi × gpt-6.1-terra + 持续执行指令（EN n=3，含持续指令的 pi 正本首个结果）** (已验证)  
3/3 均在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154。会话 1 分 38 秒–1 分 47 秒，按公开 API 单价折算每 run 约 $0.05–0.07(无实际计费)；同日无该指令(EXP-055)需 5–7 次迭代、4–5 分钟。运行时属非正本组合；2026-10-28 同一指令被纳入 pi 正本，因此这是新 pi 正本条件下的首个结果。此前的 pi 结果未包含该指令。 → [报告](experiments/057-pi-gpt61-terra-persist/report.md)

**EXP-059 — Claude Code × Fable 5.2 原生完成验证（EN n=3）** (已验证)  
3/3 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，56 条响应全部来自 claude-fable-5-2。会话 4.2–4.8 分钟，output 23.3–25.7K，按公开 API 单价折算每 run 约 $2.37–2.47(订阅运行，无实际计费)。比 Fable 5.1(EXP-023)更短、output 约少 20%，但混有 Claude Code 版本与 PROMPT v1→v2 的干扰。 → [报告](experiments/059-fable52-ralph/report.md)

**EXP-060 — pi × Meta Muse Ember(OpenRouter)完成验证（EN n=3）** (已验证)  
AC 电源下 3/3 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，114 条 OpenRouter generation 全部由 Meta 提供(meta/muse-ember-20261109)。会话 1 分 48 秒–3 分 39 秒，每 run 实际计费 $0.028–0.056(与公开单价折算一致)。此前在电池低电量模式下运行的 3 个 run 同样 3/3 在第 1 次迭代完成，但本地工具时间约为两倍(中位数 62 秒对 30 秒)，作为对比记录保留。 → [报告](experiments/060-pi-muse-ember/report.md)

**EXP-061 — pi × K-EXAONE 2.5（EXAONE API）完成验证** (否定)  
即使放宽到 60 分钟、停滞 900 秒仍为 0/3。约 20 tok/s 的输出速度使长响应反复触发停滞监视，最佳 run 在 60 分钟时仅通过 4/13 个文件。 → [报告](experiments/061-pi-k-exaone25/report.md)

**EXP-063 — Antigravity CLI × Gemini 4 Carbon・Neon・Hydrogen(订阅认证)完成验证(每个模型 EN n=3)** (已验证)  
9 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，所有 run 均确认为订阅认证(authMethod=consumer)并解析为所请求的 -high 模型。会话时长：Hydrogen 4:04–4:39、Neon 6:22–6:58、Carbon 12:51–14:36。订阅运行无 API 计费，按公开单价折算每 run 约 Hydrogen $0.5、Neon $0.9、Carbon $0.8–1.0。有 1 个 run 因刷新后的 OAuth token 未复制到隔离 HOME 而认证失败；已在 harness 中加入 token 复制与 run 前认证检查并重新运行。 → [报告](experiments/063-agy-gemini4/report.md)

**EXP-064 — pi × Upstage Solar Mini 4.5 Preview(文件系统隔离，公开 EN n=2、参考 n=3)・Solar Pro 4・Solar Pro 4 Contributor(各 EN n=1)完成探索** (探索 — 公开 4/4 完成)  
所有公开 run 均完成，门控与两次独立复核均为 13/13・154/154。Mini 4.5 Preview 在阻止读取代理自身仓库以外文件的 macOS 沙箱下 2/2 在第 1 次迭代完成，分别为 5:49 和 6:52(6:52 已扣除 13 次 HTTP 429 错误造成的 37 秒限流等待，记录值为 7:29；另一个 run 没有 429)。此前 3 个隔离 Mini run 出现 4、62、77 次限流错误，应用户指示降为参考数据(扣除限流后 4:06–7:38，记录值 4:18–12:03)。更早的 4 个未隔离 Mini run 已从公开指标中剔除(1 个按用户指示排除，1 个读取了 harness 和上一个 run 的代码，1 个替代 run 找到并复制了早期 run 的代码而无效)。Pro 4 在第 2 次迭代以 38:26 完成，Pro 4 Contributor 在第 1 次迭代以 17:22 完成。按 Upstage 定价估算每 run 成本：Mini $0.07 和 $0.13、Pro 4 $1.73、Contributor $0.73(按 Pro 4 定价折算)。Mini 出现 429 的原因尚未确认，可能是每分钟 token 上限(Mini 为每分钟 150 万 token)造成的限流，因此要得到无限流的 Mini 测量，很可能需要向 Upstage 申请提高上限。n=1，无法判断 contributor 模型与 Pro 4 性能是否相同。此后的 Solar Pro 4 实验仅使用 contributor 版本。 → [报告](experiments/064-pi-upstage-solar/report.md)

**EXP-065 — pi × Inkling 2 Mini（OpenRouter，PrimeIntellect）完成验证（EN n=3）** (已验证)  
3/3 个 run 在第 1 次迭代完成（3:49、4:20、6:12），闸门与两次独立复评均为 13/13 · 154/154。Inkling 2 Mini 是激活参数 3.4B（总 26.4B）的开放权重 MoE。194 次调用全部由 PrimeIntellect 处理，OpenRouter 每 run 计费 $0.037–0.075，与公开单价（每 100 万 token 输入 $0.06、输出 $0.24，推理 token 按输出计费）换算一致。首次启动时文件系统隔离阻止 pi 读取规范持续执行指令文件，pi 在没有该指令的情况下运行，因此约 45 秒后停止;修复测试框架后重新运行。同一缺陷也影响了 EXP-064 的隔离 run。 → [报告](experiments/065-pi-inkling2-mini/report.md)

**EXP-066 — pi × Inkling 2 Mini（OpenRouter，PrimeIntellect fast 端点）完成验证（EN n=3）** (已验证)  
3/3 个 run 在第 1 次迭代完成（2:37、4:18、3:14），闸门与两次独立复评均为 13/13 · 154/154。212 次调用全部由 PrimeIntellect 处理，OpenRouter 每 run 计费 $0.101–0.224，与 fast 端点公开单价（每 100 万 token 输入 $0.15、输出 $0.60，为标准端点的 2.5 倍）换算一致。与同一天在标准 fp4 端点运行的 EXP-065 相比，会话时间中位数更短（3:14 对 4:20），但范围重叠且每个条件只有 3 个 run，因此不主张端点之间存在速度差异。每 run 成本约为 EXP-065 的 2–4 倍。 → [报告](experiments/066-pi-inkling2-mini-fast/report.md)

**EXP-067 — pi × Upstage Solar Mini 4.5(正式发布版)完成验证(EN n=3)** (验证)  
3/3 个 run 均在第 1 次迭代完成(6:40、7:13、6:20)。门禁与两次独立复评全部为 13/13・154/154,HTTP 429 和连接错误均为 0。按标价(每百万 token 输入 $0.10、输出 $0.40、缓存 $0.01)换算的估算成本为每个 run $0.067–0.138;按执行时生效的 90% 促销价约为 $0.007–0.014(未核对实际账单)。2026-12-04 的首次执行暴露了一个测试框架缺陷:隔离没有覆盖共用的 /tmp,run 读取了以往实验遗留的规范副本和上一个 run 的服务器日志。现已改为拒绝 run 启动时已存在的 /tmp 条目,当天的 9 个 run 仅作参考。 → [报告](experiments/067-pi-solar-mini45/report.md)

**EXP-068 — pi × Qwen 4(qwen4-35b-a3b · qwen4-max)完成验证(EN n=3)** (验证(M-59 3/3,M-60 3/3))  
6 个 run 全部在迭代 1 完成,门控与两次独立复评均为 13/13 · 154/154,API 错误 0 次。会话时间 qwen4-35b-a3b 为 5:20–9:56,qwen4-max 为 4:23–4:38。每 run 换算成本 a3b 为 $0.017–0.032,max 为 $0.27–0.28,两者都包含缓存读取单价假设(a3b 用模型文档的 $0.003,未核实;max 按输入的 10%),实际账单未核实。每个模型 n=3,不判定速度优劣。 → [报告](experiments/068-pi-qwen4/report.md)

**EXP-069 — Codex × gpt-6.3-astra(effort low)完成验证(EN n=3)** (验证)  
3/3 个 run 在迭代 1 完成(2:55、2:39、2:39)。门控与两次独立复评均为 13/13 · 154/154,没有用量上限或流错误。每 run 输出 5.2–5.5K token,其中推理 token 仅 24–61 个。按 Standard 单价(每百万 token 输入 $8、缓存输入 $0.40、输出 $40)换算,API 成本为每 run $0.51–0.58;运行使用 ChatGPT 订阅 OAuth,没有实际支出。effort low 由用户指定(模型默认为 medium)。Codex 0.177.4 的 `codex exec` 默认审批策略为 on-request(0.164.0 的日志为 never),未发生审批请求。 → [报告](experiments/069-gpt63-astra-low-codex/report.md)

**EXP-070 — Codex × gpt-6.3-astra(effort medium)完成验证(EN n=3)** (已验证)  
3/3 个 run 均在第 1 次迭代完成(3:48、3:43、3:55)。门禁与两次独立复评均为 13/13·154/154。每个 run 输出 7.0–7.5K token,其中推理 token 为 97–195。与 effort low(EXP-069,相同的 Codex CLI 0.177.4、执行框架和审批策略默认值,早一天运行)相比,会话时间、输出、模型请求数(27–31 对 18–21)和总输入均更高,且范围不重叠(各 n=3)。按 Standard 单价(每百万 token 输入 $8·缓存输入 $0.40·输出 $40)折算的 API 成本为每 run $0.76–0.85(low 为 $0.51–0.58)。由于使用 ChatGPT 订阅 OAuth 运行,没有实际支出。 → [报告](experiments/070-gpt63-astra-medium-codex/report.md)

**EXP-071 — pi × gpt-6.3-astra(thinking low)完成验证(EN n=3)** (已验证)  
3/3 个 run 均在第 1 次迭代完成(2:21、2:03、2:21)。门禁与两次独立复评均为 13/13·154/154。每个 run 输出 4.0–4.8K token(推理 0–26)。与同一模型和 effort 的 Codex CLI 0.177.4(EXP-069,早一天)相比,会话时间、总输入(104–190K 对 349–402K)和最大提示(11.4–15.3K 对 25.4–27.0K)均更小且范围不重叠;这是整个执行框架组合(系统提示、工具、持续执行指令、隔离)的差异,各 n=3。按 Standard 单价折算的 API 成本为每 run $0.38–0.50,由于使用 ChatGPT 订阅 OAuth 运行,没有实际支出。启动前,smoke 的持续执行指令探针出现假失败(模型在被要求引用系统指令时回答 NONE,但口令测试显示指令已送达),因此将技能探针改为口令方式。 → [报告](experiments/071-pi-gpt63-astra-low/report.md)

**EXP-072 — Antigravity CLI × Gemini Helium(effort high,订阅)完成验证(EN n=3)** (已验证)  
3/3 个 run 均在第 1 次迭代完成(2:58、2:24、2:31)。门禁与两次独立复评均为 13/13·154/154,所有请求都发往 gemini-helium-high。每个 run 输出 26.7–29.4K token(thinking 6.4–9.6K)。与同价的 Gemini 4 Hydrogen(EXP-063,agy 1.5.14,effort high:4:04–4:24,thinking 12.8–14.0K)相比,会话更短、thinking 约为一半,范围不重叠;agy 版本和运行日期也不同,因此这是整个组合的差异。API 折算成本为每 run $0.41–0.46,由于使用订阅认证,没有实际支出。agy 在运行当天从 1.5.30 自动更新到 1.6.1。 → [报告](experiments/072-agy-gemini-helium-high/report.md)

**EXP-073 — Antigravity CLI × Gemini Helium(effort low,订阅)完成验证(EN n=3)** (已验证)  
3/3 个 run 均在第 1 次迭代完成(3:19、2:51、2:49)。门禁与两次独立复评均为 13/13·154/154,所有请求都发往 gemini-helium-low。与同一早上运行的 effort high(EXP-072)相比,thinking 降至约三分之一(2.2–3.3K 对 6.4–9.6K),输出减少约 20%(21.6–22.7K 对 26.7–29.4K),范围不重叠。但由于模型响应次数增加(planner 步数 26–42 对 23–27),会话时间没有缩短(2:49–3:19 对 2:24–2:58,范围重叠)。API 折算成本为每 run $0.37–0.49,与 high($0.41–0.46)重叠;订阅运行,无实际支出。各 n=3。 → [报告](experiments/073-agy-gemini-helium-low/report.md)

**EXP-074 — Claude Code × Opus 5.6 原生完成验证（EN n=3）** (已验证)  
3/3 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，26 条响应全部来自 claude-opus-5-6。会话 3.6–3.9 分钟，output 22.4–25.1K，按公开 API 单价折算每 run 约 $1.30–1.39(订阅运行，无实际计费)。最初 3 个 run 仅作参考：用户安装的 superlite 插件给每个 run 加入了 Opus 5.6 审查子代理，因此按进程禁用该插件后重新运行(D-1)。与 Opus 5.5(EXP-026)相比混有时间点、Claude Code 版本与 PROMPT v1→v2 的干扰。 → [报告](experiments/074-opus56-ralph/report.md)

**EXP-075 — Claude Code × Sonnet 5.6 原生完成验证（EN n=3）** (已验证)  
3/3 个 run 全部在第 1 次迭代完成；门控与两次独立复核均为 13/13・154/154，44 条响应全部来自 claude-sonnet-5-6。会话 3.2–4.6 分钟，output 24.8–30.0K，按公开 API 单价折算每 run 约 $0.70–0.85(订阅运行，无实际计费)。最初 3 个 run 仅作参考：用户安装的 superlite 插件给每个 run 加入了 Opus 5.6 审查子代理，因此按进程禁用该插件后重新运行(D-1)。与 Sonnet 5.5(EXP-031)相比混有时间点、Claude Code 版本与 PROMPT v1→v2 的干扰。 → [报告](experiments/075-sonnet56-ralph/report.md)

**EXP-076 — pi × 本地 Qwen 4（Basalt，RTX 5060 Ti 16GB）完成验证（EN n=3）** (验证)  
在一块 16GB 消费级 GPU 上运行的量化模型 3/3 个 run 全部在迭代 1 完成，门控与两次独立复评均为 13/13 · 154/154。run 1 期间有其他客户端同时使用引擎，因此其时间仅作参考，并追加了 1 个 run（D-1，追加的 run 也完成）。独占引擎的 3 个 run 会话时间为 3:06–3:50，output 为 24.1–31.8K。没有 API 费用，未测量电力成本。 → [报告](experiments/076-pi-qwen4-local-basalt/report.md)

<!-- RESULTS:END -->

### 综合洞察（2026-09-21更正）

- EXP-001更正后的PTE/Ralph代理指标比为8.27倍；评分集不同，不能视为同等质量的成本比较。
- EXP-003下降22.45%，未达预设30%标准。撤回EXP-004两倍波动及无效果的结论。
- 首轮成功仅支持相应条件下的实现可行性。循环恢复贡献与维护性能需要单独评估。
- 3次成功或不同时期的耗时不足以确定通用排名或因果效果。订阅成本未测量不意味着免费。

9. **DeepSeek V4.1-Flash 无需调整即通过直连标准，并显示出全部条件中最快一档·最低成本的特征（EXP-025）。** 仅替换 3 个 env 值，Flash·V4-Pro 在 EN·KO 各 3/3，共 12/12 在 iter 1 完成（响应 model 字段全部保持）。Flash EN 4.6–6.0 分钟·每 run 折算约 $0.1（缓存命中输入 $0.006/M），低于 Codex×sol（5.3–10.0 分钟）一档；Pro 12–16 分钟·约 $0.5，output 为 1.5 倍。因时点·框架混淆，不确定速度·成本优势；作为直连可复用案例（第 4 家）和特征记录保留。
10. **Opus 5.5 仅替换模型 ID 即通过原生框架，并显示出原生 Claude 条件中最短·最低输出的特征（EXP-026）。** EN·KO 各 3/3，共 6/6 在 iter 1 完成（各 2 次复验一致）。6 个 run 中 5 个为 4.0–4.2 分钟·output 约 20K，低于 Fable 5.1（6.2–7.8 分钟·28.7–35.8K）和 Opus 5（8.9–17.6 分钟·39–49K）的分布，KO 下也保持同一档。这与第 8 条的解释（输出量扩大是 Opus 5 特有特征）一致。但这是与时点·CLI 版本不同的基准并置，且为 n=3 观测，在同期交叉重测之前不确定速度优势。 （EXP-031 中 Sonnet 5.5 再次刷新了这一最短·最低基准 —— 见第 15 条。）
11. **GPT-6 系列 3 个模型（astra·sol·luna）在 Codex 框架中仅替换模型 ID 即全部完成（EXP-021·027）。** sol·luna 各 3/3 在 iter 1 完成（响应 model 字段全部一致）。sol 3 个 run 均为 4.8–5.2 分钟·output 约 11K，离散度小；luna 为 5.4–10.0 分钟·output 13.4–21.5K，与其 "fast" 定位不同，在此任务中没有比 sol 更短的 run。与 astra（EXP-021，7 分钟左右）的差异受时点·CLI 版本混杂影响，不归因于模型。EXP-027 是封装新模型基准流程的 `ralph-model-benchmark` 技能的首次应用。
12. **Sonnet 5 在原生框架中 EN·KO 也都完成了，但比同一框架中的上位模型更慢、输出更多（EXP-028）。** EN 3/3·KO 3/3 完成（所有消息的响应 model 字段均为 `claude-sonnet-5`）。5 个 run 在 iteration 1 完成；en-1 由代理把脚手架、测试准备和实现拆成 3 个 iteration，在 iteration 3 完成（无 rejected）。会话 11.2–16.8 分钟·output 57.6–73.7K，高于 Opus 5.5（EXP-026，4.0–8.4 分钟·18.6–28.2K）与 Fable 5.1（EXP-023）的观测范围。测量日期与 Claude Code 版本不同，不归因于模型本身。
13. **第三种框架 pi 也在无转换层的情况下用 3 个开放权重系模型完成（EXP-029）。** 将 pi coding agent 直连各提供方的 OpenAI 兼容端点，kimi-k3·qwen3.8-max·deepseek-flash 各 EN 3/3，共 9/9 完成（响应 model 字段全部一致，框架故障排查 0 次）。8 个 run 在 iteration 1 完成；qwen-en-1 因评分端口被外部进程占用而记录为 iteration 5（其 iteration 1 代码复评也通过）。会话时长：flash 1.9–4.1 分钟（已反映 D-3 重跑），kimi 9.5–9.9 分钟，qwen 15.6–29.0 分钟。与同一模型此前的 Claude Code 直连 run（EXP-013·014·025）相比，框架与 API 格式（Anthropic 兼容 vs OpenAI 兼容）同时不同，因此不把差异归因于 pi。至此 Ralph 循环基准可在 Claude Code·Codex·pi 三种框架上按同一流程复现。
14. **pi 在厂商的基准模型上也完成了任务（EXP-030）。** 用 pi 运行 Opus 5.5（Anthropic API 密钥直连）和 gpt-6-sol（ChatGPT OAuth），各 EN 3/3，6 个 run 全部在 iteration 1 完成。会话时长 Opus 5.5 为 3.1–4.9 分钟、gpt-6-sol 为 4.2–5.6 分钟，与原生代理基线（EXP-026 Claude Code 4.0–8.4 分钟，EXP-027 Codex 4.8–5.2 分钟）范围重叠；output 则 pi 一侧更低（Opus 5.5 16.6–19.8K 对 18.6–28.2K，gpt-6-sol 7.0–8.6K 对 10.4–11.0K）。代理与 API 路径（系统提示、工具、thinking 传递方式、缓存 TTL）同时不同，因此这些差异是整个组合的差异，不归因于 pi。
15. **Sonnet 5.5 在原生框架中以迄今所有 Claude 条件中最短的路径完成（EXP-031）。** EN 3/3·KO 3/3，6 个 run 全部在 iteration 1 完成（各 2 次复验一致，响应 model 字段全部为 `claude-sonnet-5-5`）。会话 2.5–4.2 分钟、output 15.2–20.9K、API 调用 16–24 次，低于同一原生框架的 Opus 5.5（4.0–8.4 分钟·22–41 次）、Fable 5.1 和 Sonnet 5（11.2–16.8 分钟·82–140 次）的分布，且 6 个 run 均未使用 Read/Write/Edit，仅用 Bash 编写文件。与上一代 Sonnet 5 差距很大，但测量日期、Claude Code 版本和框架端口注入（自本实验起以 `PORT` 注入空闲端口）同时不同，因此不归因于模型本身。
16. **pi × Sonnet 5.5 创下本仓库最短的完成会话（EXP-032）。**（最短记录已由 EXP-054 刷新 — 见第 21 条） 通过 pi 运行 Sonnet 5.5（Anthropic API 密钥直连），EN 3/3 全部在 iteration 1 完成（各 2 次复验一致，响应 model 字段全部为 `claude-sonnet-5-5`）。会话 1.8–3.2 分钟（最短 1 分 49 秒）、output 10.9–14.7K，比同日原生 Claude Code × Sonnet 5.5（EN 2.9–4.2 分钟·15.2–20.0K）更短更少。pi 0.87.1 内置列表中没有该模型，因此以复制内置 Sonnet 5 定义的自定义条目调用；代理、thinking 传递方式和缓存 TTL 也同时不同，因此不将差异归因于 pi 本身。
17. **Gemini（gemini-3.8-flash）也在 Antigravity CLI 和 pi 两个框架中完成，但会话比其他 Flash 级模型更长（EXP-035·036）。** 使用 Gemini API 密钥，Antigravity CLI（agy 1.3.1，effort high）和 pi（thinking high）各 EN 3/3，共 6/6 完成。agy 的 run 1·2 在 iteration 1 完成；run 3 因代理自行运行的框架评分器终止了 agy 进程，在 iteration 2 完成。会话 agy 15.5–22.4 分钟、pi 13.1–15.6 分钟，每个 run 的模型响应为 100–192 次，远多于 pi × deepseek-flash（EXP-029，25–40 次·1.9–4.1 分钟）。两项实验暴露了一个结构问题：run 目录位于框架目录内，代理可以访问评分器和之前 run 的记录（EXP-029 的 3 个会话中也有发现），后续需要将两者分离。
18. **Haiku 5.5 在原生框架中完成，按公开单价折算的成本是 Claude 系列条件中最低的（EXP-037）。** EN 3/3 完成（run 2、3 在 iteration 1；run 1 的 iteration 1 搭建脚手架后未声明完成即结束，于 iteration 2 完成）。复验各 2 次一致，响应 model 字段全部为 `claude-haiku-5-5`。会话 5.1–7.9 分钟、output 49.0–57.6K、API 调用 38–59 次，比 Sonnet 5.5（EXP-031）更长更多，但单价为 Sonnet 5.5 的 1/20，每 run 折算 $0.06–0.16（中位数 $0.09）。该值包含提示超过 100K 请求的 5 倍单价。由于 shell 中导出了 API 密钥，本实验使用 API 密钥而非订阅运行（D-1），因此实际产生了费用，缓存为 5 分钟 TTL，与使用订阅运行的其他原生条件认证方式不同。因未隔离，run 1 调用了暴露的 context7 MCP。存在日期与 CLI 版本混杂，不据此确定优劣。
19. **pi × Haiku 5.5 也 3/3、全部在 iteration 1 完成（EXP-038）。** 与同日的 Claude Code × Haiku 5.5（EXP-037）相比，output（50.0–55.4K）和 API 调用（38–46 次）处于相近范围，会话 5.4–5.9 分钟，波动小。起始提示约 3K，小于 Claude Code（约 32K），因此超过 100K 的请求只有 3 次，每 run 折算 $0.05–0.09。run 1 中代理运行 `pgrep -fl` 输出了同一台机器上其他进程的命令行，其中的密钥留在了会话记录中（D-1，存档已脱敏）。仅移除环境变量并不能阻止代理读取其他进程的信息。
20. **能装进一台 DGX Spark 的开放权重模型首次出现了未完成和提供方计量缺陷（EXP-042、043、044）。** pi × Bedrock gpt-oss-120b 在 20 分钟上限下为 0/3（EXP-043）。它反复在前台运行开发服务器导致停滞，并提交无法启动的代码，超出上限再运行约 120 分钟也未通过。Claude Code 直连 DashScope 的三款 Qwen（EXP-042）在 flash 2/2、q27 1/1、coder 1/2 完成后中止。DashScope 的 Anthropic 兼容端点在 usage 中漏报 tool_result token，导致自动压缩从未触发；输入上限最小的 qwen3-coder-next 反复出现 400 错误，两个 run 折算成本下限约 $89。使用同一端点的早期实验（EXP-013、016、017）的 token 数据需要复查。EXP-044（pi × Qwen 三款）在第一个 run 中止。从这一批起每 run 上限由 4 小时改为 20 分钟，因此完成率不与早期实验直接比较。之后，pi × qwen3.8-27b（EXP-045，30 分钟上限）3/3 在 iteration 1 完成（会话 8.8–12.1 分钟，按公开单价折算每 run 约 $0.22–0.24）。比同一 27b 在 Claude Code 直连下（EXP-042：25.3 分钟、$1.29）更短更便宜，但 harness、API 格式和时间同时不同，且 n 较小。
21. **Codex × gpt-6.1-terra 的完成会话比 pi × Sonnet 5.5 的最短记录更短（EXP-054）。** 通过 Codex CLI 0.164.0（ChatGPT 订阅 OAuth，effort medium，PROMPT v2）运行 gpt-6.1-terra，EN 3/3 全部在 iteration 1 完成（各 2 次复验一致，响应 model 字段全部为 `gpt-6.1-terra`）。会话 1 分 40 秒–2 分 10 秒、output 6.3–7.2K，短于第 16 条的 EXP-032（最短 1 分 49 秒），按公开 API 单价折算每 run $0.09–0.12（订阅，无实际计费）。它明显短于同一 Codex 测试框架下的 gpt-6.1-sol（EXP-033，6–10 分钟），但 Codex 版本（0.160.0→0.164.0）、客户端模型元数据（fallback→注册值）与 PROMPT（v1→v2）同时变化，因此不把差异归因于模型本身。与测试框架和模型都不同的 EXP-032 的先后也只是 n=3 的观测值，不解读为排名。
22. **同一模型会因测试框架的系统指令不同，而“一次完成”或“分多次循环完成”（EXP-054–057）。** gpt-6.1-terra 在 Codex（EXP-054）中 3/3 于第 1 次迭代完成，但在 pi 正本条件（EXP-055）下每次迭代只实现并提交一个功能组便自行结束回合，分别在第 6、5、7 次迭代（4–5 分钟）完成。它似乎把正本 PROMPT 中的“pick the single most important remaining piece of work … and do it”理解为每次调用只做一件事；恢复为 PROMPT v1 也未改变（EXP-056，n=1，已中止）。Codex 基础指令有“Autonomy and persistence”一节，pi 默认系统提示没有。用 `--append-system-prompt` 追加概括该节的 113 词指令后（EXP-057），同日同条件下变为 3/3 第 1 次迭代完成、1 分 38 秒–1 分 47 秒。Sonnet 5.5 与 gpt-6.1-sol 在同一 pi 中无此指令也在第 1 次迭代完成，因此该行为来自模型与框架指令的组合。Ralph 循环仍能接续每次迭代的进展使该模型完成（观测到循环贡献）。EXP-057 运行时属非正本组合，但 2026-10-28 用户决定将同一指令纳入 pi 正本，使其成为新 pi 正本条件下的首个结果。与此前的 pi 结果（EXP-029–056）比较时，应将该指令的有无记为干扰变量。
23. **首次出现提供方服务速度先于模型能力阻碍完成的案例 (EXP-061)。** pi × K-EXAONE 2.5（EXAONE API，免费，OpenAI 兼容直连）输出速度约 20 tok/s（reasoning_effort max 与 high 相同）。pi 在响应结束后才写入会话，因此单个长响应会触发停滞监视；在正本上限（20 分钟、300 秒）下第一个 run 的两次迭代均停滞终止并被中止。放宽到 60 分钟、900 秒后仍为 0/3，最佳 run 仅通过 4/13 个文件。429 为 0 次。停滞响应未留下内容，无法区分长生成与流停滞，因此这是当日服务条件下的观测，不能断定为模型能力上限。
24. **Gemini 4 的三个模型(Carbon、Neon、Hydrogen)通过 Antigravity CLI 订阅认证路径全部在第 1 次迭代完成，但同一代内耗时相差约 3 倍 (EXP-063)。** 在 agy 1.5.14(effort high，Google 账号订阅认证)下，每个模型 EN 3/3，共 9/9 在第 1 次迭代完成。会话时长：Hydrogen 4:04–4:39、Neon 6:22–6:58、Carbon 12:51–14:36。Carbon 的 output 与 thinking token 约为另外两个模型的 1.5–2 倍，每次响应的模型等待也为 28–41 秒，长于 Hydrogen(7–9 秒)。每秒模型等待的 output 约为 Carbon 70–76、Hydrogen 188–207 token。订阅运行无计费，按公开单价折算每 run Hydrogen 约 $0.5、Neon 与 Carbon 约 $0.9。比 EXP-035(agy × gemini-3.8-flash，15.5–22.4 分钟)更短，但 agy 版本、认证路径与 PROMPT 版本同时变化，因此不将差异单独归因于模型。
25. **改变推理强度(effort)不影响完成结果,但对时间和成本的影响因模型而异(EXP-069、070、072、073)。** 在同一执行框架中只改变 effort 的两组均以 3/3 在第 1 次迭代完成。Codex × gpt-6.3-astra 从 low 提高到 medium 后,会话约变为 1.4 倍(2:39–2:55 → 3:43–3:55),API 折算成本约变为 1.5 倍,范围不重叠。即使在 medium 下推理 token 也每 run 不到 200 个,增加部分来自普通输出和输入。agy × Gemini Helium 从 high 降到 low 后,thinking 降至约三分之一、输出减少约 20%,但模型响应次数增加,会话时间(2:24–2:58 对 2:49–3:19)和折算成本范围重叠。在本任务中降低 effort 没有失去完成,但能否节省时间和成本取决于模型。每个条件 3 个 run。
26. **在一块 16GB 消费级 GPU 上运行的量化模型也在第一次迭代完成了该任务（EXP-076）。** 用 pi 运行本地 Qwen4-35B-A3B（3.0bpw，Basalt 0.11.0，RTX 5060 Ti 16GB，上下文 131,072），EN 3/3 完成（各两次复评一致）。第一个 run 期间有其他客户端同时使用引擎，因此其时间仅作参考，并追加了 1 个 run，追加的 run 也完成。独占引擎的 3 个 run 会话为 3 分 06 秒–3 分 50 秒，output 为 24.1–31.8K。上下文小于预检标准（200K），但最大提示不超过 57K。该结果来自起始提示较小的 pi，不能直接套用到其他框架。会话比同一模型在 DashScope 上的执行（EXP-068，5.3–9.9 分钟）短，但量化、引擎、采样和时间都不同，因此不归因。没有 API 费用，未测量电力成本。

## 实验生命周期

1. 复制 `templates/experiment-readme.md` 到 `experiments/NNN-名称/README.md` 并撰写实验设计（假设、条件、测量方法、成功标准）
2. 按条件运行会话，将会话日志·测量结果保存到 `runs/<条件名>/`
3. 在 `report.md` 中撰写 token 差异分析与结论——头部保持 `- 가설: [코드](...) — ...` 与 `- **판정: ...** — <一句话摘要>` 的格式（README 自动生成解析这两行）
4. 更新 `hypotheses/catalog.md` 的状态（未实验 → 进行中 → 验证/否定）
5. 在 `scripts/readme_i18n.json` 中添加新实验的英·日·中翻译（标题·假设·判定·摘要）——缺失时该语言 README 会填入韩文原文并由脚本给出警告
6. 提交 `report.md` 时，pre-commit 钩子会自动更新 4 个 README（ko/en/ja/zh-CN）的实验结果部分。新克隆的仓库需先执行一次 `git config core.hooksPath hooks`（手动更新：`python3 scripts/update_readme_results.py`）

## 目录结构

```
├── ideation.md            # 最初的构思（保留原样）
├── ROADMAP.md             # 分阶段路线图
├── hypotheses/catalog.md  # 假设目录 + 实验状态表
├── experiments/           # 实验目录（NNN-名称/）
│   └── 001-ralph-vs-plan-then-execute/
├── tasks/                 # 共同任务规范（跨条件复用）
│   └── realworld-backend/
├── templates/             # 实验设计·报告模板
├── scripts/               # 测量·汇总封装脚本
└── docs/specs/            # 设计文档
```
