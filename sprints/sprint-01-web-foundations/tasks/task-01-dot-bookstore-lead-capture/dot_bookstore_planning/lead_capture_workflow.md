# Lead Capture Workflow: Dot Bookstore

```text
[CLIENT: Browser (dot_bookstore_landing.html)]
  |  1. Replace readonly/disabled .fake-form-container with an active form
  |     (Full Name, Email Address, Opt-In)
  |  2. Client-side validation:
  |     - Non-empty name (>= 2 chars)
  |     - Email contains '@' and valid domain
  v
[NETWORK: HTTPS Request]
  |  3. POST /api/waitlist
  |     Headers: Content-Type: application/json
  |     Body: { "name": "...", "email": "...", "opt_in": true }
  v
[SERVER: Backend Endpoint]
  |  4. Re-validate payload & sanitize against CSV formula injection
  |  5. Generate ISO-8601 UTC timestamp & map opt_in_status
  v
[STORAGE: CSV File (Append-Only)]
  |  6. Append row to waitlist_leads.csv (never overwrite existing rows)
  |     timestamp,email_address,opt_in_status
  v
[CLIENT: Browser]
  |  7. Receive 201 Created -> show confirmation & clear inputs
```
