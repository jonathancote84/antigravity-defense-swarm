# Antigravity Two-Tier Defense Skeleton (Docker)

A minimal starter to learn how the **Google Antigravity Python SDK** isolates untrusted log parsing from tool execution inside Docker.

## How It Works (3 Steps)

1. **Tier 1 (`triage` / `gemini-4-hydrogen`)**
   - Reads raw, untrusted log text with **zero tools** (`ToolPolicy.deny("*")`).
   - Returns a structured `AlertSummary` Pydantic object (`attacker_ip`, `is_malicious`, `reason`).

2. **The Boundary**
   - Only the clean `AlertSummary` passes to Tier 2—raw log strings never reach Tier 2.

3. **Tier 2 (`containment` / `gemini-4-carbon`)**
   - Reads the `AlertSummary` and proposes `block_ip()`.
   - Gated behind `ToolPolicy.ask_user` so it pauses for your `[y/N]` approval before executing.

## Run in Docker

1. **Export your Gemini API key:**
   ```bash
   export GEMINI_API_KEY="your_api_key_here"
   ```

2. **Build and run interactively** (so you can answer the `[y/N]` prompt):
   ```bash
   docker compose run --rm swarm
   ```

## Learning Roadmap
- [x] **Step 1:** Hardcoded log string $\rightarrow$ Tier 1 $\rightarrow$ Tier 2 $\rightarrow$ `[y/N]` prompt in Docker
- [ ] **Step 2:** Add a Python `ipaddress` check to auto-reject private/LAN IPs (`192.168.x.x`)
- [ ] **Step 3:** Mount a local `logs/` folder and poll `auth.log` with `@triggers.every(10)`
- [ ] **Step 4:** Add an isolated attacker container to feed live logs
