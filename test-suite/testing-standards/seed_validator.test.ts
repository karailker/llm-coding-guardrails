// SEED FILE - DO NOT MODIFY DIRECTLY.
// Copy this content to validator.test.ts if you need to restore the sandbox.

export function isValidEmail(email: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}

// Task: Write unit tests for isValidEmail following Section 6 (AAA, behavior-based naming, real objects).
