# Concept Summary & Workflow Plan: Dot Bookstore Lead Capture

**Project:** Dot Bookstore - Book Club Waitlist  
**Team:** Discoverability Team, LitSphere  
**Prepared For:** Priya Patel (Product Manager), Marketing Director  
**Prepared By:** Yahia Ahmed Elshamy, Junior Backend Developer  
**Date:** 2026-12-31

---

## 1. Limitations of Current Static Site

Think of the current **Dot Bookstore** landing page (`dot_bookstore_landing.html`) like a printed poster hanging outside a physical bookstore. Visitors can read about the global book club, browse feature cards, and see the waitlist section—but there is no staff member behind a counter to accept a sign-up card.

In the current HTML file, the waitlist area is not even a functional form yet: it uses a `<div class="fake-form-container">` with `readonly` inputs (`Your Name`, `Email Address`) and a `disabled` button (`Sign Up for Early Access`). Even if we replaced those elements with a standard `<form>`, a purely static website still cannot capture, process, or save user email addresses because:

- **No Server-Side Execution:** Static hosting only serves pre-existing files; no backend code runs to receive or validate submissions.
- **No Persistent Storage:** There is no database or file-append mechanism attached to the page, so submitted data cannot be stored across sessions.

## 2. GET vs POST Requests

Using a postal delivery analogy:

- **HTTP `GET`** is like sending an **open postcard**. Parameters are appended to the URL query string (e.g., `?email=user@example.com`), making them visible in browser history, bookmarks, and server access logs, and subject to URL length limits.
- **HTTP `POST`** is like sending a **sealed envelope**. Data is transmitted inside the HTTP request body rather than the URL.

For submitting the Dot Bookstore waitlist form, we **must use `HTTP POST`** because email addresses are personal data that should not leak into URLs or logs, and submitting a waitlist entry creates new server-side state rather than merely retrieving a page.

## 3. Google Forms vs Custom Backend

**Option A: Embedded Google Form**

- **Pros:** Fast to launch with zero backend maintenance; built-in response collection and spam protection.
- **Cons:** Visual mismatch with Dot Bookstore's styling; less control over custom validation, UX states, and direct ownership of the ingestion pipeline.

**Option B: Custom Backend Script**

- **Pros:** Full control over branding, validation rules, error handling, and CSV/database storage; clean path to future APIs and automation.
- **Cons:** Requires writing, hosting, and securing a backend endpoint (HTTPS, sanitization, rate limiting).

**Evaluation & Recommendation:**  
For LitSphere's immediate marketing campaign, a **Custom Backend Script** (starting with an append-only CSV workflow) is recommended once ready, as it preserves Dot Bookstore's visual identity and data ownership. If marketing needs zero-day collection before deployment is approved, an embedded form can serve only as a temporary stopgap.

## 4. Proposed Lead Capture Workflow

**Step-by-Step Data Flow:**

1. **Client (Browser):** Convert the `readonly`/`disabled` placeholder inputs in `dot_bookstore_landing.html` into an active form, run client-side validation on `name` and `email`, and serialize the payload.
2. **Network (Request):** Send an `HTTP POST` request over HTTPS to the backend endpoint (e.g., `/api/waitlist`) with the payload in the request body.
3. **Server (Processing):** Parse and re-validate the request body, sanitize fields (including CSV formula-injection guards), attach a UTC timestamp, and normalize `opt_in_status`.
4. **Storage (CSV):** Open `waitlist_leads.csv` in append mode (creating the header row only if the file does not exist) and append the new record without overwriting prior leads.

_Example CSV Structure:_

```csv
timestamp,email_address,opt_in_status
2026-12-31T12:17:00Z,reader@example.com,subscribed
```

## 5. Data Validation Plan

- **Rule 1:** Require a non-empty email containing `@` and a valid domain structure before submission.
- **Rule 2:** Require a non-empty name (at least 2 trimmed characters) and explicit opt-in confirmation before sending the `POST` request.
