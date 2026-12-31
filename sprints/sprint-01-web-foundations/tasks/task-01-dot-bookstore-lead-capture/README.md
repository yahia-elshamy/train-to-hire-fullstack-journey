# Task 01: Designing a Custom Lead Capture Workflow for Dot Bookstore

## Overview
This task focuses on designing the conceptual architecture and data workflow to enable lead capture on the **Dot Bookstore** book club waitlist landing page. Moving from a purely static informational site to a lead-capturing workflow requires understanding static limitations, HTTP request semantics, solution trade-offs, and client-server data persistence.

## Objectives
- Explain why a purely static website cannot natively collect or persist user form data.
- Compare `HTTP GET` and `HTTP POST` requests using beginner-friendly analogies and justify using `POST` for form submissions.
- Evaluate embedding a Google Form versus building a custom backend script.
- Design an annotated end-to-end client-server workflow with client-side validation rules and a server-side CSV storage plan.

## Technologies & Concepts
- **Tools:** Visual Studio Code (VS Code), Markdown
- **Web Foundations:** Static vs. Dynamic Websites, Client-Server Architecture
- **HTTP & Networking:** `GET` vs. `POST`, Request Bodies, Status Codes (`201 Created`), HTTPS
- **Data & Security:** Client-Side Validation, Server-Side Re-validation, CSV Append-Only Storage, CSV Formula Injection Prevention

## Deliverables & Project Structure
```text
sprints/sprint-01-web-foundations/tasks/task-01-dot-bookstore-lead-capture/
├── README.md
└── dot_bookstore_planning/
    ├── concept_summary.md
    └── lead_capture_workflow.md
```

- **`dot_bookstore_planning/concept_summary.md`** — Stakeholder-facing summary covering static site limitations, `GET` vs. `POST` comparison, and Google Form vs. custom backend evaluation.
- **`dot_bookstore_planning/lead_capture_workflow.md`** — Step-by-step annotated client-server diagram, validation rules, and CSV schema/storage plan.

## Key Learnings
- **HTTP Method Semantics:** Using `POST` instead of `GET` for form submissions protects personal data from appearing in URLs and server access logs.
- **Defense in Depth:** Client-side validation improves user experience, while server-side validation and storing data files outside the public web root protect system integrity and privacy.
- **Pragmatic Architecture:** Starting with a clean, append-only CSV schema allows rapid delivery for marketing teams while maintaining a straightforward upgrade path to a database.