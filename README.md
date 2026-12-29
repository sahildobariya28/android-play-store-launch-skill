<p align="center">
  <img src="assets/logo.svg" alt="Android Play Store Launch Skill logo" width="160">
</p>

<h1 align="center">Android Play Store Launch Skill</h1>

<p align="center">
  <strong>An agent skill that helps AI coding assistants ship production Android &amp; Kotlin Multiplatform apps to Google Play — without the usual rejection, signing, and release-day surprises.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <img src="https://img.shields.io/badge/platform-Android%20%7C%20KMP%20%7C%20CMP-3DDC84.svg" alt="Android, KMP, CMP">
  <img src="https://img.shields.io/badge/skill-Agent%20Skills%20standard-7C4DFF.svg" alt="Agent Skills standard">
  <a href="https://github.com/sahildobariya28/android-play-store-launch-skill/stargazers"><img src="https://img.shields.io/github/stars/sahildobariya28/android-play-store-launch-skill?style=social" alt="GitHub stars"></a>
</p>

---

Most AI-generated Android code works on an emulator. Very little of it survives
Google Play review, a closed-testing track, a Data safety form, and a real
release build.

This skill closes that gap. It teaches your AI coding assistant the full
shipping workflow an indie Android / KMP developer actually follows:

<p align="center">
  <img src="assets/workflow.svg" alt="Workflow: 1 Build (release AAB, R8, versioning), 2 Sign (upload key, Play App Signing), 3 Test (internal, closed, production), 4 List (store listing, screenshots, ASO), 5 Comply (Data safety, privacy, policy), 6 Release (staged rollout, release notes), 7 Monitor (crashes, ANRs, reviews)" width="100%">
</p>

## ✨ What it covers

<p align="center">
  <img src="assets/what-it-covers.svg" alt="What the skill teaches your agent: app readiness, signing, testing tracks, store listing, policy and compliance, backend pairing, release ops, and rejection fixes" width="100%">
</p>

Built for **Android, Kotlin Multiplatform (KMP), and Compose Multiplatform
(CMP)** projects, with backend notes for **Ktor** and **Spring Boot**.

## 📦 Installation

This repo follows the open **Agent Skills** format (`SKILL.md` + references),
so it works with Claude Code, Codex, Cursor, Gemini CLI, Copilot, and other
skill-aware agents. **One command installs it everywhere:**

<p align="center">
  <img src="assets/install.svg" alt="Install in one command for every coding agent: npx skills add sahildobariya28/android-play-store-launch-skill --skill android-play-store-launch -g -y — works with Claude Code, Codex, Cursor, Gemini CLI, Copilot and more" width="100%">
</p>

### ⚡ One command (recommended)

```bash
npx skills add sahildobariya28/android-play-store-launch-skill --skill android-play-store-launch -g -y
```

That's it. The [`skills` CLI](https://github.com/vercel-labs/skills) detects
your coding agents and installs the skill into the right folder for each one
(Claude Code, Codex, Cursor, and more), globally for every project (`-g`).
Requires Node.js 22.20+.

Variants:

```bash
# Current project only (drop -g)
npx skills add sahildobariya28/android-play-store-launch-skill --skill android-play-store-launch -y

# One specific agent
npx skills add sahildobariya28/android-play-store-launch-skill --skill android-play-store-launch -g -y -a claude-code
```

Update later with `npx skills update`, remove with
`npx skills remove android-play-store-launch -g`.

### 🐚 No Node? One-command script

macOS / Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/sahildobariya28/android-play-store-launch-skill/main/scripts/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/sahildobariya28/android-play-store-launch-skill/main/scripts/install.ps1 | iex
```

Both scripts copy the skill into `~/.agents/skills/` (Codex, Cursor, Gemini
CLI, Copilot…) and `~/.claude/skills/` (Claude Code). Re-running updates it.
Options: `--agent claude|codex|cursor|all`, `--project` for project-level
install — see [`scripts/install.sh`](scripts/install.sh).

### Manual install

Copy [`skills/android-play-store-launch/`](skills/android-play-store-launch/)
into `~/.claude/skills/` (Claude Code) or `~/.agents/skills/` (Codex, Cursor,
and most other agents), then restart your agent.

## 💬 Example prompts

Once installed, just ask naturally:

```text
Audit my KMP app for Play Store readiness and give me a fix list, worst first.
```

```text
My closed testing track is done. Walk me through applying for production access.
```

```text
Write my Play Store listing: title, short description and full description.
My app is a habit tracker for students.
```

```text
Google rejected my app for the Data safety section. Help me fix the declaration.
```

```text
Prepare a staged rollout plan and release notes for version 1.4.0.
```

```text
Roast my Play Store listing like a brutally honest ASO expert, then fix it.
```

```text
Bhai, mera app reject ho gaya hai. Simple Hinglish mein batao galti kya
hai aur fix kya karna hai — Play Console mein kahan click karna hai wo bhi.
```

More worked examples — panic mode, tester recruitment, screenshot planning,
the 3-prompt launch chain: [`examples/prompts.md`](examples/prompts.md)

## 🗂️ Repository structure

```text
.
├── skills/
│   └── android-play-store-launch/
│       ├── SKILL.md                  # Main skill — workflow & rules
│       └── references/
│           ├── release-build.md      # AAB, R8, versioning, signing
│           ├── testing-tracks.md     # Internal → closed → production
│           ├── store-listing.md      # Listing copy, graphics, ASO
│           ├── policy-compliance.md  # Data safety, privacy, permissions
│           ├── backend-readiness.md  # Ktor / Spring Boot production checks
│           └── troubleshooting.md    # Rejections & common failures
├── scripts/
│   ├── install.sh                    # One-command installer (macOS/Linux)
│   └── install.ps1                   # One-command installer (Windows)
├── examples/
│   └── prompts.md                    # Copy-paste prompts
├── templates/
│   ├── launch-checklist.md           # One-page pre-launch checklist
│   └── privacy-policy-outline.md     # Privacy policy structure
├── CONTRIBUTING.md
├── CHANGELOG.md
└── LICENSE
```

## ✅ Pre-launch checklist (preview)

- [ ] Release AAB builds clean, R8 enabled, no debug flags
- [ ] `versionCode` increased, target SDK meets current Play requirement
- [ ] Upload key backed up, Play App Signing enrolled
- [ ] Privacy policy URL live and reachable
- [ ] Data safety form matches actual SDKs and data collection
- [ ] Closed testing completed (if required for your account)
- [ ] Store listing, screenshots and feature graphic uploaded
- [ ] Crash reporting on, staged rollout planned

Full version: [`templates/launch-checklist.md`](templates/launch-checklist.md)

## 🛣️ Roadmap

- [ ] Play Console API / fastlane automation recipes
- [ ] Screenshot generation workflow for CMP apps
- [ ] In-app purchase & subscription launch guide
- [ ] Localization checklist for store listings
- [ ] Hindi / Hinglish prompt pack for indie developers

## 🤝 Contributing

Real launch experience beats theory. If you hit a rejection, a policy trap, or
a release step this skill misses, open an issue or a PR.
See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ Support

If this skill saves your launch day, a star helps other indie developers find it.

## 📄 License

[MIT](LICENSE) © 2026 Sahil ([@sahildobariya28](https://github.com/sahildobariya28))

> Google Play, Android, and Kotlin are trademarks of their respective owners.
> This is an independent community project, not affiliated with Google or JetBrains.
> Always verify policy details against the current
> [Google Play Developer Policy](https://play.google.com/about/developer-content-policy/).
