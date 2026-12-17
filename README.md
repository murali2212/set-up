# Kairo Workspace Setup & Environment Guide

This repository contains the configuration, rules, and scripts required to replicate the Kairo AI / Cura-app development environment on a new machine.

## 1. Environment Requirements
- **OS:** Windows 10/11
- **Tools:**
  - `git` (with `gh` CLI authenticated)
  - `uv` (for package/Python management)
  - Python 3.13 (installed at `%LOCALAPPDATA%\Programs\Python\Python313`)
  - FFmpeg (for voice/audio tasks)

## 2. Directory Structure
```text
C:\murali projects\
├── workspace/      # Meta project (Rules, Skills, Workflows)
├── cura-app/       # Finance app (Express + Vite/Electron)
└── kairo-ai/       # Voice assistant (Rust/Python/Tauri)
```

## 3. Global Configuration (Copy to new machine)
1. **Claude Settings:**
   - Copy `dot-claude-free/` → `C:\Users\<user>\.claude-free\`
   - This includes:
     - `CLAUDE.md` — Global instructions for AI agents
     - `skills/` — Installed skills (graphify, browser-use, listen, scrapling, watch)
     - `memory/` — Persistent project memory (`MEMORY.md`, `kairo-project.md`, `github-repos.md`, etc.)

2. **Kairo Local Config:**
   - Copy `dot-kairo/` → `C:\Users\<user>\.kairo\`
   - Contains: `config.toml`, `rules.toml`, `reflex.json`, `ui_token`

## 4. Initialization (The "Claude" way)
When setting up a new machine:
1. Clone this repository.
2. Clone the core projects: `cura-app`, `kairo-ai`, and `workspace`.
3. Restore the `.claude-free` and `.kairo` directories from this repo:
   ```bash
   # Windows PowerShell
   Copy-Item ".\dot-claude-free" "$env:USERPROFILE\.claude-free" -Recurse -Force
   Copy-Item ".\dot-kairo" "$env:USERPROFILE\.kairo" -Recurse -Force
   ```
4. Open the root project folder and run `claude` (or the desktop app) to restore the AI context.

## 5. Maintenance
- Any update to `CLAUDE.md` (global or project-specific) or `rules.toml` must be committed here immediately.
- Use `git push` to keep this setup synced across devices.

## 6. Key Project Memories (Auto-loaded)
- `kairo-project.md` — Voice assistant setup, vLLM gateway, Windows quirks
- `github-repos.md` — All repos, remotes, graphify status
- `cura-ibee.md` — Cura app GPU/client state

## 7. Installed Skills
- `graphify` — Knowledge graph builder (trigger: `/graphify`)
- `browser-use` — CDP browser automation
- `listen` — Audio/podcast learning
- `scrapling` — Stealth web scraping
- `watch` — Video learning

## 8. Quick Commands Reference
```bash
# Build knowledge graph for a project
graphify <path>

# Query existing graph
graphify query "<question>"

# Update graph after code changes (no API cost)
graphify update .

# Run cura-app
cd cura-app && npm.cmd run desktop

# Run kairo tests
cd "C:/murali projects/kairo-ai" && .venv\Scripts\python.exe -m pytest
```
---
🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>