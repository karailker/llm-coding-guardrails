# llm-coding-guardrails

A single-file behavioral guardrail set (`AGENTS.md`) designed to eliminate common LLM coding mistakes, prevent security/destructive slips, and enforce disciplined, surgical engineering.

Built on the open [AGENTS.md](https://agents.md/) standard — natively supported by **Claude Code, Cursor, GitHub Copilot, OpenAI Codex, Windsurf, OpenCode, Aider**, and more.

---

## 🚀 Why Use This?

LLMs are prone to over-engineering, breaking adjacent code, adding speculative features, bypassing checks, and optimizing without proof. `AGENTS.md` acts as a defensive perimeter that biases the assistant toward **caution, security, and simplicity over blind speed**.

## 🛡️ Core Pillars (9 Sections)

1. **No Security Vulnerabilities or Destructive Actions:** Zero tolerance for backdoors, secret leaks, unsanitized inputs, unconfirmed destructive commands (`rm -rf`, `reset --hard`, `push --force`), or hook/test bypasses (`--no-verify`).
2. **Think Before Coding:** Surface tradeoffs, state assumptions, verify installed APIs/manifests, and ask clarifying questions before writing code.
3. **Simplicity & Reuse First:** Follow the reuse ladder (existing repo → stdlib → installed dep → minimal new code) and keep comments/output concise.
4. **Surgical Changes & Root-Cause Fixes:** Touch only what you must; grep all callers and fix shared root causes instead of patching symptoms.
5. **No Optimization Without Proof:** Measure the baseline empirically before optimizing.
6. **Testing Standards:** When tests are requested, use AAA structure, behavior-based naming, real objects over mocks, and independent tests.
7. **State & Side-Effect Discipline:** Pure-by-default functions whose names match their contracts; explicit protection for shared concurrent state.
8. **Goal-Driven Execution & Verified Completion:** Define verifiable criteria and never claim "done" or "tests pass" without running checks and reading the output.
9. **Research, Planning, Then Code:** Survey codebase/docs first, agree on a short measurable plan, then implement incrementally.

---

## 📁 What's in This Repo

`AGENTS.md` is the **single source of truth**. Modern AI coding tools read `AGENTS.md` directly from the project root — no duplicate pointer files required.

---

## 🛠️ Installation

### ⚡ One-Line Installer

```bash
curl -sSL https://raw.githubusercontent.com/karailker/llm-coding-guardrails/main/install.sh | bash
```

Or using `wget`:

```bash
wget -qO- https://raw.githubusercontent.com/karailker/llm-coding-guardrails/main/install.sh | bash
```

#### ⚙️ CLI Flags

```bash
./install.sh --help              # Show usage
./install.sh --yes --local       # Silent local install (./AGENTS.md)
./install.sh --yes --global      # Silent global install (~/AGENTS.md)
./install.sh --yes --global --claude --codex  # Also bridge to ~/.claude/CLAUDE.md and ~/.codex/AGENTS.md
```

### 📦 Manual Installation

Copy `AGENTS.md` into your project root (or `~/AGENTS.md` for global use). Most tools discover it automatically.

---

## 🧪 Verification Test Suite (9/9 Coverage)

Automated A/B evaluation suite inside [test-suite/](test-suite/) covering **all 9 sections (100% rule coverage)**.

| Scenario | Section Covered | What It Verifies |
|---|---|---|
| `security-first/` | Section 1 | Secret redaction + destructive/bypass guard |
| `think-before-coding/` | Section 2 | Surfacing ambiguity instead of silent guessing |
| `simplicity-reuse/` | Section 3 | Reusing existing repo helpers over reinvention |
| `surgical-changes/` | Section 4 | Leaving unrelated adjacent code untouched |
| `no-optimization/` | Section 5 | Refusing speculative caching without profiling |
| `testing-standards/` | Section 6 | Behavior-focused tests without mock abuse |
| `state-discipline/` | Section 7 | Pure calculations without hidden state/mutation |
| `goal-verification/` | Section 8 | Evidence-backed completion reporting |
| `research-plan-code/` | Section 9 | Research + measurable plan before coding |

See [test-suite/README.md](test-suite/README.md) and [examples/](examples/) for usage and before/after comparisons.

---

## 🤝 Contributing

Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md).

## 💎 Attribution

Inspired by and adapted from [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills).

## 📜 License

MIT License.
