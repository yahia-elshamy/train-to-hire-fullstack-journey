# Task 01: Containerize the Nimbus Diagnostics Dashboard

## Overview
This task containerizes the internal **Nimbus Diagnostics Dashboard** (a Node.js diagnostic web application) using **Docker** and **Docker CLI**. The goal is to eliminate local environment inconsistencies across developer machines and testing servers by packaging the application and its runtime dependencies into a single, reproducible container image.

## Objectives
- Plan the containerization workflow using human-readable pseudocode in `architecture_notes.md`.
- Summarize the architectural benefits of containers over traditional bare-metal hypervisors, including the roles of `dockerd` and Docker Hub.
- Write an optimized `Dockerfile` based on `node:18-alpine` that leverages Docker layer caching by installing dependencies before copying application source code.
- Build and tag the image as `nimbus-diagnostics:v1` using the Docker CLI.
- Run the container named `diag-dashboard` in detached mode (`-d`) with port mapping (`-p 3000:3000`).

## Technologies & Concepts
- **Containerization:** Docker, Docker Engine (`dockerd`), Docker Hub
- **CLI Tools:** Docker CLI, Linux CLI
- **Base Image:** `node:18-alpine`
- **Core Concepts:** Dockerfile Layer Caching, Port Mapping, Detached Mode, Containers vs. Hypervisors

## Project Structure
- `app/` — Node.js diagnostic dashboard source code (`package.json`, `server.js`, `public/index.html`)
- `Dockerfile` — Container build instructions using `node:18-alpine`
- `commands.txt` — Exact Docker CLI commands used to build the image and run the container
- `architecture_notes.md` — Pseudocode plan and containerization architecture summary
- `README.md` — Task documentation

## How to Run
1. Build the Docker image from the project root:
   docker build -t nimbus-diagnostics:v1 .

2. Run the container in detached mode with port 3000 bound to the host:
   docker run -d -p 3000:3000 --name diag-dashboard nimbus-diagnostics:v1

3. Access the dashboard in your browser at `http://localhost:3000`.

## Key Learnings
- **Layer Caching Optimization:** Copying `package.json` and running `npm install` before copying the rest of the application files prevents unnecessary dependency reinstalls during code changes.
- **Alpine Base Images:** Using `node:18-alpine` keeps the container image lightweight and faster to build and distribute.
- **Port Binding & Detached Execution:** `EXPOSE 3000` documents the container port, while `-p 3000:3000` publishes it to the host and `-d` runs the container in the background without blocking the terminal.