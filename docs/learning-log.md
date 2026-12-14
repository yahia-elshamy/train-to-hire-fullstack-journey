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