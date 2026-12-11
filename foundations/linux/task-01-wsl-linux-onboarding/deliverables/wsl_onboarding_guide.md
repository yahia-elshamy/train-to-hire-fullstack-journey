# Welcome to AuraCore Technologies: WSL & Linux Onboarding Guide

**Subject:** Action Required: Setting Up Your WSL & Linux Environment for Boot Camp  
**To:** Incoming Boot Camp Trainees  
**From:** Infrastructure Engineering Team

---

Welcome to AuraCore Technologies! We are thrilled to have you join our upcoming boot camp cohort. While your ultimate goal is to build and deploy solutions for IoT devices and connected infrastructure, we first need to establish a rock-solid foundation in our core operating system environment.

Because Linux is **open source** and directly inspired by Unix, it serves as the industry standard across our production servers and edge infrastructure. To replicate this exact server environment on your company-issued Windows laptops, we use the **Windows Subsystem for Linux (WSL)**.

If you have only ever worked with a graphical user interface (GUI), transitioning to a text-based **command line interface** might feel unfamiliar at first—and that is completely normal! This step-by-step guide will walk you through setting up WSL, navigating the file system, uncovering hidden files, and finding built-in help whenever you get stuck.

---

## 1. Setting Up Your Command Line Interface (WSL)

Before running any Linux commands, you need to enable WSL on your Windows machine. Follow this 3-step configuration checklist using the standard command line interface:

1. **Open PowerShell as Administrator:**
   Click the Windows Start menu, type `PowerShell`, right-click **Windows PowerShell**, and select **Run as administrator**.
2. **Enable and Install WSL:**
   In the administrator terminal window, run the following command to automatically enable the required Windows features and install the default Ubuntu Linux distribution:
   ```bash
   wsl --install
   ```
3. **Restart and Launch Your Linux Terminal:**
   Restart your laptop to complete the system configuration. Once logged back in, open the Start menu and launch **Ubuntu** (or open Windows Terminal and run `wsl`) to initialize your Linux environment and create your Unix username and password.

---

## 2. Navigating the File System & Finding Hidden Files

Unlike Windows, which separates drives using letters like `C:\`, Linux organizes all files and folders under a single unified tree starting at the **root** directory, represented by a forward **slash** (`/`).

When you open your WSL terminal, you start inside your personal workspace (`/home/your_username`). Use these core commands to orient yourself and inspect files:

- **Check your current location (`pwd`):**
  Prints the full path of your current working directory.
  ```bash
  pwd
  ```
- **List standard files and directories (`ls`):**
  The `ls` command displays the visible files and subdirectories in your current location.
  ```bash
  ls
  ```
- **Reveal hidden files (`ls -a`):**
  In Linux, configuration files are hidden by default and always begin with a leading dot (such as `.bashrc` or `.profile`). To display both standard and hidden files, append the `-a` (all) flag using the `ls -a` syntax:
  ```bash
  ls -a
  ```

---

## 3. Getting Help When You Are Stuck

You do not need to memorize every command or option. Linux includes powerful built-in documentation accessible directly from your terminal:

- **Quick Syntax Checks (`--help`):**
  When you already know a command name but need a fast reminder of its available flags and syntax, append `--help` to the command. The `--help` flag is used for quick syntax checks directly in your terminal output:
  ```bash
  ls --help
  ```
- **Detailed Manuals (`man`):**
  When you need in-depth explanations, usage examples, and complete technical documentation, use the `man` command (short for manual). The `man` command is used for detailed manuals and opens an interactive reference page (press `q` at any time to quit and return to your prompt):
  ```bash
  man ls
  ```

---

## Next Steps

Once you have launched WSL and practiced listing files and checking manuals, please review the accompanying `security_best_practices.md` document to learn how Linux manages file permissions and how to keep your boot camp data secure.
