# 1. Getting Started with Claude Code

## What Is Claude Code?

Claude Code is Anthropic's official AI coding assistant that runs in your terminal (CLI), desktop app, web app, and IDE extensions. It can read your codebase, edit files, run commands, and interact with tools like Git and GitHub — all through natural language conversation.

## Installation

### Option A: CLI (Terminal)

```bash
# Install globally via npm
npm install -g @anthropic-ai/claude-code

# Verify the installation
claude --version
```

### Option B: Desktop App

Download the Claude Code desktop app for **macOS** or **Windows** from [claude.ai/code](https://claude.ai/code).

### Option C: IDE Extensions

Claude Code is available as an extension for:
- **VS Code** — Install from the Extensions marketplace
- **JetBrains** IDEs — Install from the JetBrains Plugin marketplace

### Option D: Web App

Use Claude Code directly in your browser at [claude.ai/code](https://claude.ai/code) — no installation required.

## Authentication

Claude Code needs an Anthropic API key or an active Claude subscription.

```bash
# Set your API key (if using the CLI)
export ANTHROPIC_API_KEY="your-api-key-here"

# Or log in interactively
claude login
```

## Your First Session

1. **Open a terminal** and navigate to any project:
   ```bash
   cd ~/my-project
   ```

2. **Start Claude Code:**
   ```bash
   claude
   ```

3. **Ask Claude something about your code:**
   ```
   > What does this project do? Give me a high-level summary.
   ```

Claude will read your project files and give you an overview. From here, you can ask it to do anything — explain functions, fix bugs, write tests, refactor code, and more.

## Understanding the Conversation Flow

Claude Code works as a **conversational agent**. Each message you send is a prompt, and Claude responds with text, tool calls (reading files, running commands), or both.

```
You:    "Add input validation to the signup form"
Claude: *reads the form component*
        *identifies the fields*
        *edits the file to add validation*
        *shows you the diff*
        "I've added validation for email format, password strength,
         and required fields. Want me to add tests for this?"
```

Key things to know:
- **Claude sees your project**: It can read files, search code, and understand your project structure.
- **Claude can run commands**: It can execute shell commands like `npm test`, `git status`, etc. (with your permission).
- **Claude remembers context**: Within a session, Claude remembers everything you've discussed.

## Project Configuration with CLAUDE.md

You can create a `CLAUDE.md` file in your project root to give Claude persistent instructions:

```markdown
# CLAUDE.md

## Project Overview
This is a React + TypeScript web app with a Django backend.

## Conventions
- Use functional components with hooks
- Follow the existing naming conventions in src/components
- Write tests for all new features using Jest

## Commands
- `npm run dev` — start the dev server
- `npm test` — run tests
- `npm run lint` — check linting
```

Claude reads this file automatically at the start of every session, so you don't have to repeat project-specific context.

## Choosing a Model

Claude Code supports multiple models. You can select the model that best fits your needs:

| Model | Best For |
|-------|----------|
| **Opus** | Complex reasoning, architecture decisions, large refactors |
| **Sonnet** | General coding tasks, good balance of speed and quality |
| **Haiku** | Quick lookups, simple edits, fast responses |

Toggle fast mode within a session:
```
/fast
```

## Next Steps

Now that you have Claude Code running, head to the next section to learn how to use it with GitHub:

**[2. Claude Code with GitHub Workflows →](02-github-workflows.md)**
