<p align="right">
  <a href="./README.md">简体中文</a> · <strong>English</strong>
</p>

<p align="center">
  <img src="./assets/hero-banner.en.jpg" width="100%" alt="ANS PeakFirst — One Positive Prompt Workflow to Break LLMs Out of 60-Point Regression-to-the-Mean">
</p>

# ANS PeakFirst (V3.2)

<p align="left">
  <a href="https://github.com/1008611-creater/ans-tandingfa/actions/workflows/ci.yml"><img src="https://github.com/1008611-creater/ans-tandingfa/actions/workflows/ci.yml/badge.svg" alt="Verify CI"></a>
  <a href="https://1008611-creater.github.io/ans-tandingfa/"><img src="https://img.shields.io/badge/Live%20Playground-1--Click%20Copy-FF5722" alt="Live Playground"></a>
  <a href="./skills/ans-peakfirst/SKILL.md"><img src="https://img.shields.io/badge/SKILL.md-%E2%89%A4%206%20KB-15803D" alt="Skill <= 6 KB"></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-111318" alt="MIT License"></a>
</p>

**One positive prompt workflow to break LLMs out of 60-point regression-to-the-mean — up to a 9.5/10 shipping ceiling.**

Stop stuffing 20 negative `"NEVER do X"` rules into your system prompt. **ANS PeakFirst** (open-sourced by **ANS · AI Never Stops**) is a lightweight, zero-dependency prompting and agent workflow that flips LLM defaults by separating *direction picking* from *clean-room building*, grounding every task in real top-1% references, and requiring an independent zero-history blind audit before delivery. Works with Claude Code, Antigravity, OpenAI Codex CLI, Cursor, or any chat window. Free & MIT-licensed.

