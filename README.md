# Universal AI Agentic Project Boilerplate

[![License: MIT](https://shields.io)](LICENSE)
[![AI Agents](https://shields.io)](#supported-ai-coding-tools)
[![MCP Ready](https://shields.io)](#whats-included)
[![Knowledge Graph](https://shields.io)](#whats-included)
[![GitHub Stars](https://shields.io{GH_USER}/ai-agent-boilerplate?style=social)](https://github.com{GH_USER}/ai-agent-boilerplate)

A **stack-agnostic starter template** pre-configured for modern AI-assisted software engineering. Stop reconfiguring agent rules, MCP servers, codebase graphs, and UI component skills every time you start a new repository—bootstrap **Claude Code**, **Codex CLI**, **Kilo Code**, **Kode (OpenCode)**, and **Cursor** across **10 tech stacks** in under 30 seconds.

---

## Architecture Overview

Every project initialized from this template wires a **single shared source of truth** (`.agents/skills/` + `CLAUDE.md` / `AGENTS.md`) across all major AI coding CLIs and IDE extensions:

```mermaid
flowchart TD
    A[init-project.sh Wizard] --> B[Select Stack & Framework]
    B --> C[Inject Stack Rules & Design Patterns]
    C --> D[CLAUDE.md]
    D -->|Auto-Synced| E[AGENTS.md]

    A --> F[Install Shared Skills]
    F --> G[.agents/skills/]
    G -->|Symlinked| H[.claude/skills]

    subgraph AI Coding Tools
        I[Claude Code]
        J[Codex CLI]
        K[Kilo Code]
        L[Kode / OpenCode]
        M[Cursor]
    end

    D --> I
    H --> I
    E --> J & K & L & M
    G --> J & K & L & M

    subgraph Pre-Wired Intelligence
        N[Graphify Code Graph]
        O[Context7 Live Docs MCP]
        P[21st.dev UI Components MCP]
    end

    N & O & P --> AI Coding Tools
```

---

## What's Included

| Tool / Layer | Purpose | Configuration File(s) |
| :--- | :--- | :--- |
| **Agent Guardrails** | Universal coding standards, architectural patterns, and verification checklists | `CLAUDE.md`, `AGENTS.md` |
| **Shared Skills** | Cross-agent skill registry read natively by all supported CLIs | `.agents/skills/` (symlinked to `.claude/skills`) |
| **Graphify** | Local codebase knowledge graph for dependency tracing & safe refactoring | `graphify-out/` (auto-generated on init) |
| **Context7 MCP** | Real-time, version-accurate framework & library documentation | `.mcp.json`, `.codex/config.toml`, `kilo.jsonc`, `opencode.json` |
| **21st.dev MCP** | Modern UI component & frontend design generation | `.mcp.json`, `.codex/config.toml`, `kilo.jsonc`, `opencode.json` |
| **10 Stack Profiles** | Interactive framework bootstrappers + stack-specific rules & `.gitignore` | `stacks/` + `init-project.sh` |

---

## Supported AI Coding Tools

| Tool | Rules File Read | Skills Directory | MCP Config File |
| :--- | :--- | :--- | :--- |
| **Claude Code** | `CLAUDE.md` | `.claude/skills` *(symlinked)* | `.mcp.json` |
| **Codex CLI** | `AGENTS.md` | `.agents/skills/` | `.codex/config.toml` |
| **Kilo Code** | `AGENTS.md` | `.agents/skills/` | `kilo.jsonc` |
| **Kode / OpenCode** | `AGENTS.md` | `.agents/skills/` | `opencode.json` |
| **Cursor** | `AGENTS.md` | `.agents/skills/` | `.mcp.json` |

---

## Supported Tech Stacks & Frameworks (10 Profiles)

| Stack | Language / Ecosystem | Included Frameworks & Templates |
| :--- | :--- | :--- |
| **`php`** | PHP | Laravel, Symfony, CodeIgniter 4, WordPress (WP-CLI) |
| **`python`** | Python | FastAPI, Django, Flask, Frappe / ERPNext |
| **`jsts`** | JavaScript / TypeScript | Next.js (App Router), React (Vite), NestJS, Express + TS |
| **`mobile`** | Mobile Development | Flutter (Dart), React Native (Expo TS), React Native CLI |
| **`java`** | Java | Spring Boot (Maven), Spring Boot (Gradle), Quarkus |
| **`ruby`** | Ruby | Ruby on Rails (Full Stack), Rails (API), Sinatra |
| **`dotnet`** | .NET / C# | ASP.NET Core Web API, Minimal API, Blazor, MVC |
| **`go`** | Go | Standard Library (`net/http`), Gin, Fiber |
| **`rust`** | Rust | Axum, Actix-web, Standard Binary / CLI |
| **`blank`** | Any / Custom | Universal AI agent rules & architectural design patterns only |

*(Every profile also includes a **Skip scaffolding** option to attach AI rules and `.gitignore` settings to an existing codebase without overwriting files.)*

---

## Prerequisites (One-Time Machine Setup)

Before initializing a project from this template, ensure the following tools are installed globally on your machine:

1. **Node.js (v18+)** — Required for `npx`, Context7, and 21st.dev MCP servers.
2. **Python (v3.10+) & Graphify CLI** — Required for local codebase knowledge graph indexing:
   ```bash
   pip install graphify
   ```
3. **21st.dev API Key (Optional, for UI generation)** — Get a key from [21st.dev/mcp](https://21st.dev) and export it globally in your `~/.bashrc` or `~/.zshrc` so secrets are never committed to Git:
   ```bash
   export API_KEY_21ST="21st_sk_your_api_key_here"
   ```
   *(Reload your shell with `source ~/.bashrc` or `source ~/.zshrc` after adding.)*

---

## Quick Start: Creating a New Project

> **⚠️ Important:** Never run `./init-project.sh` inside the master boilerplate repository itself—it deletes `stacks/` and `init-project.sh` after assembling your project. Always generate a new repository from this template first.

### Step 1: Create a Repository from Template
1. On GitHub, click the green **Use this template** button → **Create a new repository**.
2. Clone your newly created repository locally:
   ```bash
   git clone https://github.com/<your-username>/<your-new-project>.git
   cd <your-new-project>
   ```

### Step 2: Run the Interactive Project Initializer
```bash
chmod +x init-project.sh
./init-project.sh
```

The wizard will automatically:
1. Prompt you to select a **tech stack** and **framework**.
2. Inject framework-specific rules and design patterns into `CLAUDE.md` and mirror them to `AGENTS.md`.
3. Append stack-specific build/dependency ignores to `.gitignore`.
4. Scaffold the starter framework files *(optional)*.
5. Install **Graphify**, **Context7**, and **21st.dev** skills into `.agents/skills/` and link `.claude/skills`.
6. Build the initial `graphify` code graph and clean up unused `stacks/` and `init-project.sh` setup files.

### Step 3: Commit Your Initialized Baseline
```bash
git add .
git commit -m "chore: initialize project stack and AI agent environment"
git push
```

### Step 4: Launch Your AI Coding Agent
Open the project root in your preferred CLI or editor—all agents automatically load your rules, MCP servers, and shared skills:
* **Claude Code:** `claude`
* **Codex CLI:** `codex`
* **Kilo Code:** `kilo` *(or open in VS Code with the Kilo extension)*
* **Kode / OpenCode:** `opencode`

---

## Day-to-Day Developer Workflow

* **Before Refactoring or Cross-File Edits:** Run `graphify extract . --code-only` so your agent has an up-to-date map of modules, classes, and callers.
* **Adding New Custom Skills:** Place any reusable `SKILL.md` folders inside `.agents/skills/`. Because `.claude/skills` is symlinked to `.agents/skills/`, every agent CLI picks them up immediately.
* **Updating Agent Rules:** Always edit `CLAUDE.md` first and sync it to `AGENTS.md` (`cp CLAUDE.md AGENTS.md`) so all coding agents stay aligned.

---

## Contributing & License

Contributions for new language stacks, framework bootstrappers, and design patterns are welcome—please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a Pull Request.

This project is licensed under the [MIT License](LICENSE).
