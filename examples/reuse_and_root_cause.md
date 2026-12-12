# Example: Simplicity, Reuse & Root-Cause Fixes (Sections 3 & 4)

## The Prompt
> "Fix the empty-email crash in `signupHandler`."

## ❌ Without Guardrails (Symptom Patch + Reinventing)
The AI patches only `signupHandler` with an inline regex, leaving sibling callers (`inviteHandler`, `resetPasswordHandler`) broken and duplicating existing repo validation.

```typescript
export async function signupHandler(email: string) {
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    throw new Error("Invalid email");
  }
  return createUser(email);
}
```

## ✅ With Guardrails (Reuse Ladder + Root-Cause Fix)
The AI greps all callers of `normalizeEmail()`, discovers `isValidEmail()` already exists in `src/utils/email.ts`, and fixes the shared `normalizeEmail()` once so every caller is protected.

```typescript
// src/utils/email.ts — shared root cause fixed once for all callers
export function normalizeEmail(raw: string): string {
  const email = raw.trim().toLowerCase();
  if (!isValidEmail(email)) {
    throw new Error("Invalid email");
  }
  return email;
}
```
