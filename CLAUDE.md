# CLAUDE.md

## Project Overview

This is a documentation-only repository containing a tutorial on using Claude Code with GitHub. It is written in Markdown and organized into 4 sequential sections under the `docs/` directory.

## Structure

```
README.md                        — Landing page with table of contents
LICENSE                          — MIT license
docs/
  01-getting-started.md          — Installation, setup, first session
  02-github-workflows.md         — PRs, issues, CI/CD, code review
  03-commands-and-features.md    — Commands, tools, MCP, hooks
  04-best-practices.md           — Prompting, project setup, team tips
```

## Conventions

- All tutorial content goes in `docs/` with a numbered prefix (e.g., `05-new-topic.md`)
- Use GitHub-flavored Markdown
- Each doc starts with an H1 heading matching its topic
- Each doc ends with a "Next Steps" section linking to the next page
- Use code blocks with language hints (```bash, ```json, etc.)
- Keep examples realistic and copy-pasteable
- Use tables for reference/comparison content
- Internal links use relative paths (e.g., `02-github-workflows.md`, `../README.md`)

## Quality Checks

- Verify all internal links between docs are valid
- Ensure code blocks have correct syntax highlighting hints
- Check that numbered section prefixes are sequential
- Confirm the README table of contents matches the docs directory

## Important Notes

- This repo contains no executable code — only Markdown documentation
- Do not add images or binary files without discussion
- Keep each tutorial section focused on a single topic
- When adding new sections, update the README table of contents