**Jump to:** [Live 1-Click Copy Page](https://1008611-creater.github.io/ans-tandingfa/) · [10-Sec Copy-Paste](#quick-start-1-copy-paste-v32-prompt-10-seconds) · [1-Line Zero-Clone Install](#quick-start-2-1-line-zero-clone-install-5-hosts--claude-plugin) · [Before vs After](#why-it-works-countering-5-structural-llm-weaknesses) · [Architecture](#the-4-stage-peakfirst-loop) · [37-Hour Results](#measured-37-hours-29-real-runs)

---

## Quick Start 1: Copy-Paste V3.2 Prompt (10 Seconds)

Want to try it right now with zero setup? Paste this into any agent or chat session (optionally prefixed with one blunt sentence about what feels off):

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
>
> **0.5-second trigger (29:0 field habit)**: Across 37 hours, pasting in chat beat sidebar plugins `29 : 0`. Bind the prompt above to a 3-letter OS text-replacement shortcut (`xby` or `pkf`) so it fires anywhere in 0.5 seconds. Standalone files and the compact always-on rule live in [`prompts/ans-peakfirst-v3.2.en.md`](./prompts/ans-peakfirst-v3.2.en.md) and [`prompts/ans-peakfirst-v3.2.zh.md`](./prompts/ans-peakfirst-v3.2.zh.md).

<p align="center">
  <img src="./assets/shortcut-xby.jpg" width="100%" alt="X B Y + Spacebar tactile macro module — trigger ANS PeakFirst in 0.5 seconds via OS text replacement">
  <br>
  <sub><em>Bind a 3-letter OS text replacement (<code>xby</code> / <code>pkf</code> + Space) to fire the full V3.2 standard inside any chat box in 0.5s.</em></sub>
</p>

---

## Quick Start 2: 1-Line Zero-Clone Install (5 Hosts + Claude Plugin)

Install once as a portable standard Skill (`≤ 6 KB`), then trigger with `"PeakFirst"`, `"Next best move"`, or `"下一步最优"` in Claude Code, Antigravity, Codex CLI, or Cursor.

### Option A · Native Claude Code Plugin Marketplace (Recommended)

```text
/plugin marketplace add 1008611-creater/ans-tandingfa
/plugin install ans-peakfirst@ans-tandingfa
```

### Option B · 1-Line Zero-Clone Install (macOS / Linux / Windows)

```bash
# macOS / Linux (auto-detects installed tools, safe standalone copy by default)
curl -fsSL https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.sh | bash -s -- --all
```

```powershell
# Windows PowerShell (auto-detects installed tools, safe standalone copy by default)
irm https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.ps1 | iex
```

```bash
# Or via Agent Skills CLI (Claude Code / Codex / Cursor)
npx skills add 1008611-creater/ans-tandingfa
```

### Option C · Local Clone with Custom Flags (Symlink / Dry-Run / Uninstall)

```bash
git clone https://github.com/1008611-creater/ans-tandingfa.git
cd ans-tandingfa
./install.sh --claude --agents      # Claude Code + Agent Skills (~/.agents) only
./install.sh --force-all            # Create and install to all 5 tool directories
./install.sh --all --link           # Opt into symlinks (keep this cloned folder in place)
./install.sh --all --dry-run        # Preview only, touch nothing
./install.sh --all --uninstall      # Cleanly remove (unlinks symlinks/junctions safely)
```

> **Always-on snippet & Cursor rule**: Prefer an always-on `~1 KB` block in `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`? Grab [`prompts/always-on-snippet.md`](./prompts/always-on-snippet.md). Cursor users can also drop in [`.cursor/rules/ans-peakfirst.mdc`](./.cursor/rules/ans-peakfirst.mdc). Windows PowerShell supports `-All`, `-ForceAll`, `-Claude`, `-Antigravity`, `-Codex`, `-Agents`, `-Cursor`, `-Link`, `-DryRun`, and `-Uninstall` (verified continuously on real `windows-latest` GitHub Actions CI).

### What the installer touches on your machine

Zero background daemons, zero packages, zero telemetry:
- Copies (or links with `--link`/`-Link`) `skills/ans-peakfirst/` into the detected/selected standard skill paths:
  - Claude Code: `$HOME/.claude/skills/ans-peakfirst`
  - Antigravity: `$HOME/.gemini/config/skills/ans-peakfirst`
  - Codex CLI: `$HOME/.codex/skills/ans-peakfirst`
  - Agent Skills standard: `$HOME/.agents/skills/ans-peakfirst`
  - Cursor: `$HOME/.cursor/skills/ans-peakfirst`
- Optional: copy [`examples/taste-log.example.en.md`](./examples/taste-log.example.en.md) to `./taste-log.md` in your project root to start compounding your taste rules.

---

## Why It Works: Countering 5 Structural LLM Weaknesses

<p align="center">
  <img src="./assets/stilllife-contrast.jpg" width="100%" alt="Conceptual still-life contrast: tangled crimson tape and vintage brass ticker on dark slate vs sunlit cotton card and crystal prism focusing a clean beam">
  <br>
  <sub><em>Left: 20+ negative bans &amp; rigid caps choke output into cryptic shorthand · Right: 1 clear positive standard focuses straight onto 9.5+.</em></sub>
</p>

<details>
  <summary>Expand: 37-Hour Before vs After Field Comparison Chart (Swiss Grid Edition)</summary>
  <p align="center">
    <img src="./assets/before-after.en.png" width="100%" alt="Before vs After: 20+ Negative Bans and Cryptic Telegrams vs ANS PeakFirst V3.2 Split-Pane Workflow">
  </p>
</details>

Mediocre AI output rarely comes from weak models. It comes from prompting in ways that reinforce five built-in LLM failure modes. Every clause in ANS PeakFirst directly neutralizes one of them:

| # | Structural LLM Weakness | Typical Failure Mode | ANS PeakFirst Counter-Mechanism |
|---|---|---|---|
| **1** | **Mean Gravity**<br>Models default to the statistical 60-pt average of training data | Piling on 20 negative bans pushes the model into safe, bland compliance | **Lock the decision-maker + inspect 1–2 real top-1% references** (live site, screenshot, or source repo) to reset the sampling anchor to 9.5/10 |
| **2** | **Write-First Lock-In**<br>Autoregressive tokens defend bad early scaffolding | Agent edits files immediately; you spend 10 turns patching the wrong direction | **Hard brake — research before edits**: physically separate breadth search (15-second pick across 3 contrasting directions) from depth execution |
| **3** | **Dirty Context Drag**<br>Failed history poisons attention and caps the ceiling | Patching the same failed component 4 times makes it worse, not better | **Keep always-on rules `< 6 KB` + force a fresh-directory rewrite** after 2 disappointing rounds; dispatch clean subagents with zero baggage |
| **4** | **Effort Bias ("Tests Green = Great")**<br>A model that debugged 30 rounds confuses effort with quality | Model self-grades `9.5/10` on ugly output just because lint/CI passed | **Separate builder from judge**: invoke an independent zero-history reviewer to compare side-by-side against 10-pt external references, fix the ugliest 3 flaws, and show 3 verified `Before → After` proofs |
| **5** | **Cross-Session Amnesia**<br>Your taste resets to zero every time you open a fresh thread | Repeating the same design and product corrections every single week | **1-line compounding in `./taste-log.md`**: every offhand preference is logged automatically and inherited by future windows |

---

## The 4-Stage PeakFirst Loop

<p align="center">
  <img src="./assets/bauhaus-4stage.jpg" width="100%" alt="Four-color Risograph Bauhaus print illustrating Stages 01 to 04: Brake and Benchmark, Three-Direction Fan, Clean-Room Breakout, and Optical Blind Audit">
  <br>
  <sub><em><code>01</code> Brake &amp; Benchmark · <code>02</code> 3-Direction 15s Pick · <code>03</code> Clean-Room Breakout · <code>04</code> Zero-History Optical Audit.</em></sub>
</p>

<details>
  <summary>Expand: Detailed 4-Stage Specification &amp; Outputs Chart (Swiss Grid Edition)</summary>
  <p align="center">
    <img src="./assets/peakfirst-flow.en.png" width="100%" alt="ANS PeakFirst V3.2 Four-Stage Architecture: Brake and Lock Buyer, 15-Sec Pick Split-Pane Brief, Clean-Room Build, Zero-History Blind Audit, and taste-log.md compounding">
  </p>
</details>

### Three Counter-Intuitive Execution Mechanics

<table width="100%">
  <tr>
    <td width="58%" align="center">
      <img src="./assets/papersculpture-cleanroom.jpg" width="100%" alt="Bell jar trapping taped legacy paper labyrinth vs crisp spiral origami stairs lifting a vermilion peak">
    </td>
    <td width="42%" valign="middle">
      <strong>01 · Clean-Room Rewrite</strong><br><br>
      Stop patching dead code inside a suffocating bell jar. When two rounds still miss the bar, spin up a brand-new directory, rewrite clean with only the goal and top-1% references, then compare and swap.
    </td>
  </tr>
  <tr>
    <td width="58%" align="center">
      <img src="./assets/hopper-blind-audit.jpg" width="100%" alt="Frosted glass wall dividing an amber cluttered studio from a clinical gallery inspection room with a hanging brass loupe and 3 red laser dots on the model">
    </td>
    <td width="42%" valign="middle">
      <strong>02 · Zero-History Blind Audit</strong><br><br>
      Physically separate builder from judge. After real verification, dispatch an independent zero-history reviewer to pinpoint and fix the ugliest 3 flaws against a 10-pt external reference and report 3 concrete “Before → After” proofs.
    </td>
  </tr>
  <tr>
    <td width="58%" align="center">
      <img src="./assets/washi-gold-strata.jpg" width="100%" alt="Hundreds of deckle-edged Japanese washi sheets, indigo woodblock layers, and 24k gold leaf rising into a mountain crest">
    </td>
    <td width="42%" valign="middle">
      <strong>03 · Cross-Session Taste Log</strong><br><br>
      Stop re-teaching your taste every Monday morning. Every offhand preference automatically appends 1 line to <code>./taste-log.md</code>, compounding day by day across fresh agent windows.
    </td>
  </tr>
</table>

### What an End-to-End Run Looks Like (Anonymized Example: B2B Product Website)

```text
You:   The hero still looks like a generic SaaS template. PeakFirst.
Agent: [Hard brake — 0 files edited]
       [Inspects 2 real top-1% category leader sites & source layouts]

       [UPPER ZONE · Decision Brief (~250 words)]
       1) Assumed buyer = B2B operations VP (rewards concrete proof & live demo in 30s,
          not abstract slogans). Checked two live category benchmarks. Current hero sits
          around 6.2/10 on an external bar — legacy template structure is dragging it down.
       2) 3 contrasting direction cards:
          - Direction 1 (Recommended): Replace hero fluff with an interactive 30s demo +
            verified comparison table while preserving the existing booking flow...
          - Direction 2 (Clean-slate 9.5+): Build a brand-new route from scratch with zero
            legacy CSS, compare side-by-side, then swap...
          - Direction 3 (Ship & validate): Put the interactive comparison link in front of
            3 active prospects today to measure real engagement...
       ---
       [LOWER ZONE · 3 ready-to-paste prompts in fenced code blocks]

You:   1+2
Agent: [Dispatches clean subagent on a fresh route] → [Verifies desktop + mobile live]
       → [Runs independent zero-history blind reviewer vs top-1% benchmark]
       → Fixes ugliest 3 flaws, reports 3 "Before → After Verified" proofs,
         and appends 1 new taste line to ./taste-log.md
```

---

## Measured: 37 Hours, 29 Real Runs

> **Measurement Window**: `37` continuous hours of real multi-repo production work (B2B web apps, interactive 3D scenes, industrial short-video pipelines, review decks, mobile landing pages — `29` active runs total), compared against a 7-day pre-adoption baseline (`843` user messages). All metrics come from timestamped local transcripts, with zero synthetic benchmarks.

| Metric | 7-Day Baseline | V1 (`20.5h` · `21` runs) | V3 + Rule Slimming (`16.5h` · `8` runs) | Observed Impact & V3.2 Upgrade |
|---|---|---|---|---|
| **Pre-edit brake + live benchmark lookup** | — | `21 / 21` (`100%`) | **`8 / 8` (`100%`)** | `29 / 29` zero premature edits, zero hallucinated benchmarks |
| **Decision-pane reading load (avg)** | — | `2,272` chars | **`797` chars** (median `800`) | **`-65%` reading burden**; V3.2 splits copy-ready prompts below a divider to hold the upper brief around `~250` EN words / `~500` CN chars |
| **Supervisor follow-up rate**<br>("did you finish / sync / fix siblings?") | `2.6%` (`22/843`) | `0.6%` (`1/162`) | **`0.0%` (`0/91`)** | Zero manual chasing over 16.5 hours (short window; needs 7-day confirmation) |
| **Clean subagent & zero-history audit**<br>(among `7` executed V3 builds*) | N/A | N/A | **`6/7` (`86%`) clean subagents**<br>**`4/7` (`57%`) blind audits** | **Sharpest A/B signal**: all 4 workstreams that ran zero-history blind audit jumped a full tier; a mobile landing page that skipped blind audit and patched a legacy shell was rejected twice in a row → V3.2 makes fresh-directory rewrite + 3 `Before → After` proofs mandatory |
| **Taste log compounding** | `0` / day | `0` / day | **`6+` rules / day** | Offhand feedback captured automatically into `./taste-log.md` |
| **Always-on global rule footprint** | `17.1 KB` | `17.1 KB` | **`5.9 KB`** (`-65%`) | Two-thirds reduction in always-on rule bytes (see token footnote below) |

<sub>*Denominator note: 1 of the 8 V3 runs stopped at the research stage awaiting selection, leaving `7` executed builds (`6/7` clean subagents, `4/7` blind audits). Context-token footnote: after slimming global rules from `17.1 KB` to `5.9 KB`, fresh-session initial context median dropped from `28,940` to `25,754` tokens (`-11%`), though the current post-change sample is small (`n=3`) and requires 7-day longitudinal confirmation.</sub>

> **Honest Caveats (Not Yet Verified)**
> 1. **Revenue & conversion attribution**: A 37-hour window measures **decision quality, context isolation, rework reduction, and shipping velocity** — not downstream sales conversion or retention.
> 2. **V3.2 additions**: The split-pane format (compact upper brief + lower copy-ready prompts) and the `> 48h` ship-nudge on Direction 3 were just finalized and still need a full 7-day longitudinal audit.

---

## Repository Layout

```text
ans-tandingfa/
├── README.md                        # Chinese primary showcase
├── README.en.md                     # English README (this page)
├── CHANGELOG.md                     # Release changelog
├── CONTRIBUTING.md                  # Contribution guide & pre-PR checklist
├── install.sh                       # macOS / Linux zero-clone & local installer
├── install.ps1                      # Windows PowerShell zero-clone & junction-safe installer
├── .claude-plugin/                  # Native Claude Code plugin & marketplace manifests
├── .antigravity-plugin/             # Native Antigravity plugin manifest
├── .cursor-plugin/                  # Native Cursor plugin manifest
├── .cursor/rules/ans-peakfirst.mdc  # Drop-in Cursor rule
├── .github/workflows/ci.yml         # Dual-OS (Ubuntu + Windows) verification CI
├── docs/
│   ├── index.html                   # Zero-dependency interactive showcase (GitHub Pages)
│   └── og-preview.png               # 1280×640 OpenGraph preview card
├── assets/
│   ├── hero-banner.jpg / .en.jpg    # Bilingual Turrell × Barragán architectural hero visuals
│   ├── stilllife-contrast.jpg       # Editorial still-life: negative bans vs positive clarity
│   ├── bauhaus-4stage.jpg           # 4-color Risograph Bauhaus: Stages 01–04
│   ├── papersculpture-cleanroom.jpg # Paper-sculpture diorama: clean-room rewrite
│   ├── hopper-blind-audit.jpg       # Split-room cinema still: zero-history blind audit
│   ├── shortcut-xby.jpg             # Macro industrial sculpture: xby + Space 0.5s trigger
│   ├── washi-gold-strata.jpg        # Washi & 24k gold strata: taste-log.md compounding
│   ├── peakfirst-flow.png / .en.png # Bilingual Swiss-grid 4-stage spec posters
│   ├── before-after.png / .en.png   # Bilingual Swiss-grid 37h comparison posters
│   ├── og-preview.png               # GitHub Social Preview (emerald marble & chrome · 1280×640)
│   └── logo.svg                     # Swiss geometric brand mark
├── prompts/
│   ├── ans-peakfirst-v3.2.zh.md     # Chinese standalone prompt + autopilot
│   ├── ans-peakfirst-v3.2.en.md     # English standalone prompt + autopilot
│   └── always-on-snippet.md         # ~1 KB compact always-on rule (ZH / EN)
├── skills/
│   └── ans-peakfirst/
│       └── SKILL.md                 # Portable standard Skill (≤ 6 KB)
├── examples/
│   ├── taste-log.example.md         # Chinese taste-log examples & template
│   └── taste-log.example.en.md      # English taste-log examples & template
└── LICENSE                          # MIT License
```

---

## License & Contributing

[MIT License](./LICENSE) — Copyright © 2026 **ANS (AI Never Stops)**. See [CHANGELOG.md](./CHANGELOG.md) for release history and [CONTRIBUTING.md](./CONTRIBUTING.md) to share anonymized field logs or host improvements.
