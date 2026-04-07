# Content Waterfall Automation

This repository houses the infrastructure and automation blueprints to build the Content Waterfall.

## Prerequisites
- A Ubuntu Linux Server (32GB+ RAM recommended for Metabase + Kasm + Video Processing).
- Docker and Docker Compose installed.
- A registered domain name to map services through Nginx Proxy Manager.

## Quick Start (Deploying on the Server)

### 1. Core Infrastructure
Start by booting up Portainer, Nginx Proxy Manager, and Watchtower:
```bash
cd docker/core-infrastructure
docker compose up -d
```
*Access Nginx Proxy Manager on port 81 and map your domains.*

### 2. Automation Engine (n8n & FFmpeg)
Boot up n8n. Because we need FFmpeg for stitching, this stack will build a custom Docker image automatically:
```bash
cd docker/automation
docker compose up -d --build
```
*Access n8n on port 5678.*

### 3. Security & Marketing Tools
Boot the rest of the applications from their respective folders:
```bash
cd docker/security-and-browser && docker compose up -d
cd ../marketing-ops && docker compose up -d
```

## n8n Imporation

In the `automations/n8n/` folder, you will find JSON files for your three master workflows:
1. `01_folder_creation_and_video.json` -> Handles Riverside triggers and FFmpeg.
2. `02_ai_content_generation.json` -> Interfaces with Vertex AI (Gemini) for blog posts and LinkedIn hooks.
3. `03_upload_and_notify.json` -> Triggers YouTube upload on `/04_Final_Approved/` folder drops.

To import: Open n8n -> Workflows -> Import from File -> Select JSON.

---

### Client Brief Reference
*Original requirements:*
> To ensure the "Content Waterfall" is organized correctly for my VA and Editor, please follow this specific folder and branding logic for the build-out on the new CX53 instance:
> 1. Automated Folder Architecture (Google Drive & Backblaze)
> 2. Branding & Video Stitching (The "FFmpeg" Logic)
> 3. AI Content Logic (Gemini 3 Integration)
> 4. The "Editor Approval" Trigger
> 5. Full-Stack Installation (All-in-One Hit)
