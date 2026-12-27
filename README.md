# Murali AI Workspace

[Setup website](https://murali2212.github.io/set-up/)

```powershell
git clone https://github.com/murali2212/set-up.git
cd set-up
powershell -NoProfile -ExecutionPolicy Bypass -File bootstrap.ps1
```

The bootstrap creates the hub and global discovery files for Codex, Claude Code and OpenCode. Existing notes are preserved. Install and sign into your AI clients on the new laptop, then place trusted skills in .codex/skills and rerun the bootstrap to link them. Use the existing account-owned schedules rather than creating duplicates. Keep live private handoffs and credentials outside this public repository.

For a local draft job, run ./run-with-failover.ps1 -RunId UNIQUE-ID -TaskFile path.txt. Use the same ID for retries. The runner delegates to OpenCode after a recognized Codex quota/token failure. It does not monitor desktop chats or replace account-owned schedules.
