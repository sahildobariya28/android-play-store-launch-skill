# Pre-launch checklist

Copy this into your project and tick items off per release.

## Build

- [ ] Release `.aab` built from a clean checkout / CI
- [ ] R8 minify + shrink resources on; release build tested on a real device
- [ ] `versionCode` increased, `versionName` set
- [ ] `targetSdk` meets current Play requirement
- [ ] Production API URLs; no debug logging of sensitive data
- [ ] R8 mapping file uploaded for readable crash reports

## Signing

- [ ] Play App Signing enrolled
- [ ] Upload key backed up in two places; passwords in a password manager
- [ ] No keystore or secrets committed to git

## Testing

- [ ] Internal track smoke test passed on the exact release bundle
- [ ] Closed testing requirement met (if applicable to your account)
- [ ] Tester feedback addressed; production-access answers drafted

## Listing

- [ ] Title ≤ 30 chars, short description ≤ 80 chars, full description done
- [ ] Icon 512×512, feature graphic 1024×500, screenshots of real UI
- [ ] No keyword stuffing, competitor names, or unverifiable claims
- [ ] Support email and website (if any) correct

## Compliance

- [ ] Privacy policy URL live, public, matches Data safety form
- [ ] Data safety form audited against every SDK in the app
- [ ] Permissions minimal; sensitive-permission declarations filed
- [ ] Target audience, content rating, ads declaration completed
- [ ] Account deletion in-app + web URL (if app has accounts)
- [ ] Test credentials provided in review notes (if login required)

## Release

- [ ] Release notes written for users
- [ ] Staged rollout percentages and halt criteria agreed
- [ ] Crash/ANR monitoring and alerts on
- [ ] Backend production-ready: HTTPS, backups, rate limits, health checks
- [ ] First-week plan: watch vitals + reviews daily, reply, hotfix path ready
