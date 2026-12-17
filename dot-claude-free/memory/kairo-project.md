---
name: kairo-project
description: "Kairo voice-first Windows assistant project: location, setup state, how to run commands on this machine"
metadata:
  node_type: memory
  type: project
  originSessionId: 233ea1ea-47e2-47b7-9a83-201227639592
  modified: 2026-12-06T15:34:14.006Z
---

Kairo is Murali's voice-first "Jarvis" assistant for Windows (repo github.com/murali2212/kairo-ai, branch `develop`). Cloned at `C:\murali projects\kairo-ai`.

Setup done 2026-12-06: Git, uv, FFmpeg, Python 3.13 (python.org, at `%LOCALAPPDATA%\Programs\Python\Python313`) installed; deps synced with `--python` pointing at it; orb and overlay built; overlay self-test passes. Murali does not want Ollama; he will use free LLM API keys (Groq/Cerebras) and ElevenLabs, added inside Kairo's chat box, never pasted in chat or written to files.

**Why:** Smart App Control blocked uv's Python and unsigned exes; Murali turned it off. The uv-managed Python was blocked, so system Python is used.

**How to apply:** Use `.venv\Scripts\python.exe -m pytest` (not `uv run`/pytest.exe). Quote paths with spaces in Start-Process args. PATH must be refreshed in every PowerShell call. Pending: model/voice keys, and the improvement task in `docs\CLAUDE-CODE-PROMPT.md` (only start when Murali says yes). Local changes uncommitted: system-tool fallback in `src/kairo/hands/windows/apps.py` plus a test.

Model brain (set 2026-12-06): local freellmapi gateway at http://127.0.0.1:31415/v1 as provider 'custom', all roles use 'custom:auto' (config in %APPDATA%\Kairo\kairo.toml, no BOM). Key is in Windows Credential Manager (service kairo, entry custom), not in any file. Write TOML with UTF8 no-BOM.

Update 2026-12-06 (late): roles now custom:gpt-oss-120b with gemini-flash-lite fallback (auto was slow/unreliable). Owner rules file ~/.kairo/rules.toml lets agent click/type without asking (daemon now loads it). OCR (WinRT) installed. Gateway freellmapi can return HTTP 429 when a free key is paused; hub breaker for provider 'custom' is now per model. Kairo auto-learns replays in ~/.kairo/reflex.json and can learn a wrong shortcut from a failed run; delete the bad entry. Voice (wake phrase 'Kairo' not recognised by Windows speech; no ElevenLabs key) still unresolved. Run daemon for tests via: ping | python run.py with open stdin; test requests via GET 127.0.0.1:47821/orb/ask?text=... with X-Kairo-Token from ~/.kairo/ui_token.

Final test status 2026-12-06 night: commit 70ea10d on local branch fix/windows-agent-setup (not pushed); desktop/orb/OrbSettings.txt wake phrases changed to 'hey cairo, hey kairo, hey jarvis, hey computer' conf 0.25 (uncommitted). freellmapi free keys get rate-limited / paused for hours; Kairo agent tasks make many model calls so test slowly. Known bugs: model can claim 'done' with no tools run (Edge/Store/YouTube search tasks), no volume-read tool, no file-read tool, clipboard.write sometimes blocked by taint after a pointless clipboard.read. Roles currently gpt-oss-120b, gpt-oss-20b, qwen3.8-27b. Voice still untested with real voice; no ElevenLabs key.
