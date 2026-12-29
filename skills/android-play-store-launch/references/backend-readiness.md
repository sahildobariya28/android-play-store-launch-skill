# Backend readiness (Ktor / Spring Boot)

A Play launch fails quietly when the backend is not production-ready. Check
these before rollout, whichever framework you use.

## Transport & auth

- HTTPS everywhere with a valid certificate; no cleartext exceptions
- Short-lived access tokens + refresh flow; the app handles `401` by
  refreshing once, then sending the user to login — never crash-looping
- Passwords hashed with a modern algorithm (bcrypt/argon2), never stored raw
- Secrets in environment/secret manager, never in the repo or the app binary
  (anything in the APK/AAB is extractable)

## API behaviour the app depends on

- Consistent error shape the app can display: `{ "code": ..., "message": ... }`
- Pagination on list endpoints; no unbounded responses
- Rate limiting on auth and write endpoints
- Idempotency or duplicate protection on payment/order creation
- API versioning (`/api/v1/...`) so old app versions keep working after you
  change the backend — users update slowly

## Data & compliance

- Account deletion endpoint that actually deletes/anonymizes personal data
- Data export if your privacy policy promises it
- Backups tested by restoring once, not just scheduled
- Logs free of passwords, tokens, and full personal data

## Operations

- Health endpoint + uptime monitoring with alerts to a channel you read
- Database migrations versioned (Flyway/Liquibase or equivalent)
- Staging environment separate from production, with its own database
- A rollback plan: previous deploy artifact kept and restorable
- Load sanity: what happens if the launch post works and traffic spikes 50×?
