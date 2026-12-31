# Lab 01: Dot Bookstore Lead Capture in Postman

## Overview
This lab maps the **Dot Bookstore** out-of-stock "Notify me" lead-capture workflow and verifies every HTTP step in **Postman** against `httpbin.org` using environment variables and automated post-response tests.

## Objectives
- Choose appropriate HTTP methods (`GET`, `POST`, `PATCH`, `DELETE`), expected success status codes (`200`, `201`, `204`), and understand idempotency.
- Identify security and privacy issues in submitting personal data via unencrypted HTTP `GET` query strings.
- Design a complete client-server request flow map covering valid submissions, missing-email errors (`400`), and unauthorized access (`401`).
- Build and execute a variable-driven Postman Collection with passing `pm.test` assertions in the Collection Runner.

## Technologies & Concepts
- **Tools:** Postman, Browser DevTools, Wireshark (troubleshooting plan), Markdown
- **Mock API:** `httpbin.org` (`/html`, `/anything`, `/bearer`)
- **Core Concepts:** HTTP Semantics, Idempotency, Bearer Authentication, Environment Variables, Post-Response Test Scripts

## Deliverables & Project Structure
```text
sprints/sprint-01-web-foundations/labs/lab-01-dot-bookstore-postman/
├── README.md
├── Dot-Bookstore-Lead-Capture.postman_collection.json
└── Dot-Bookstore-Lead-Capture.postman_environment.json
```

* **`Dot-Bookstore-Lead-Capture.postman_collection.json`** — 8 ordered requests with `pm.test` assertions covering page load, lead submission, missing-email case, Bearer auth check, refused `No Auth` (`401`), viewing leads, `PATCH` status update, and `DELETE` unsubscribe.
* **`Dot-Bookstore-Lead-Capture.postman_environment.json`** — Environment variables (`sales_token` kept empty for security; no secrets committed).
* **Platform Submission (not committed):** `lead-capture-yahia-elshamy.zip` containing `answers.pdf` (Part A, flow map, diagram, and Runner screenshot) plus both exported JSON files.

## How to Run
1. Import both JSON files into **Postman** and select the `Dot Bookstore - Lead Capture` environment.
2. Temporarily enter a dummy value (e.g., `demo-sales-token`) in `sales_token` and save the environment.
3. Open the **Collection Runner** and run the collection (all **15 tests** pass with `0 errors`).
4. Clear the `sales_token` value before exporting or committing any changes.

## Key Learnings
- Never send personal data in `GET` URL query strings over unencrypted `http://`; use `POST` over `https://` with a JSON body.
- `POST` is not idempotent for creating records, whereas `GET`, explicit-state `PATCH`, and `DELETE` are idempotent.
- Negative tests (such as `No Auth` expecting `401`) verify that protected sales endpoints reject unauthenticated requests.