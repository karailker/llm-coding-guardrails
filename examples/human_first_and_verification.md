# Example: Human-First Design & Verified Claims (Core Principle & Section 8)

## The Prompt
> "Add a helper to deduplicate `user_id` rows from the import batch, update the docs, and confirm tests pass."

## ❌ Without Guardrails (Unverified Assumption + AI-Slop Docs + Fake Pass)
The AI guesses `user_id` is globally unique, writes robotic filler documentation, and reports "all tests pass" after running only a single test file.

```markdown
<!-- AI-slop README snippet -->
This revolutionary, enterprise-grade utility seamlessly empowers your application
with cutting-edge, robust deduplication capabilities!
```

## ✅ With Guardrails (Data-Verified + Humanized + Full-Suite Evidence)
1. **Verify assumption:** Checks `COUNT(*)` vs `COUNT(DISTINCT user_id)` and discovers `user_id` repeats across `tenant_id` — uses `(tenant_id, user_id)` as the key.
2. **Humanized prose:** Writes plain, concrete docs for the human maintainer:
   > "Deduplicates import rows by `(tenant_id, user_id)` because `user_id` is only unique per tenant."
3. **Full-suite evidence:** Runs the full test suite, reads the complete output, and reports the exact command, pass count, and any skipped checks.
