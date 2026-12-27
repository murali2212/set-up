---
name: github-repos
description: "All GitHub repositories Murali works with: locations, remotes, and graphify status"
metadata:
  type: project
  node_type: memory
---

## GitHub Repositories

### 1. Reanderly — Cloud Streaming App (cura-app repository)
- **Local (working):** `C:\Users\crnsh\cura-app` (symlink target of `C:\murali projects\cura-app`)
- **Monorepo remote:** `https://github.com/murali2212/cura-app.git` (branch: main)
- **Workspace remote:** Also tracked in `C:\murali projects\workspace\projects\cura-app` pointing to `https://github.com/murali2212/workspace.git`
- **Graphify:** Built at `cura-app/graphify-out/` — 484 nodes, 1172 edges, 34 communities (commit `d2287034`)
- **Stack:** npm workspaces → `services/api` (Express/TS/tsx) + `apps/desktop` (Vite/React/Electron)

### 2. kairo-ai — Voice-First Windows Assistant
- **Local:** `C:\murali projects\kairo-ai` (branch: `develop`)
- **Remote:** `https://github.com/murali2212/kairo-ai.git`
- **Workspace remote:** Also tracked in `C:\murali projects\workspace\projects\kairo-ai` pointing to `https://github.com/murali2212/workspace.git`
- **Graphify:** Built at `kairo-ai/graphify-out/` — 41,487 nodes, 103,196 edges, 1,202 communities (commit `5986155a`)
- **Stack:** Rust crates + Python + Tauri frontend
- **Key config:** `~/.kairo/config.toml` (vLLM gateway at `http://127.0.0.1:31415/v1`), `~/.kairo/rules.toml` (owner rules), `~/.kairo/reflex.json` (learned replays)

### 3. workspace — Meta Project / Brain
- **Local:** `C:\murali projects\workspace`
- **Remote:** `https://github.com/murali2212/workspace.git` (private)
- **Contains:** Brain rules, skills, workflows, scripts, project templates
- **Graphify:** Built at `workspace/graphify-out/` — 38 nodes, 38 edges, 10 communities
- **Projects folder:** Links to cura-app and kairo-ai as subprojects

### 4. Cloned Third-Party Repos (in `C:\Users\crnsh\`)
| Repo | Remote | Purpose |
|------|--------|---------|
| agent-reach | `https://github.com/Panniantong/agent-reach.git` | Agent framework |
| browser-use | `https://github.com/browser-use/browser-use.git` | CDP browser automation |
| freellmapi | `https://github.com/tashfeenahmed/freellmapi` | Free LLM API gateway (used by Kairo) |
| graphify | `https://github.com/Graphify-Labs/graphify.git` | Knowledge graph builder |
| listen-skill | `https://github.com/psabbagh/listen-skill.git` | Audio/podcast learning skill |
| watch-skill | `https://github.com/psabbagh/watch-skill.git` | Video learning skill |

### 5. Other
- `ansel` — Empty directory, not a git repo

---

**Why:** Central reference so I don't need to rediscover remotes and locations each session.
**How to apply:** Use `graphify update .` in any project after code changes. For cura-app, use `npm.cmd` not `npm.ps1`. For kairo, use `.venv\Scripts\python.exe -m pytest` (not `uv run`).