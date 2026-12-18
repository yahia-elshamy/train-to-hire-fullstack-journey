# Architecture and Planning Notes
**Project:** Nimbus Diagnostics Dashboard Containerization
**Assignee:** [Junior DevOps Engineer]
**Mentor:** Priya Sharma, Senior DevOps Engineer, NimbusDeploy

---

## 1. Pseudocode Plan for Dockerfile

> **Instructions:** Before writing any Dockerfile code, write a step-by-step human-readable plan (pseudocode) detailing the exact instructions needed to set up the Node.js application environment. Keep in mind the requirement to run `npm install` before copying the rest of the files to ensure efficient image caching.

1. **Select Base Image:** Start from the lightweight official `node:18-alpine` image to ensure a consistent Node.js 18 runtime with a minimal footprint.
2. **Set Working Directory:** Define `/app` as the working directory inside the container where all application files and commands will execute.
3. **Copy Dependency Manifests:** Copy `app/package.json` (and `package-lock.json` if present) into the container's working directory *before* copying the rest of the source code.
4. **Install Dependencies:** Run `npm install` to download and install required Node.js packages. Doing this before copying application code enables Docker layer caching so dependencies are not reinstalled on every code edit.
5. **Copy Application Code:** Copy the remaining files from `app/` (such as `server.js` and `public/index.html`) into `/app`.
6. **Expose Application Port:** Declare port `3000` to document that the Node.js diagnostic server listens on this port inside the container.
7. **Define Startup Command:** Set the default runtime command to `node server.js` so the dashboard starts automatically when the container launches.



## 2. Containerization vs Bare Metal Hypervisor

> **Instructions:** Write a short summary (3-4 sentences) explaining the benefits of containerizing this dashboard app versus running it on our old traditional bare metal hypervisor. How will this solve the "it works on my machine" issues the internal support team is facing?

Containerizing the Nimbus Diagnostics Dashboard eliminates environment inconsistencies across developer machines by packaging the application and its exact dependencies into a single standardized unit. Unlike traditional bare-metal hypervisors that virtualize hardware and require a full guest operating system for every virtual machine, Docker containers share the host OS kernel and isolate only the application process—resulting in faster startup times, significantly lower memory and CPU overhead, and higher deployment density. Behind the scenes, the Docker daemon (`dockerd`) does the heavy lifting by listening to Docker CLI requests, building images, and managing the lifecycle, networking, and isolation of container objects. Finally, Docker Hub acts as the central cloud registry where `dockerd` automatically pulls official base images (like `node:18-alpine`) during the build process, streamlining reproducible builds for future CI/CD pipelines.



## 3. The Heavy Lifting of the Docker Daemon

> **Instructions:** Provide a brief explanation of how the Docker daemon (`dockerd`) functions as the core engine doing the heavy lifting to build, run, and manage container objects on the host machine.

The Docker daemon (`dockerd`) is the persistent background service running on the host machine that acts as the core engine of Docker. When we run commands through the Docker CLI (such as `docker build` or `docker run`), `dockerd` listens for these API requests and handles the heavy lifting behind the scenes—downloading base images, building image layers from our `Dockerfile`, managing container lifecycles (creating, starting, stopping, and removing containers), and handling networking, port binding, and process isolation using the host OS kernel.



## 4. Using Docker Hub

> **Instructions:** Briefly explain how Docker Hub fits into the image retrieval process when we pull our base `node:18-alpine` image to build our containers.

Docker Hub is the central cloud-based container registry where official and community-maintained images are stored and distributed. When our `Dockerfile` specifies `FROM node:18-alpine` and that image is not already cached locally, the Docker daemon (`dockerd`) automatically connects to Docker Hub over the internet, pulls the official `node:18-alpine` image layers down to the host machine, and caches them locally so we can reliably build our application container on top of it.