# Example prompts

Copy, paste, and adapt. The skill triggers automatically in skill-aware
agents; in other agents, attach `SKILL.md` first.

## Launch audit

```text
Audit this project for Google Play launch readiness. Check the release build
config, signing, permissions, target SDK, and backend URLs. Report blockers
first, then should-fix, then nice-to-have, with exact file paths.
```

## First release, step by step

```text
This is my first Play Store release. I have a KMP app and a Ktor backend.
Walk me through it one stage at a time: release bundle, signing, internal
testing, closed testing, listing, declarations, production rollout.
Stop after each stage and wait for my confirmation.
```

## Store listing

```text
Write my Play Store listing. App: [one-line description]. Audience: [who].
Main benefit: [benefit]. Give me 3 title options (30 chars), a short
description (80 chars), and a full description with a feature list.
No keyword stuffing, no unverifiable claims.
```

## Rejection fix

```text
Google rejected my app. Here is the exact rejection email: [paste].
Tell me which declaration or behaviour it points at, what to change in the
app and in Play Console, and draft the note I should send with resubmission.
```

## Data safety

```text
Here are the SDKs in my app: [list]. Help me fill the Data safety form:
for each data type, whether it is collected/shared, purpose, optional or
required, encrypted in transit, and deletable. Flag anything my privacy
policy must also mention.
```

## Rollout plan

```text
Version [x.y.z] fixes [changes] and adds [feature]. Plan a staged rollout:
percentages, how long at each step, what metrics to watch, halt criteria,
and user-facing release notes under 500 characters.
```
