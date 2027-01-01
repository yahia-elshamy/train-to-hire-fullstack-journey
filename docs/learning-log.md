### Foundations: Git
- **Completed:** [Task 01: Propose a Modern Distributed Git Workflow](../foundations/git/task-01-distributed-git-workflow/)
- **Key Takeaway:** Articulated the architectural benefits of distributed version control over legacy centralized systems and documented a clean `main`/`develop` staged release strategy using `git pull --rebase` to maintain a linear commit history.

### Foundations: Linux
- **Completed:** [Task 01: WSL & Linux Essentials Onboarding Guide](../foundations/linux/task-01-wsl-linux-onboarding/)
- **Key Takeaway:** Documented a beginner-friendly WSL setup checklist, hidden file inspection (`ls -a`), CLI documentation workflows (`--help` vs. `man`), and Unix permission auditing (`ls -l`) with `/home` data isolation guidelines.

### Foundations: Linux (Task 02)
- **Completed:** [Task 02: ML Data Preprocessing Log Cleanup Pipeline](../foundations/linux/task-02-ml-log-preprocessing-pipeline/)
- **Key Takeaway:** Built a zero-overhead POSIX shell one-liner (`cat | grep -i | uniq | tr`) to filter, deduplicate, and flatten raw server logs into a single comma-separated stream for ML ingestion, and documented the workflow via `nano`.

### Foundations: SQL (Task 01)
- **Completed:** [Task 01: Executive Sales Report — Multi-Table Joins & Data Quality](../foundations/sql/task-01-executive-sales-report/)
- **Key Takeaway:** Built a multi-table PostgreSQL aggregation query (`INNER JOIN`, `SUM`, `GROUP BY`, `HAVING`) to report high-value Tech sales and used a `LEFT JOIN` anti-join (`WHERE C.id IS NULL`) to uncover 3 orphan orders ($950.00 in unattributed revenue) hidden by standard inner joins.

### Foundations: Docker (Task 01)
- **Completed:** [Task 01: Containerize the Nimbus Diagnostics Dashboard](../foundations/docker/task-01-nimbus-diagnostics-dashboard/)
- **Key Takeaway:** Containerized a Node.js diagnostic dashboard using `node:18-alpine` with optimized layer caching, tagged the image as `nimbus-diagnostics:v1`, and ran it in detached mode with port mapping (`3000:3000`) while documenting the role of `dockerd` and Docker Hub.

### Foundations: GenAI (Task 01)
- **Completed:** [Task 01: Multi-Lingual Chatbot Strategy and Gemini API Prototype](../foundations/genai/task-01-multilingual-chatbot-strategy-prototype/)
- **Key Takeaway:** Drafted an executive memo justifying generative AI for multi-lingual support, scoped BLEU for translation alongside HITL/A-B testing for open-ended chat, and built a Python prototype with negative prompting and `try-except` handling.

### Sprint 01 — Web Foundations (Task 01)
- **Completed:** [Designing a Custom Lead Capture Workflow for Dot Bookstore](../sprints/sprint-01-web-foundations/tasks/task-01-dot-bookstore-lead-capture/)
- **Key Takeaway:** Mapped out how a static site transitions to a lead-capture workflow by documenting HTTP `POST` request semantics, client-side validation rules, and a CSV append-only storage design on the server.

### Sprint 01 — Web Foundations (Lab 01)
- **Completed:** [Lab 01: Dot Bookstore Lead Capture in Postman](../sprints/sprint-01-web-foundations/labs/lab-01-dot-bookstore-postman/)
- **Key Takeaway:** Mapped the out-of-stock lead-capture workflow and verified 8 ordered HTTP requests against `httpbin.org` in Postman using environment variables, `Bearer` auth checks, a `No Auth -> 401` negative test, and 15/15 passing post-response assertions (keeping `sales_token` cleared before export/commit).

### Sprint 01 — Web Foundations (Lab 02)
- **Completed:** [Lab 02: Dot Bookstore Page & Overhaul Proposal](../sprints/sprint-01-web-foundations/labs/lab-02-dot-bookstore-page/)
- **Key Takeaway:** Verified the live GitHub Pages deployment, captured before/after Lighthouse Mobile audits, and completed the proposal workflow through a reviewed and merged pull request.

### Sprint 01 — Web Foundations (Task 02)
- **Completed:** [Task 02: Nature's Pantry Website Overhaul Proposal](../sprints/sprint-01-web-foundations/tasks/task-02-natures-pantry-overhaul-proposal/)
- **Key Takeaway:** Drafted a 4-part executive email proposal explaining static vs. dynamic sites, front-end/back-end separation of concerns, W3C standards, migrating off Shared Hosting, UI/UX redesign elements, SEO/SERP/SMO differences, and Figma user piloting—paired with an analogy-based client terminology summary.