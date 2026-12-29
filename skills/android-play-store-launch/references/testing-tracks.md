# Testing tracks

![Testing tracks in order: internal (up to 100 testers), closed (invited testers), open (anyone with the link), production (everyone, staged rollout 10% to 100%)](../../../assets/testing-tracks.svg)

Play Console tracks, in the order most apps should use them:

| Track | Audience | Purpose |
|---|---|---|
| Internal testing | Up to 100 testers, fast availability | Smoke-test the exact release bundle |
| Closed testing | Invited testers (email lists / Google Groups) | Real feedback; required before production for many new personal accounts |
| Open testing | Anyone with the link | Public beta, store listing visible |
| Production | Everyone | Public release, staged rollout supported |

## Closed testing & production access

New personal developer accounts typically must run a closed test with a
minimum number of opted-in testers for a minimum continuous period before
applying for production access. **Verify the current numbers in Play Console**
— Google has changed them before.

To pass smoothly:

- Recruit testers who will actually open the app (friends, community, fellow
  indie developers) — inactive testers hurt the application
- Ship at least one update during the test based on feedback, and keep notes
  of what testers reported and what you changed
- In the production-access application, answer specifically: who tested, what
  feedback came in, what you fixed, and who the app is for. Vague answers are
  a common reason for being sent back to testing

## Staged rollout

- Start production at a small percentage (e.g. 10–20%)
- Agree halt criteria before starting: crash-free rate drop, ANR spike, or
  reviews reporting a broken core flow
- Increase in steps, watching Android vitals at each step
- Halting stops new users receiving the update; it does not uninstall it —
  a fix still needs a new `versionCode`

## Tester communication

- Give testers one clear feedback channel (form, email, or group)
- Tell them what to test in each build; "test everything" tests nothing
- Thank testers publicly (with permission) at launch — they are your first
  reviewers and community
