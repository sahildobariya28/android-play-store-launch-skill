# Changelog

All notable changes to this skill are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- One-command install: `npx skills add sahildobariya28/android-play-store-launch-skill --skill android-play-store-launch -g -y`
  installs into Claude Code, Codex, Cursor, and other detected agents
- `scripts/install.sh` and `scripts/install.ps1` one-command installers for
  users without Node.js, with `--agent` and `--project` options
- README installation section rewritten around the single command
- Visual README: workflow diagram, coverage cards, and one-command install
  graphic (`assets/workflow.svg`, `assets/what-it-covers.svg`,
  `assets/install.svg`), plus a testing-tracks diagram in the reference guide
- Project logo (`assets/logo.svg`): play button with orbit ring and approval
  check, shown at the top of the README

## [1.0.0] - 2026-12-29

### Added

- Initial release of the Android Play Store Launch skill
- Main `SKILL.md` workflow: audit → build → sign → test → list → comply →
  release → monitor
- References: release build, testing tracks, store listing, policy
  compliance, backend readiness (Ktor / Spring Boot), troubleshooting
- Example prompts, pre-launch checklist, privacy policy outline
- README with installation for Claude Code, Codex, and other agents
