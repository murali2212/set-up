---
name: cura-ibee
description: "Cura app real-connection state as of 2026-12-08 - sign-in, billing, payments, IBEE, what is still simulated"
metadata:
  node_type: memory
  type: project
  originSessionId: 70e009e4-5bf2-4ef8-9a34-61b25752981c
  modified: 2026-12-08T11:02:24.290Z
---

Cura (`C:\murali projects\cura-app`, brief in `cura-handoff-brief.md`) is being moved from demo to real services.

State 2026-12-08 (all uncommitted): Google sign-in, Razorpay, billing screens and legal pages built, tested only with fakes. IBEE API client written (`npm.cmd run ibee -w services/api`), not wired into app sessions. Waiting on the user's keys in `.env` (IBEE, Google, Razorpay test) and company details in `brand.json`. Data is still a local JSON file.

User decisions: one flat ₹100/hour for both apps (my pick of the figure after they asked for a fixed amount), plus 18% GST; don't show the provider's cost; Google sign-in now, Apple later; Supabase project in Mumbai OK only if free (not created yet).

**Why:** IBEE docs (https://ibee.ai/docs/infrastructure/gpu-vms) said GPU VMs are Linux only and billed while stopped, which clashes with Cura's Windows apps.

**How to apply:** don't create a real VM without the user's OK on cost; delete, never just stop; live Razorpay keys stay refused while machines are simulated; resolve the Windows question before wiring IBEE in.
