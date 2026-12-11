# Task 01: Draft an IT Onboarding Email for WSL and Linux Essentials

## Overview
This task focuses on drafting a clear, beginner-friendly IT onboarding guide for new boot camp trainees transitioning from graphical operating systems to a Linux command-line environment using Windows Subsystem for Linux (WSL). The deliverables cover WSL setup, file system navigation, hidden configuration files, built-in documentation tools, and Linux file system security best practices.

## Objectives
- Provide a 3-step command-line checklist for enabling and launching WSL on Windows.
- Explain basic directory navigation and how to reveal hidden dotfiles using `ls -a`.
- Clarify the difference between quick syntax checks (`--help`) and comprehensive manuals (`man`).
- Demonstrate how to read directory and file permissions (`r`, `w`, `x`) using `ls -l`.
- Establish a clear security guideline requiring sensitive data to remain isolated within `/home` rather than the root (`/`) directory.

## Technologies & Concepts
- **Environment:** Windows Subsystem for Linux (WSL), Bash
- **Utilities:** GNU Core Utilities (`ls`, `pwd`, `man`, `--help`)
- **Documentation:** Markdown
- **Core Concepts:** Linux File System Hierarchy (`/` vs. `/home`), Hidden Dotfiles, Unix File Permissions (`rwx`), Privilege Separation & Data Isolation

## Deliverables & Project Structure
```text
foundations/linux/task-01-wsl-linux-onboarding/
├── README.md                      # Task overview and documentation
├── wsl_onboarding_guide.md        # Main onboarding email guide (WSL setup, ls -a, --help/man)
└── security_best_practices.md     # File permissions (ls -l) and /home isolation policy
```

## Key Learnings
- **Structured Technical Onboarding:** Translating foundational CLI concepts (root vs. home directories, forward slashes, and hidden dotfiles) into accessible documentation for engineers accustomed to GUIs.
- **Permission Auditing with `ls -l`:** Interpreting the 10-character Unix permission string across file types, owners, groups, and others (`rwx`).
- **Workspace Isolation:** Enforcing strict separation between user workspaces (`/home`) and system-critical directories (`/`) to maintain both security and environment stability.