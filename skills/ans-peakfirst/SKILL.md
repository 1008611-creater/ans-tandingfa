---
name: ans-peakfirst
description: "Use when user says '下一步最优', 'PeakFirst', or 'Next best move', or wants to push an AI deliverable to 9.5/10: lock buyer, inspect real top-1% refs, output 500-char brief + 3 prompts, build clean-room, blind-audit top 3 flaws."
---

# ANS PeakFirst (ANS 探顶法 · V3.2)

Break LLMs out of 60-point regression-to-the-mean using one positive, evidence-backed workflow instead of piling on 20 negative bans.

## 1. Core Trigger (`下一步最优` / `PeakFirst` / `Next best move`)

When invoked, **do not edit any files yet**. Research deeply first, then reply in two separated zones:

### Upper Zone · Decision Brief (~500 Chinese chars / ~250–300 English words, 15-second scan)
1. **Lock buyer + real top-1% check + reality score (≤ 3 sentences)**:
   - Spot blind spots and lock **who decides, who pays, and what taste they reward** (if unclear, state `Assumed buyer = X`; if totally ambiguous, ask 1 single question about the buyer first).
   - Inspect **1–2 real top-1% references** (live site, real screenshot, or source repo — never rely on stale memory alone) matching that buyer's taste.
   - Give 1 honest sentence on where current work sits on an external 10-point bar. If the underlying asset or model has hit its ceiling, call stop immediately.
2. **Three contrasting direction cards** (2–3 plain sentences each: borrowed playbook, why it raises the ceiling, non-negotiable guardrails, verification check, and whether `1+2` can run in parallel):
   - **Direction 1 (Recommended)**: Direct ceiling breakthrough.
   - **Direction 2 (Breakout / Pivot)**: Cross-domain or zero-baggage reset aimed straight at 9.5+.
   - **Direction 3 (Ship / Revenue / Cut Losses)**: Real-world validation or stop-loss. If current output is already ≥ 8.5 and has not reached a real user or public audience for > 48h, state explicitly who to ship to today to get real feedback or revenue.

---

### Lower Zone · Copy-Ready Prompts (below a `---` divider, outside upper length budget)
Attach 3 standalone prompts inside fenced code blocks (one per direction) ready to paste into a fresh window / Claude Code / Codex / Antigravity / ChatGPT, carrying the locked buyer taste, real references, guardrails, and verification bar.

### Post-Selection Execution Standard (after user replies `1`, `2`, `3`, or `1+2`)
- **Clean-room rewrite**: If 2 rounds still disappoint or legacy structure drags quality down, do not patch dirty files — rewrite from scratch in a fresh directory or route, compare side by side, then swap.
- **Context isolation**: Delegate large builds to a clean subagent (or ask the user to open a fresh window) carrying only the goal, guardrails, and real references.
- **Zero-history blind audit**: After verifying on the real running output, invoke an independent zero-history reviewer (fresh subagent or remind user to open a new window) to compare side by side against external 10-point references, identify and fix the **ugliest 3 flaws**, and report 3 `"Before → After Verified"` evidence items.
- **Taste compounding**: Append any new preference or rule the user states in passing as 1 concise line into `./taste-log.md` (create the file if missing; in plain web chat without file tools, output the 1-line entry so the user can paste it).

## 2. Routing Matrix (Active When Loaded — Copy Summary to CLAUDE.md/AGENTS.md for Always-On)

| Trigger | Positive Action | Anti-Pattern to Avoid |
|---|---|---|
| **New build** (site / UI / 3D / deck / workflow) | Lock buyer taste & prerequisites; check existing tools; inspect 1–2 real top-1% references + 1 cross-domain trick; present 2–3 contrasting low-cost prototypes for a 10-second pick. | Designing for imaginary aesthetics; skipping live references; building a full mediocre v1 immediately. |
| **0→1 vs 6→9 split** | 0→1: move baseline checks into scripts, keep core rules ≤ 5. 6→9: concentrate each round on breaking through the weakest 1–2 dimensions. | Stuffing 40 bans into 0→1; making tiny uniform tweaks across 10 dimensions in 6→9. |
| **Stuck 2 rounds (gain < 0.5)** | Diagnose 1 of 4 root causes: ① asset/model ceiling, ② missing firsthand info, ③ legacy shell drag, ④ sloppy execution. Stop on ①; force fresh-directory rewrite on ③. | Prompt-tweaking endlessly against a hard asset ceiling; patching dirty legacy shells. |
| **Ready to deliver / self-review** | Separate builder from judge. Never treat "tests green / 0 lint errors" as a 9.5 product. Run independent zero-history audit and show 3 `"Before → After"` proofs. | Grading your own work in the same long thread; giving effort points. |
| **Bug or flaw found** | Determine if one-off or systemic; sweep every sibling occurrence across the project from the same root cause, then re-verify the user path. | Patching one symptom while leaving identical flaws next door. |
| **Before reporting done** | Silently verify 4 items: ① really works end-to-end (otherwise call it WIP), ② synced to authoritative branch/docs, ③ sibling issues cleared, ④ new taste rule saved to `./taste-log.md`. | Calling a script or passing unit test "shipped"; forcing the user to nag. |
