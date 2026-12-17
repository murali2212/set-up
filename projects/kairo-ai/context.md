# Project Context: kairo-ai

**Goal:** Instant, voice-first AI assistant for Windows — "Say it. It's done." Full PC control, any AI provider/local model, teaches by drawing, self-extends

**Stack:** Python (uv), Rust (maturin), Tauri frontend, pytest, Apache-2.0

**Status:** Early build (v0.1) — active development

## Key Decisions
- Instant reflex path for common commands (~0.2s, no AI call)
- Streaming voice I/O with interruption support
- Multi-provider model routing (OpenAI, Anthropic, Google, Groq, OpenRouter, DeepSeek, Mistral, xAI, Ollama, LM Studio, llama.cpp, vLLM)
- Windows control via `src/kairo/hands/` (simulator for tests)
- Safety via Guardian: risk levels, confirmations, undo, audit, panic key
- Screen capture + OCR + overlay drawing via `src/kairo/eyes/`
- Self-extension: install GitHub repos as tools/skills/MCP servers
- Bundled skills in `skills/` (SKILL.md format)
- Small orb UI, dashboard on double-click

## Next Steps
1. Continue development per KAIRO_SPEC.md
2. Graphify complete: 41,487 nodes, 103,196 edges, 1,202 communities (graphify-out/)
   - God nodes: EventBus, Message, EvalRecord, ToolResult, ToolSpec, KairoConfig, cli()
   - Run `graphify query "<question>"` for navigation
3. Build out Tauri frontend

## Run / Test Commands
```bash
# Run (dev)
cd "C:\murali projects\kairo-ai"
uv sync --extra dev --extra server
uv run maturin develop --release -m rust/crates/kairo-python/Cargo.toml
uv run kairo            # chat in terminal

# Test
uv run pytest tests/ -n auto -q -m "not live and not cloud and not hub"

# Typecheck / Lint
uv run pyright
uv run ruff check
```
