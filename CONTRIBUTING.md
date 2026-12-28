Contributing to Universal AI Agent Boilerplate

Thank you for helping improve this starter template! Contributions for new tech stacks, framework bootstrappers, architectural design patterns, and AI agent configurations are always welcome.

How to Add a New Tech Stack

1. Fork & Clone the repository:bash
git clone https://github.com/<your-username>/ai-agent-boilerplate.git
cd ai-agent-boilerplate
Use code with caution.
2. Create a New Stack Folder under stacks/<stack-name>/ (use lowercase names like elixir, kotlin, or vue).
3. Add the Three Standard Stack Files:
	• RULES.md (Required): Define idiomatic coding standards, framework conventions, design patterns, and mandatory lint/test verification commands.
	• .gitignore.append (Optional): Add build artifacts, caches, and dependency folders specific to that ecosystem.
	• bootstrap.sh (Optional): Provide an interactive CLI menu (1, 2, 3... plus a Skip option) to scaffold popular frameworks for that stack. Make sure it starts with #!/bin/bash and set -e.
4. Test Your Changes Safely:
	• Set executable permissions: chmod +x stacks/<stack-name>/bootstrap.sh
	• Validate bash syntax: bash -n stacks/<stack-name>/bootstrap.sh
	• Test inside a temporary copy outside the repository (e.g., /tmp/test-stack) so you don't accidentally delete stacks/ in your working tree.
5. Update README.md: Add your new stack and its frameworks to the Supported Tech Stacks & Frameworks table.
6. Submit a Pull Request with a clear summary of what was added or improved.