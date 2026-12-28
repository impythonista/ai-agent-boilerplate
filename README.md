# Universal AI Agentic Project Boilerplate

A stack-agnostic starter template pre-configured for AI-assisted software engineering. It unifies **Claude Code**, **Codex CLI**, **Kilo Code**, and **Kode (OpenCode)** around a single shared skill registry, automated codebase indexing, live library documentation, and UI component generation.

---

## What's Included

| Tool / Layer | Purpose | Configuration File(s) |
| :--- | :--- | :--- |
| **Agent Guardrails** | Universal coding standards, planning rules, and verification checklists | `CLAUDE.md`, `AGENTS.md` |
| **Shared Skills** | Cross-agent skill repository read natively by all supported CLIs | `.agents/skills/` (symlinked to `.claude/skills`) |
| **Graphify** | Local codebase knowledge graph for dependency tracing & refactoring | `graphify-out/` (auto-generated on init) |
| **Context7 MCP** | Real-time, version-accurate framework & library documentation | `.mcp.json`, `.codex/config.toml`, `kilo.jsonc`, `opencode.json` |
| **21st.dev MCP** | Modern UI component & frontend design generation | `.mcp.json`, `.codex/config.toml`, `kilo.jsonc`, `opencode.json` |
| **Stack Profiles** | Opt-in language & framework bootstraps (`php`, `python`, `java`, `ruby`, `dotnet`, `blank`) | `stacks/` + `init-project.sh` |

---

## Prerequisites (One-Time Machine Setup)

Before initializing a project from this template, ensure the following tools are installed globally on your development machine:

1. **Node.js (v18+)** — Required for `npx`, Context7, and 21st.dev MCP servers.
2. **Python (v3.10+) & Graphify CLI** — Required for local codebase knowledge graph indexing:
   ```bash
   pip install graphify
   ```
3. **21st.dev API Key** — Add your API key globally to your shell profile (`~/.bashrc` or `~/.zshrc`) so secrets are never committed to Git:
   ```bash
   export API_KEY_21ST="your_21st_api_key_here"
   ```
   *(Reload your shell with `source ~/.bashrc` or `source ~/.zshrc` after adding.)*

---

## Quick Start: Creating a New Project

> **⚠️ Important:** Never run `./init-project.sh` inside the master boilerplate repository itself. Always generate a new repository from this template first.

### Step 1: Create a Repository from Template
1. On GitHub, click **Use this template** → **Create a new repository**.
2. Clone your newly created repository locally:
   ```bash
   git clone https://github.com<your-username>/<your-new-project>.git
   cd <your-new-project>
   ```

### Step 2: Run the Project Initializer
Make sure the script is executable and run it:
```bash
chmod +x init-project.sh
./init-project.sh
```
The interactive wizard will automatically:
1. Prompt you to select a **tech stack** (and framework, if applicable).
2. Inject framework-specific rules into `CLAUDE.md` and sync `AGENTS.md`.
3. Update `.gitignore` with stack-specific build/dependency ignores.
4. Scaffold the starter framework files.
5. Install **Graphify**, **Context7**, and **21st.dev** skills into `.agents/skills/` and link `.claude/skills`.
6. Build the initial `graphify` code graph and delete the unused `stacks/` and `init-project.sh` setup files.

### Step 3: Commit Your Initialized Baseline
```bash
git add .
git commit -m "chore: initialize project from agentic boilerplate"
git push
```

### Step 4: Launch Your AI Coding Agent
Open the project root in your preferred CLI or editor—all agents will automatically load your rules, MCP servers, and shared skills:
* **Claude Code:** `claude`
* **Codex CLI:** `codex`
* **Kilo Code:** `kilo` (or open in VS Code with Kilo extension)
* **Kode / OpenCode:** `opencode`

---

## Day-to-Day Developer Workflow

* **Before Refactoring or Cross-File Edits:** Run `graphify extract . --code-only` so your agent has an up-to-date map of modules, classes, and callers.
* **Adding New Custom Skills:** Place any reusable `SKILL.md` folders inside `.agents/skills/`. Because `.claude/skills` is symlinked to `.agents/skills/`, every agent CLI picks them up immediately.
* **Updating Agent Rules:** Always edit `CLAUDE.md` first and copy it to `AGENTS.md` (`cp CLAUDE.md AGENTS.md`) so all coding agents stay aligned.

---

## Contributing to the Master Boilerplate

When improving the master template repository itself:
1. Never run `./init-project.sh` in the master branch (it removes `stacks/` upon completion).
2. Ensure all scripts have execute permissions (`chmod +x init-project.sh stacks/*/bootstrap.sh`) before pushing.
3. Never commit `.env` files, `graphify-out/`, or personal API keys.
