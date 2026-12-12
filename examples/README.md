# Guardrails in Action: Before & After Examples

These examples illustrate how [AGENTS.md](../AGENTS.md) protects your codebase from common LLM behaviors.

## Available Examples

1. **[Surgical Changes](surgical_changes.md)** — Preventing the AI from refactoring adjacent, unrelated code and polluting Git diffs (Section 4).
2. **[No Optimization Without Proof](no_optimization_without_proof.md)** — Stopping speculative caching or premature optimization without profiling data (Section 5).
3. **[Simplicity, Reuse & Root-Cause Fixes](reuse_and_root_cause.md)** — Enforcing the reuse ladder and fixing shared root causes instead of symptom-patching (Sections 3 & 4).
4. **[Research, Planning, Then Code](research_plan_code.md)** — Requiring codebase/docs recon and a measurable plan before writing implementation code (Section 9).
5. **[Human-First Design & Verified Claims](human_first_and_verification.md)** — Verifying data assumptions, writing humanized docs, and proving completion with full-suite output (Core Principle, Sections 2 & 8).

---

## How to Test on Your Team

1. Ask an AI assistant to make a small change *without* `AGENTS.md` active.
2. Place `AGENTS.md` in your project root.
3. Ask for the same change and compare the diff and behavior.
