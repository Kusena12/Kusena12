# 4. Best Practices and Tips

Get the most out of Claude Code with these practical strategies.

## Writing Effective Prompts

### Be Specific

```
# Too vague
> Fix the bug

# Much better
> The login form throws a 422 error when the email contains a "+" character.
> Fix the email validation in src/auth/validate.ts
```

### Provide Context

```
# Good — gives Claude the "why"
> We're migrating from REST to GraphQL. Convert the /api/users endpoint
> to a GraphQL query. Follow the pattern used in /api/products which
> was already migrated.
```

### Break Down Large Tasks

Instead of:
```
> Build a complete user authentication system
```

Try a step-by-step approach:
```
> Let's build user authentication. Start with the database schema
> for users — we need email, hashed password, and created_at fields.
```

Then follow up:
```
> Now add the signup endpoint with email/password validation
> Now add the login endpoint that returns a JWT
> Now add middleware that verifies the JWT on protected routes
> Now write tests for all of the above
```

## Setting Up Your Project for Claude Code

### 1. Write a Good CLAUDE.md

The `CLAUDE.md` file is your most powerful tool for consistent results. Include:

```markdown
# CLAUDE.md

## Project Overview
Brief description of what this project does and its tech stack.

## Architecture
- Frontend: React + TypeScript (src/client)
- Backend: Express + Prisma (src/server)
- Database: PostgreSQL

## Development Commands
- `npm run dev` — start dev server (port 3000)
- `npm test` — run Jest tests
- `npm run lint` — ESLint check
- `npm run build` — production build

## Conventions
- Use functional React components with hooks
- API routes follow RESTful naming: /api/{resource}
- All database queries go through Prisma (never raw SQL)
- Tests live next to source files: foo.ts → foo.test.ts

## Important Notes
- Never commit .env files
- Run migrations with: npx prisma migrate dev
```

### 2. Keep Your Repo Clean

Claude works best when your project is well-organized:
- Use a `.gitignore` to exclude build artifacts and dependencies
- Keep a consistent file/folder structure
- Use meaningful file and variable names

### 3. Have Tests

Claude can run your tests to verify its changes. The more tests you have, the more confidently Claude can make edits:

```
> Add input validation to the signup form, then run the tests
> to make sure nothing is broken
```

## Team Workflows

### Shared CLAUDE.md

Commit your `CLAUDE.md` to the repo so every team member (and Claude) works with the same conventions. This acts as living documentation.

### Code Review with Claude

Use Claude as a **first-pass reviewer** before human review:

```
> Review the diff on this branch. Check for:
> - Security issues
> - Missing error handling
> - Deviation from our coding conventions
> - Missing tests
```

### Pair Programming

Use Claude as a pair programming partner:

```
> I'm working on the search feature. Let's think through the
> approach before writing code. What are the tradeoffs between
> client-side filtering vs. server-side search?
```

Claude can discuss architecture, suggest approaches, and then help implement the one you choose.

## Common Patterns

### Bug Fix Workflow

```
1. > Here's the bug report: [paste or describe the bug]
2. > Find where this bug might be in the code
3. > Fix it and write a test that would have caught it
4. > /commit
```

### Feature Development Workflow

```
1. > Read issue #15 and plan how to implement it
2. > Implement the backend changes first
3. > Now implement the frontend
4. > Write tests for the new feature
5. > /commit
6. > Create a PR
```

### Refactoring Workflow

```
1. > Analyze the auth module for code smells and improvement opportunities
2. > Refactor step by step — start with extracting the token logic
3. > Run the tests after each change to make sure nothing breaks
4. > /commit
```

## Performance Tips

### Use /compact for Long Sessions

Long conversations consume context. Use `/compact` periodically to summarize and free up space:

```
/compact
```

### Use the Right Model

- **Quick tasks** (rename, simple fix): Haiku or fast mode
- **Standard work** (features, refactors): Sonnet
- **Complex reasoning** (architecture, debugging): Opus

### Let Claude Use Sub-Agents

For large tasks, Claude can spawn sub-agents that work in parallel. This happens automatically for complex operations like:
- Searching across a large codebase
- Making coordinated changes across many files
- Running multiple independent analyses

## Troubleshooting

### "Claude doesn't understand my project"

- Add or improve your `CLAUDE.md`
- Point Claude to key files: `"Read src/core/engine.ts — that's the main entry point"`
- Start a new session if the context is cluttered

### "Claude made changes I didn't want"

- Claude always asks permission before destructive operations
- Use **Ask mode** for maximum control
- Review diffs before approving edits
- Use `git diff` or `git stash` to inspect or undo changes

### "Claude is too slow"

- Toggle `/fast` for quicker responses
- Use Haiku for simple tasks
- Use `/compact` to reduce context size
- Be more specific in your prompts to reduce exploration time

### "CI keeps failing after Claude's changes"

- Ask Claude to run tests locally before pushing
- Include your test/lint commands in `CLAUDE.md`
- Ask Claude to check CI logs: `"Look at the CI failure and fix it"`

## Summary

| Do | Don't |
|----|-------|
| Write a detailed `CLAUDE.md` | Leave Claude guessing about your project |
| Be specific in your prompts | Give vague one-word instructions |
| Break large tasks into steps | Ask for everything at once |
| Run tests after changes | Push without verifying |
| Review Claude's diffs | Blindly accept all changes |
| Use the right model for the job | Use Opus for every trivial task |

---

**That's it!** You now have everything you need to use Claude Code effectively with GitHub. Happy coding!

[Back to Table of Contents →](../README.md)
