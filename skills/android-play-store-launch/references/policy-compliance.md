# Policy & compliance

The golden rule: **the app, the privacy policy, and every Play Console
declaration must tell the same story.** Most rejections are mismatches, not
malice.

## Data safety form

- List every data type collected or shared, including via third-party SDKs
  (analytics, ads, crash reporting, auth)
- "Collected" includes data sent off-device even if you never look at it
- For each type: purpose, whether it is optional, whether it is encrypted in
  transit, and whether users can request deletion
- Re-check the form whenever an SDK is added or updated

## Privacy policy

- Live, public URL (not a PDF, not behind login)
- Names the developer/entity, data collected, purposes, third parties,
  retention, deletion process, and a contact email
- Matches the Data safety form exactly
- See `templates/privacy-policy-outline.md` in this repo for structure
  (an outline, not legal advice)

## Permissions

- Request the minimum; prefer photo picker over broad storage access,
  approximate over precise location, and in-context requests over launch-time
- Sensitive permissions (SMS, call log, background location, accessibility,
  `QUERY_ALL_PACKAGES`, etc.) need a permitted use case and a declaration —
  expect extra review and a possible demo-video request
- Remove permissions that libraries merge in but your app does not use
  (`tools:node="remove"` in the manifest)

## Accounts & deletion

- If users can create an account, they must be able to delete it in-app
- Provide a web deletion-request URL in Play Console as required
- Deletion must remove personal data, not just disable login

## Other declarations

- Target audience & content rating questionnaire — answer for the actual app
- Ads declaration must match whether the app shows ads
- Government/finance/health apps have extra verification — start early
- Families policy applies if children are in the target audience; ads SDKs
  must be certified for it
