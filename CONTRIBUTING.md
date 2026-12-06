# Contributing to ANS PeakFirst (ANS 探顶法)

Thank you for helping improve **ANS PeakFirst**! We keep this repository ultra-lean, evidence-backed, and free of filler.

## High-Value Contributions
1. **Anonymized Before/After Field Logs**: Real examples showing how locking buyer taste, clean-room rewrites, or zero-history blind audits measurably improved an AI deliverable (never include private client names, secrets, or proprietary assets).
2. **Host Packaging & Installer Fixes**: Improvements for Claude Code, Antigravity, Codex CLI, Cursor, or other Agent Skills hosts.
3. **Translations & Documentation Clarity**: Clearer plain-language phrasing (we favor crisp positive standards over stacks of negative bans).

## Local Pre-PR Checklist
Run these checks before opening a Pull Request:
- `skills/ans-peakfirst/SKILL.md` stays `≤ 6,144 B` and its YAML `description` stays `≤ 300 B`.
- All visual assets (`assets/*.jpg`, `assets/*.png`, `assets/logo.svg`) render cleanly without overlapping text, contrast loss, or orphan wraps.
- `bash -n install.sh` passes, and `install.sh` / `install.ps1` changes pass isolated `$HOME` copy, link, and uninstall tests without touching source repo files.
- Zero personal paths, private tokens, or confidential client info anywhere in the diff.
