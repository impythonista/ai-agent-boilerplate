# Universal AI Engineering & Agent Guidelines

## 1. Context, Knowledge & UI Tooling (Mandatory)
- **Codebase Architecture (`graphify`):** Before tracing dependencies, refactoring, or modifying cross-file logic, inspect `graphify-out/` or run `graphify extract . --code-only` to refresh the knowledge graph.
- **Library & Framework Docs (`context7`):** Never guess APIs or syntax for external packages. Always query the `context7` MCP server (or `ctx7` skill) for current documentation before writing framework-specific code.
- **UI & Frontend Components (`21st`):** When building or styling UI components, query the `21st` MCP server and follow the installed `21st-dev` skills in `.agents/skills/` for modern component patterns.
- **Shared Skills:** Check `.agents/skills/` before building complex workflows to reuse existing project skills.

## 2. Execution & Workflow
- **Plan First:** For tasks touching more than 2 files or altering architecture, present a brief step-by-step plan and wait for confirmation before editing code.
- **Atomic Changes:** Keep edits modular, single-responsibility, and incremental.
- **Zero Hardcoded Secrets:** Never commit API keys, tokens, or local machine paths. Use environment variables (`.env`) and document required keys in `.env.example`.

## 3. Verification Loop (Before Completing Any Task)
1. Run the stack's formatter and linter.
2. Run unit/integration tests and add coverage for new functionality.
3. Refresh `graphify` (`graphify extract . --code-only`) if new modules, services, or hooks were introduced.

---
<!-- STACK_SPECIFIC_RULES_START -->
