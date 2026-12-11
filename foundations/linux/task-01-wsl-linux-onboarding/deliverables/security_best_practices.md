# File System Security & Best Practices Guide

**To:** Incoming Boot Camp Trainees  
**From:** Infrastructure Engineering Team  

---

As you begin working with connected infrastructure and IoT environments at AuraCore Technologies, maintaining strict file system security is essential. Because Linux is an **open source** multi-user operating system built on Unix principles, it enforces granular ownership and access permissions on every file and directory.

This guide explains how to inspect directory permissions from the **command line interface** and why isolating your work inside your home directory is mandatory.

---

## 1. Understanding Directory & File Permissions (`ls -l`)

In a graphical environment, you right-click a folder to check its security properties. In Linux, you use the `ls` command with the `-l` (long listing format) flag to inspect detailed metadata, ownership, and permissions:

```bash
ls -l
```

Running `ls -l` produces output structured like this:

```text
drwxr-xr-x 2 trainee trainee 4096 Sep 10 09:30 iot_projects
-rw-r--r-- 1 trainee trainee 1024 Sep 10 09:32 device_config.json
```

### How to Read the 10-Character Permission String

Look at the 10 characters on the far left of each line (e.g., `drwxr-xr-x`). They break down into four distinct parts:

* **Character 1 — File Type:**
  * `d` indicates a **directory** (folder).
  * `-` indicates a **regular file**.
* **Characters 2–4 — Owner Permissions (`rwx`):**
  Defines what the file or directory owner (`trainee`) can do:
  * `r` (**Read**): View file contents or list directory contents.
  * `w` (**Write**): Modify file contents or create/delete files inside the directory.
  * `x` (**Execute**): Run a file as a program/script, or enter (`cd` into) a directory.
* **Characters 5–7 — Group Permissions (`r-x`):**
  Defines what members of the assigned user group can do. Here, group members can read (`r`) and enter/execute (`x`), while `-` indicates write permission is denied.
* **Characters 8–10 — Others Permissions (`r-x`):**
  Defines what all other users on the system can do. Again, they have read and execute rights, but cannot modify or delete anything.

---

## 2. Security Guideline: Keep Sensitive Data in Your `/home` Directory

In Linux, the entire file system begins at the **root** directory, denoted by a single forward **slash** (`/`). Directly beneath `/` sit critical system directories such as `/bin`, `/etc`, and `/var`. Your personal user workspace is located at `/home/<your_username>` (often abbreviated as `~`).

### Mandatory Storage Policy

> **Guideline:** You must store all sensitive data, credentials, datasets, and boot camp projects strictly inside your personal `/home` directory (`/home/<your_username>`), and **never** inside the **root** directory (`/`) or system-level directories.

### Why This Rule Is Critical

1. **Data Isolation & Access Control:**
   Your `/home` directory is owned exclusively by your user account and configured with protective permissions by default. Storing sensitive files outside `/home` risks exposing confidential project files or API keys to unintended system processes or other users.
2. **System Stability & Integrity:**
   The **root** directory (`/`) and its system subdirectories house core operating system binaries and configuration files required for Linux to boot and function. Creating, modifying, or deleting files outside `/home` can corrupt your WSL installation and break your development environment.
3. **Privilege Separation:**
   Standard user accounts do not—and should not—have write permissions to `/`. Attempting to work directly in `/` forces unnecessary administrative escalation (`sudo`), bypassing Linux's built-in safety guardrails against accidental system-wide damage.

---

## Summary Checklist

* Always verify you are inside `/home/<your_username>` using `pwd` before creating new projects.
* Use `ls -l` regularly to audit read (`r`), write (`w`), and execute (`x`) rights on sensitive directories.
* Keep system directories under `/` untouched unless performing documented administrative maintenance.