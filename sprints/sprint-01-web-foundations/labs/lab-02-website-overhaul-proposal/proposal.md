# Dot Bookstore: Website Overhaul Proposal
Author: Yahia Ahmed Mohamed · Group <n> · January 1, 2027

## 1. Today’s site
The current `dot-bookstore-page` is a static landing page deployed on GitHub Pages. It presents the bookstore's introduction and basic content, but it lacks dynamic search, ordering, and customer notification capabilities. From the Lighthouse audit, three key areas to address are:
- **Missing favicon (404 console error):** The browser requests `/dot-bookstore-page/favicon.ico` and receives a 404 response, lowering the Best Practices score.
- **External render-blocking stylesheet:** `style.css` is small and loaded externally, introducing a minor dependency chain on initial load.
- **Short cache TTL & missing security headers:** GitHub Pages provides limited control over HTTP cache lifetimes and security headers (`CSP`, `HSTS`, `COOP`, `XFO`).

## 2. Lighthouse audit
![Lighthouse scores](images/lighthouse-before.png)

| Category | Score | Top Finding | Fix |
| :--- | :---: | :--- | :--- |
| **Performance** | 100 | Render-blocking `style.css` request creates a minor critical path delay | Inline critical CSS or keep minimal and verify with Lighthouse |
| **Accessibility** | 100 | No major accessibility violations detected on mobile | Maintain semantic HTML, contrast ratios, and `alt` attributes as new features are added |
| **Best Practices** | 96 | Console error: 404 Not Found for `/dot-bookstore-page/favicon.ico` | Add a real `favicon.ico` file or an inline SVG `<link rel="icon">` in `<head>` |
| **SEO** | 100 | No critical SEO errors detected on current page | Add/maintain clear `<title>`, `<meta name="description">`, and Open Graph tags for future pages |

## 3. Goals
1. **Performance:** Maintain a **90+ Performance score on Mobile** with Largest Contentful Paint (**LCP**) under **2.5 s** even after adding the book catalogue.
2. **Reliability & Best Practices:** Reach **100 on Best Practices** by eliminating all 404 console errors (including `favicon.ico`) and serving all assets over HTTPS.
3. **Accessibility & SEO:** Keep **Accessibility at 95+** and **SEO at 95+** by enforcing accessible color contrast, image `alt` text, and complete meta descriptions across every page.

## 4. Proposed site
- **About & Landing Pages (Static):** Remain static HTML/CSS hosted on GitHub Pages or a CDN because their content rarely changes, making them fast, secure, and inexpensive to serve.
- **Searchable Book Catalogue (Full-Stack):** Needs a front end connected to a REST API and database so inventory stays up to date and customers can search/filter without manual HTML edits.
- **“Notify me” Form (Full-Stack):** Requires a backend `POST` endpoint and persistent storage (database) to validate and save customer email requests safely.

## 5. Tools
- **Front End:** HTML5, CSS3, and modern JavaScript (or React as the app grows).
- **Back End / API:** Node.js & Express.js REST API for catalogue search and “Notify me” submissions.
- **Database:** MongoDB or PostgreSQL to store book records and notification subscriptions.
- **Hosting & Workflow:** GitHub Pages (for static pages/prototypes), cloud hosting for the API/DB, and Git/GitHub for version control and PR reviews.

## 6. Plan
- **Phase 1 — Static Foundation & Audit Fixes:** Fix the `favicon.ico` 404 error, refine mobile layout, add meta descriptions, and ship the updated static landing and About pages.
- **Phase 2 — Backend API & Database:** Build the database schema for books and notifications, expose `GET /books` (search/filter) and `POST /notify`, and validate inputs.
- **Phase 3 — Integration & Launch:** Connect the front end to the live API, run a full Lighthouse Mobile audit on all pages, configure HTTPS/security headers, and deploy.

## 7. How we work
All changes are developed on dedicated feature or documentation branches created from `main` (e.g., `docs/overhaul-proposal`, `feat/notify-form`). When work is ready, the developer opens a **Pull Request (PR)** targeting `main`. A lab partner or teammate reviews the diff, leaves inline comments, and requests changes if needed. Only after fixes are pushed and the PR is approved does the reviewer or repository maintainer merge it into `main`.

## 8. Risks
1. **Slow mobile performance after adding book cover images:** Mitigate by compressing images (WebP/AVIF), specifying dimensions, and lazy-loading off-screen covers.
2. **Invalid or spam submissions on the “Notify me” form:** Mitigate with both client-side and server-side validation, rate limiting, and proper input sanitization.

## Part A answers
**1. Static site vs. full-stack web app:**
A static site (HTML and CSS on GitHub Pages) serves pre-built files quickly and cheaply, making it the best fit for Dot Bookstore’s **About page** since that information rarely changes. However, the **book catalogue** and the **“Notify me” form** require a full-stack web app (a front end, an API, and a database). A dynamic API and database let the owner update book availability without editing HTML by hand and allow customers to search titles in real time. They are also necessary for the “Notify me” form because a static site cannot securely process or persist user submissions.

**2. Three most important Lighthouse problems on the old site:**
The most critical issue is **Performance 38 (LCP 7.8 s due to a 2.4 MB hero photo)**, which hurts mobile visitors on slow connections by making the page feel broken and causing them to leave; I would fix it by compressing and resizing the hero image (e.g., WebP) and preloading it. The second issue is **Accessibility 72 (light grey text on white and book covers missing `alt` text)**, which hurts visually impaired users and screen-reader users who cannot read the content or understand the images; I would fix it by increasing color contrast to WCAG AA standards and adding descriptive `alt` text to every cover. The third issue is **Best Practices 75 (loading over `http://`)**, which puts all visitors at risk of insecure connections and interception; I would fix it by enforcing HTTPS (`https://`) across the entire site and redirecting HTTP traffic.

**3. Build order and Git/GitHub workflow:**
The team should build the **static foundation and performance/accessibility fixes first** so the site is immediately fast, secure, and usable on mobile. Second, they should build the **searchable catalogue API and database** because the core business value depends on accurate, up-to-date inventory. Third, they should add the **“Notify me” form** once the catalogue data model is in place so notifications can link directly to specific books. To collaborate without losing each other’s work, developers should pull the latest `main` branch, create separate feature branches for each task, commit small focused changes, and open pull requests so teammates can review and test code before merging back into `main`.