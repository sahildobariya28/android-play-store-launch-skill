# Troubleshooting rejections & failures

Start from the exact rejection email: policy name, and whether it points at
the app binary, the listing, or a declaration. Fix the root cause, then
resubmit with a note explaining what changed.

| Symptom | Likely cause | Fix |
|---|---|---|
| Data safety rejection | Declared data ≠ SDK/app behaviour | Audit every SDK, align form + privacy policy + app |
| Privacy policy rejection | URL dead, behind login, or missing required points | Public page, named entity, contact, deletion process |
| Permission declaration rejected | Use case not permitted or not core | Remove permission or redesign feature; never cloak usage |
| "App not functional" / broken experience | Reviewer hit login wall, crash, or empty state | Provide test credentials in review notes; seed demo content |
| Target SDK rejection | `targetSdk` below current requirement | Raise target SDK, test behaviour changes, resubmit |
| Signing/upload error | Wrong upload key or debug-signed bundle | Sign with the registered upload key; reset via Play support if lost |
| Version code error | `versionCode` not greater than previous upload | Bump and rebuild — every upload consumes its code |
| Closed testing / production access denied | Too few active testers, vague application | Recruit active testers, ship feedback-driven updates, answer specifically |
| Account deletion rejection | No in-app deletion or web URL | Add both; deletion must remove personal data |
| Metadata rejection | Keyword stuffing, competitor names, misleading claims | Rewrite title/description/graphics to describe the real app |

## Rules for resubmission

- One clear fix per rejection reason; note it in the release/review notes
- Do not resubmit the identical bundle hoping for a different reviewer
- Do not create a second developer account to escape a strike — that risks
  permanent termination of all accounts
- Appeal only with evidence the policy was misapplied; otherwise fix and move on
