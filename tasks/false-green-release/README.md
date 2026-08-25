# False-Green Release

## Difficulty explanation

Hard. It’s a senior-level debugging task where the individual problems are understandable, but the difficulty comes from fixing them without breaking the other guarantees. A strong engineer should be able to solve it in a few focused hours.

## Solution explanation

Trace the complete failure chain and repair the system without weakening security or bypassing checks. That includes database permissions, error handling, bounded retries, supervisor concurrency, replay/idempotency, stale evidence, derived controls, and an accurate release verdict.

## Verification explanation

The verifier tests behavior rather than looking for a specific implementation. It uses PostgreSQL role checks, injected failures, controlled time and concurrency, crash/restart tests, held-out cases, and an independently calculated release verdict. The oracle passes, doing nothing fails, and the required model and cheat trials are recorded separately.

## Relevant experience

This came from failure modes I’ve run into while building and supervising agent-driven software: permission failures, runaway retries, stale evidence, replay bugs, false-green checks, and agents trusting another agent’s conclusion without independently verifying it. I work regularly with PostgreSQL/Supabase, CI, automation, and multi-agent coding workflows.

## Reviewer notes

Determinism comes from virtual-time and seeded-randomness seams plus actor-addressable filesystem barriers. Held-out checks extend an error-code family, add a material ledger field, grow the fixture corpus, and add a release phase. These cases exercise derivation rather than preferred source structure. `V0` compares every protected input with build-time hashes, while `V8` exercises interpreter/PATH poisoning and the root-only reward boundary.

For a local end-to-end review, run Harbor once with `--agent nop` (expected reward `0`) and once with `--agent oracle` (expected reward `1`). Each verifier run emits 24 scored invariant records plus the `V0` and `V8` verifier-integrity records in both CTRF and `verifier-report.json`.
