# Project Context: cura-app

**Goal:** Personal finance app with Express API + React/Electron desktop, privacy-first, integer-only money handling

**Stack:** TypeScript, Express (tsx), Vite + React + Electron, npm workspaces, Jest

**Status:** Active development — API on 127.0.0.1:8787, Vite on 5173, Electron window

## Key Decisions
- Money always integer paise (never floats)
- Cloud providers mocked behind interfaces in `services/api/src/providers/`
- Privacy: no DOB stored, under-18 blocked, consent append-only
- Red + black design (Archivo, JetBrains Mono, accent #E3262F)
- Auto-stops: ₹0, 20min idle, spending limit, 5min offline

## Next Steps
1. Continue feature development per Murali's requests
2. Graphify complete: 617 nodes, 1531 edges, 27 communities (graphify-out/)
   - God nodes: createApp(), api(), useCura(), App(), ProjectPage()
   - Run `graphify query "<question>"` for navigation

## Run / Test Commands
```bash
# Run (PowerShell blocks npm.ps1, use npm.cmd)
cd "C:\murali projects\cura-app"
npm.cmd run desktop

# Test
npm.cmd test

# Typecheck / Lint
npm.cmd run typecheck
```
