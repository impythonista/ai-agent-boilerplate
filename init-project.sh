#!/bin/bash
set -e

echo "=================================================="
echo "   Universal AI Agent Boilerplate Initializer"
echo "=================================================="

# 1. Select Tech Stack Profile
mkdir -p stacks/blank
if [ ! -f "stacks/blank/RULES.md" ]; then
  echo -e "\n## Project Stack: General / Custom\n- Follow standard repository conventions and run project tests before completing tasks." > stacks/blank/RULES.md
fi

STACKS=($(ls -1 stacks))
echo "Available tech stacks:"
for i in "${!STACKS[@]}"; do
  echo "  $((i+1))) ${STACKS[$i]}"
done

read -p "Select a stack number [1-${#STACKS[@]}] (default: 1): " CHOICE
CHOICE=${CHOICE:-1}
SELECTED_STACK=${STACKS[$((CHOICE-1))]:-"blank"}

read -p "Enter Project Name (default: my-project): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-"my-project"}

echo ""
echo "🚀 Initializing '$PROJECT_NAME' with stack '$SELECTED_STACK'..."

# 2. Inject Stack Rules into CLAUDE.md & Sync AGENTS.md
if [ -f "stacks/$SELECTED_STACK/RULES.md" ]; then
  cat "stacks/$SELECTED_STACK/RULES.md" >> CLAUDE.md
  echo "✔ Appended '$SELECTED_STACK' rules to CLAUDE.md"
fi
cp CLAUDE.md AGENTS.md
echo "✔ Synced CLAUDE.md -> AGENTS.md (for Codex, Kilo, & Kode)"

# 3. Append Stack-Specific .gitignore Rules
if [ -f "stacks/$SELECTED_STACK/.gitignore.append" ]; then
  echo "" >> .gitignore
  cat "stacks/$SELECTED_STACK/.gitignore.append" >> .gitignore
  echo "✔ Updated .gitignore"
fi

# 4. Run Stack Bootstrap Script (if provided)
if [ -f "stacks/$SELECTED_STACK/bootstrap.sh" ]; then
  echo "⚙️  Running $SELECTED_STACK bootstrap..."
  bash "stacks/$SELECTED_STACK/bootstrap.sh" "$PROJECT_NAME"
fi

# 5. Install Graphify & Build Initial Code Graph
mkdir -p .agents/skills .claude
echo "📦 Configuring Graphify..."
if command -v graphify &> /dev/null; then
  graphify install --platform agents || true
  graphify extract . --code-only || true
  echo "✔ Graphify skills installed & initial graph extracted"
else
  echo "⚠️  graphify CLI not found. Install globally with: pip install graphify"
fi

# 6. Install Context7 & 21st.dev Skills into Shared .agents/skills/
echo "📦 Installing Context7 & 21st.dev skills..."
if command -v npx &> /dev/null; then
  npx -y ctx7 skills install /upstash/context7 --all || true
  npx -y skills add 21st-dev/magic-mcp --skill '*' --all || true
  echo "✔ Installed Context7 and 21st.dev skills"
else
  echo "⚠️  npx not found. Install Node.js to auto-install Context7 & 21st skills."
fi

# 7. Symlink Shared Skills to .claude/skills (Kilo, Kode, & Codex read .agents/skills natively)
ln -sfn ../.agents/skills .claude/skills
echo "✔ Linked .agents/skills -> .claude/skills"

# 8. Clean Up Boilerplate Scaffolding
rm -rf stacks init-project.sh
echo "✔ Cleaned up unused stack templates"

echo ""
echo "✅ '$PROJECT_NAME' is ready! Open in Claude Code, Codex, Kilo, or Kode."
