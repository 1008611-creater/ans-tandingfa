# Changelog

All notable changes to **ANS 探顶法 (ANS PeakFirst)** are documented here.

## [3.3.0] — 2026-12-06
### Changed
- **8-Medium Curated Exhibition Visual Identity**: Broke free from single-template uniformity by curating 8 distinct art & photography mediums across the repository: Turrell × Barragán terracotta & cobalt skyspace heroes (`hero-banner.jpg` / `.en.jpg`), Irving Penn-style conceptual still-life contrast (`stilllife-contrast.jpg`), 4-color Risograph Bauhaus 4-stage print (`bauhaus-4stage.jpg`), museum paper-sculpture clean-room diorama (`papersculpture-cleanroom.jpg`), Edward Hopper split-room blind-audit cinema still (`hopper-blind-audit.jpg`), Hasselblad macro ceramic `X B Y` hardware sculpture (`shortcut-xby.jpg`), Japanese washi & 24k gold-leaf taste-log strata (`washi-gold-strata.jpg`), and emerald marble & liquid-chrome OpenGraph card (`og-preview.png` < 1 MB), paired with expandable 3C Swiss-grid precision data charts.

## [3.2.2] — 2026-12-06
### Changed
- **Complete Editorial Visual Overhaul**: Replaced all legacy dark-mode box SVGs with an adult museum-grade visual identity pairing sunlit travertine architectural photography (`assets/hero-banner.jpg`, `assets/hero-banner.en.jpg`, `assets/og-preview.png`, `docs/og-preview.png`) with Josef Müller-Brockmann Swiss International Typographic posters on warm rag paper (`assets/peakfirst-flow.png`, `assets/peakfirst-flow.en.png`, `assets/before-after.png`, `assets/before-after.en.png`, plus redesigned Swiss geometric `assets/logo.svg`).
- **CI Asset Integrity Upgrade**: Updated `.github/workflows/ci.yml` to validate JPEG/PNG binary headers, OG preview parity between `assets/` and `docs/`, and SVG XML integrity.

## [3.2.1] — 2026-12-05
### Added
- Native Claude Code plugin marketplace manifests (`.claude-plugin/plugin.json` & `.claude-plugin/marketplace.json`) enabling direct `/plugin marketplace add 1008611-creater/ans-tandingfa`.
- Native Cursor drop-in rule (`.cursor/rules/ans-peakfirst.mdc`) and compact `~1 KB` always-on snippet (`prompts/always-on-snippet.md`).
- Zero-clone remote pipe installation for both `curl ... | bash` (macOS/Linux) and `irm ... | iex` (Windows PowerShell).
- Cross-OS GitHub Actions CI (`.github/workflows/ci.yml`) verifying `install.sh` on Ubuntu, `install.ps1` (including Junction-safe uninstall) on real Windows PowerShell, SVG XML validity, JSON schema integrity, `SKILL.md` size limits, and relative Markdown links.
- Bespoke before/after visual comparison SVGs (`assets/before-after.svg`, `assets/before-after.en.svg`), 1280×640 Social Preview OG card (`assets/og-preview.png`), and zero-dependency interactive GitHub Pages showcase (`docs/index.html`).

## [3.2.0] — 2026-12-04
### Changed
- **Positive Pure Rewrite**: Removed all stacked negative bans (`严禁/不准`) and the overly rigid `≤ 45 chars/line` cap that triggered cryptic telegram-style output.
- **Split-Pane Layout**: Separated every response into an upper `~500-char` plain conversational decision brief and a lower divider-separated zone carrying 3 copy-ready code-block prompts.
- **Hardened Execution Loop**: Added buyer-taste lock before external benchmarking, fresh-directory clean-room rewrite after 2 dissatisfied rounds, mandatory independent zero-history blind audit with 3 `"Before → After"` proofs, 48-hour anti-overpolishing nudge on Direction 3, and 1-line `./taste-log.md` compounding.
- **Cross-Platform Safe Installers**: Hardened `install.sh` and `install.ps1` with safe copy defaults, ReparsePoint-safe Windows Junction removal, auto-detection of installed tool directories, and `~/.agents/skills` support.
