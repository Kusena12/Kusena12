# 3. Commands and Features Reference

A quick reference for the most useful Claude Code commands and capabilities.

## Built-in Slash Commands

These commands are typed directly in the Claude Code prompt:

| Command | Description |
|---------|-------------|
| `/help` | Show help and available commands |
| `/clear` | Clear the conversation history |
| `/fast` | Toggle fast mode (faster output, same model) |
| `/compact` | Compress conversation to save context |
| `/commit` | Create a git commit with an AI-generated message |
| `/review-pr` | Review a pull request |

### Examples

```
/commit              → Claude stages changes and creates a commit
/review-pr 42        → Claude reviews PR #42
/compact             → Frees up context by summarizing prior messages
```

## Core Capabilities

### 1. Reading and Understanding Code

Claude can read any file in your project and understand its purpose:

```
> Explain how the authentication middleware works
> What does the function processPayment do?
> Walk me through the data flow from API request to database
```

### 2. Writing and Editing Code

Claude edits files directly — no copy-paste needed:

```
> Add a dark mode toggle to the settings page
> Refactor this function to use async/await instead of callbacks
> Convert this JavaScript file to TypeScript
```

### 3. Running Commands

Claude can execute shell commands (with your permission):

```
> Run the test suite
> Install the axios package
> Start the development server
```

### 4. Searching the Codebase

Claude uses powerful search tools to find what you need:

```
> Where is the user authentication logic?
> Find all files that import the database module
> Search for any hardcoded API keys
```

### 5. Multi-file Edits

Claude can make coordinated changes across multiple files:

```
> Rename the User model to Account everywhere in the project
> Add error handling to all API route handlers
> Update all components to use the new design system tokens
```

## Tools Claude Code Uses

Under the hood, Claude Code uses specialized tools. Understanding them helps you work with Claude more effectively:

| Tool | What It Does |
|------|-------------|
| **Read** | Reads file contents |
| **Edit** | Makes precise edits to existing files |
| **Write** | Creates new files |
| **Glob** | Finds files by name pattern (e.g., `**/*.tsx`) |
| **Grep** | Searches file contents with regex |
| **Bash** | Runs shell commands |
| **Agent** | Spawns sub-agents for complex, parallel tasks |

### Permission Modes

Claude Code operates in a permission mode that controls which tools run automatically:

- **Ask mode** (default): Claude asks permission before running commands or editing files
- **Auto-edit mode**: File edits are automatic; commands still require permission
- **YOLO mode**: Everything runs automatically (use with caution!)

You can configure permissions in your settings or approve tools on a per-call basis.

## MCP Servers

**Model Context Protocol (MCP)** servers extend Claude Code's capabilities with external tools. Common examples:

- **GitHub MCP** — Interact with GitHub APIs (PRs, issues, reviews)
- **Database MCP** — Query databases directly
- **Slack MCP** — Send messages to Slack channels

### Configuring MCP Servers

Add MCP servers in your Claude Code settings:

```json
{
  "mcpServers": {
    "github": {
      "command": "mcp-server-github",
      "args": []
    }
  }
}
```

## Keyboard Shortcuts (CLI)

| Shortcut | Action |
|----------|--------|
| `Ctrl+C` | Cancel current operation |
| `Ctrl+D` | Exit Claude Code |
| `Up/Down` | Navigate command history |
| `Tab` | Autocomplete file paths |
| `Escape` | Cancel current input |

## Hooks

Hooks let you run custom shell commands in response to Claude Code events. Configure them in `settings.json`:

```json
{
  "hooks": {
    "on_tool_call": [
      {
        "tool": "Edit",
        "command": "npm run lint --fix $FILE"
      }
    ]
  }
}
```

Common use cases:
- Auto-format files after edits
- Run linters on changed files
- Trigger builds after code changes
- Send notifications on specific events

## Next Steps

Learn how to get the most out of Claude Code:

**[4. Best Practices and Tips →](04-best-practices.md)**
