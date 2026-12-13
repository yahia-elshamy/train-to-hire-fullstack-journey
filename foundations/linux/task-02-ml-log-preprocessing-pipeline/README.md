# Task 02: ML Data Preprocessing Log Cleanup Pipeline

## Overview
This task focuses on building a single-line POSIX shell pipeline (`one-liner`) on a headless Linux environment to sanitize raw server logs (`raw_logs.csv`) for an Intrusion Detection Machine Learning model, accompanied by an MLOps proposal email documenting the transformation stages.

## Objectives
- Process raw log data without GUI tools, heavy IDEs, or intermediate temporary files.
- Extract all error-level records regardless of letter casing (`ERROR` / `error`).
- Eliminate consecutive duplicate log entries to reduce dataset noise.
- Flatten multi-line records into a single comma-separated string suitable for downstream ingestion.
- Document the pipeline architecture in a structured technical email edited via `nano`.

## Technologies & Concepts
- **Environment:** Linux Terminal / Bash Shell (Debian-based / Kali Linux / WSL)
- **Text Editor:** GNU `nano`
- **Core Utilities:** `cat`, `grep`, `uniq`, `tr`
- **Shell Operators:** Standard I/O Pipes (`|`), Output Redirection (`>`)

## Implementation Details

### Pipeline One-Liner
```bash
cat raw_logs.csv | grep -i "ERROR" | uniq | tr '\n' ',' > output/cleaned_logs.csv
```

### Transformation Stages
1. **`cat raw_logs.csv`**: Streams the raw log file to standard output (`stdout`).
2. **`grep -i "ERROR"`**: Filters the stream case-insensitively to retain only error records (`ERROR` and `error`).
3. **`uniq`**: Removes consecutive duplicate error rows (e.g., repeated SSH brute-force entries within the same timestamp).
4. **`tr '\n' ','`**: Replaces newline characters with commas to produce a single continuous line.
5. **`> output/cleaned_logs.csv`**: Redirects the final `stdout` stream into the target output file.

## Project Structure
```text
foundations/linux/task-02-ml-log-preprocessing-pipeline/
├── README.md                         # Task documentation
├── output/
│   ├── cleaned_logs.csv              # Sanitized single-line comma-separated error logs
│   └── pipeline_proposal.txt         # Completed MLOps proposal email drafted in nano
└── screenshots/
    └── pipeline-execution.png        # Terminal execution and output verification log
```

## How to Run
From the project directory containing `raw_logs.csv`:
```bash
mkdir -p output
cat raw_logs.csv | grep -i "ERROR" | uniq | tr '\n' ',' > output/cleaned_logs.csv
cat output/cleaned_logs.csv && echo ""
```

## Screenshots
![Pipeline Execution](./screenshots/pipeline-execution.png)

## Key Learnings
- **Stream Processing Efficiency:** Chaining lightweight POSIX utilities with pipes (`|`) processes text in memory streams without disk I/O overhead from temporary files.
- **Case-Insensitive Filtering:** Real-world logs often contain inconsistent casing (`ERROR` vs. `error`), making `grep -i` essential to prevent silent data loss.
- **Adjacency Behavior of `uniq`:** Understanding that `uniq` only deduplicates consecutive identical lines, preserving distinct timestamps while collapsing burst duplicates.