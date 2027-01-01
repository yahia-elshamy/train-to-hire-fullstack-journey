# Dot Bookstore Page — Lighthouse Audit & Optimization

## Overview
Lighthouse performance, accessibility, best practices, and SEO audit for the live `dot-bookstore-page` deployment, capturing baseline metrics (`lighthouse-before.png`) before applying targeted fixes.

## Baseline Findings (Before)
- **Console Error:** Missing `favicon.ico` (`404` on `/favicon.ico`), impacting Best Practices.
- **SEO:** Missing `<meta name="description">` tag.
- **Rendering / Speed Index:** Review `style.css` and `<h1>` render timing across Incognito runs to confirm whether `Speed Index` is affected by simulation/throttling or render-blocking CSS.

## Changes Applied
- Added icon link / `favicon.ico` reference in `<head>`.
- Added a concise `<meta name="description">` tag in `<head>`.
- Re-tested in Chrome Incognito (Mobile) after GitHub Pages deployment to capture `images/lighthouse-after.png`.

## Screenshots
- Before: `images/lighthouse-before.png`
- After: `images/lighthouse-after.png`

## Comparison (Before vs. After)
| Category / Metric | Before | After |
| :--- | :---: | :---: |
| Performance | 90 | 100 |
| Accessibility | 100 | 100 |
| Best Practices | 96 | 96 |
| SEO | 90 | 100 |