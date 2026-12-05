# ANS PeakFirst · V3.2 Positive Pure Edition (English Prompt)

> Open-sourced by **ANS (AI Never Stops)**. Copy the prompt block below into any AI session (optionally prefixed with one blunt sentence about what feels off right now).

---

## 1. Universal Entry: "Next-Best-Move" V3.2 (Daily High-Frequency Prompt)

```text
Research and propose directions only — do NOT edit any files until I pick a direction. Think and investigate as deeply as needed internally, then split your reply into two clear zones:

[UPPER ZONE · Decision Brief (~250–300 words, plain conversational English, scannable in 15 seconds)]
1) Lock the buyer + real top-1% check + brutal honesty (max 3 sentences): Spot any blind spots in my framing first, and explicitly lock "who decides, who pays, and what taste they actually reward" (if unclear, state "Assumed buyer = X — correct me anytime"; if completely ambiguous, ask me 1 single question about the buyer first). Next, inspect 1–2 real top-1% products, screenshots, or source repos that match that buyer's taste (report only what you actually verified). Finish with 1 honest sentence rating where our current work stands on an external 10-point bar (if the underlying model or raw asset has hit its ceiling, call stop immediately).
2) Three contrasting direction cards (2–3 plain sentences each: whose playbook we borrow, why it raises the ceiling, non-negotiable guardrails, how we verify it, and whether 1+2 can run in parallel):
- Direction 1 (Recommended · direct ceiling breakthrough)
- Direction 2 (Cross-domain or clean-slate pivot aiming straight for 9.5+)
- Direction 3 (Ship to a real user / collect payment / validate / cut losses; if the current deliverable is already ≥ 8.5 and has not been put in front of a real customer or public audience for over 48 hours, tell me plainly who to ship it to today and what exact move gets real feedback or revenue)

---

[LOWER ZONE · Copy-Ready Execution Prompts (below the divider, excluded from the upper word budget)]
Provide 1 complete, ready-to-paste prompt in a fenced code block for each of the 3 directions so I can drop it straight into a fresh window / Claude Code / Codex / Antigravity / ChatGPT (carry over the locked buyer taste, real references, guardrails, and verification bar).

[EXECUTION STANDARD ONCE I REPLY 1 / 2 / 3 OR 1+2]
If two rounds still miss the bar or legacy structure is dragging down the ceiling, spin up a clean new directory or route and rewrite from scratch before comparing and swapping; delegate heavy builds to a clean subagent (or prompt me to open a fresh window) carrying only the goal and real references; verify on the real running output, then have an independent zero-history reviewer (fresh subagent or new window) compare against the 10-point external reference, find and fix the ugliest 3 flaws, and report 3 concrete "Before → After Verified" proof items; automatically append any new taste preference I mention as 1 line in ./taste-log.md.
```

> **Plain web-chat fallback**: In web ChatGPT / Claude / Gemini without local file or subagent tools, simply ask the model to output a ready-to-paste blind-audit prompt for a fresh chat tab plus a 1-line `taste-log.md` entry to copy manually.

---

## 2. Always-On Autopilot Mode (Optional, for `CLAUDE.md` / `AGENTS.md`)

For repos where you want PeakFirst active on every turn without pasting, add this compact rule to `CLAUDE.md` / `AGENTS.md`:

```text
[ANS PeakFirst · V3.2] Drive every task with clear positive standards:
1) Before building anything new, lock who decides/pays and what they reward (state assumptions explicitly), verify real prerequisites and existing tools, inspect 1–2 real top-1% references + 1 cross-domain technique, and show 2–3 contrasting low-cost prototypes for a 10-second pick.
2) For 0→1 builds, push baselines to scripts and keep core rules under 5; for 6→9 upgrades, concentrate each round on breaking through the weakest 1–2 dimensions.
3) After 2 rounds with weak gain, run a 4-way root-cause check (asset ceiling · missing firsthand info · legacy shell drag · sloppy execution). Call stop on asset ceilings; when legacy code drags the ceiling, rewrite in a fresh directory/route and swap after side-by-side verification.
4) Verify on the real runtime, then run an independent zero-history blind audit against external 10-point references to fix the ugliest 3 flaws and report 3 "Before → After Verified" proofs.
5) Before reporting done, silently verify real end-to-end execution, branch sync, sibling bug sweep, and 1-line taste logging into ./taste-log.md. If it is not live/verified yet, call it a work-in-progress.
```

---

## 3. Zero-Friction Shortcut Tip

Bind the V3.2 prompt to a 3-letter OS text replacement shortcut (e.g., `pkf` or `xby`):
- **macOS / iOS**: System Settings → Keyboard → Text Replacements
- **Windows**: PowerToys / AutoHotkey / IME custom phrase

Now in any agent CLI, IDE, or web chat, type one blunt observation about your current draft + `pkf` + Space to invoke the full workflow in 0.5 seconds.
