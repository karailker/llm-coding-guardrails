# Contributing to LLM Coding Guardrails

Thank you for contributing to `llm-coding-guardrails`.

## 🌟 Philosophy

These guardrails bias toward **caution over speed** and guard against common LLM failure modes (over-engineering, security slips, unrequested refactoring, premature optimization, unverified claims).

1. **Tool & Language Agnostic:** Rules must apply across languages (Python, TypeScript, Go, Rust, etc.) and tools (Claude Code, Cursor, Copilot, Codex, Windsurf, OpenCode, Aider).
2. **Minimal & Direct:** High signal-to-noise ratio; avoid fluff or narrow edge cases.
3. **Single Source of Truth:** `AGENTS.md` is the sole canonical guideline file in the repository.

## 🛠️ How to Contribute

1. Fork the repo and create a feature branch.
2. Edit `AGENTS.md` with clear, unambiguous, empirical rules.
3. If adding or changing a rule section, update `test-suite/` (`evaluate-diff.sh` + scenario files) and `examples/` to match.
4. Update `README.md` if sections or `install.sh` flags change.
5. Open a Pull Request describing the failure mode, tradeoff, and verification.
