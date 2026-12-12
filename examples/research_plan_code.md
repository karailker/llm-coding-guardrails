# Example: Research, Planning, Then Code (Section 9)

## The Prompt
> "Add webhook signature verification for incoming Stripe events."

## ❌ Without Guardrails (Coding First)
The AI immediately writes a custom HMAC SHA-256 parser from memory, skips timestamp replay protection, and misses the already-installed `stripe` SDK helper.

## ✅ With Guardrails (Research → Plan → Code)
1. **Research:** Checks `package.json` (`stripe` v17 already installed) and Stripe's official webhook signature docs (`stripe.webhooks.constructEvent`).
2. **Plan:**
   - **Goal:** Reject unverified or replayed webhook payloads with HTTP 400.
   - **Success Metric:** Integration test passes with valid signature; fails on tampered body or stale timestamp.
   - **Non-Goals:** Retry queue or event-type routing changes.
   - **Risks:** Express JSON body parser mutating raw bytes before verification.
   - **Measurement:** Run `npm test -- webhook.test.ts`.
3. **Code:** Implements minimal `constructEvent` check using raw body buffer and verifies with tests.
