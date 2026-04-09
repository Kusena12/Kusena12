# 2. Claude Code with GitHub Workflows

This is where Claude Code really shines — it integrates deeply with GitHub to help you manage your entire development workflow.

## Connecting Claude Code to GitHub

Claude Code can interact with GitHub through the **GitHub MCP server** or the **`gh` CLI**. This lets it:

- Create and manage pull requests
- Read and respond to issues
- Post review comments
- Check CI/CD status
- Browse repository contents

### Setup

Make sure the GitHub CLI is installed and authenticated:

```bash
# Install gh CLI (if not already installed)
brew install gh        # macOS
sudo apt install gh    # Ubuntu/Debian

# Authenticate with GitHub
gh auth login
```

Once authenticated, Claude Code can use `gh` commands on your behalf.

## Working with Git

### Committing Changes

After Claude makes edits, ask it to commit:

```
> Commit these changes with a descriptive message
```

Claude will:
1. Run `git status` to review changes
2. Run `git diff` to understand what changed
3. Check recent commit messages to match the project's style
4. Stage the relevant files and create a commit

### Creating Branches

```
> Create a new branch called feature/user-auth and switch to it
```

### Viewing History

```
> Show me the last 10 commits on this branch
> What changed between main and this branch?
```

## Pull Requests

### Creating a Pull Request

```
> Create a pull request for this branch
```

Claude will:
1. Analyze all commits on the branch (not just the latest)
2. Generate a descriptive title and summary
3. Push the branch to the remote
4. Create the PR using `gh pr create`

The PR body typically includes:
- A **Summary** section with bullet points
- A **Test Plan** section with a checklist

### Reviewing a Pull Request

```
> Review PR #42 and give me feedback
```

Claude will read the diff, analyze the changes, and provide a code review covering:
- Potential bugs or logic errors
- Style and convention issues
- Missing tests or edge cases
- Security concerns

### Responding to PR Feedback

When you receive review comments on a PR, you can ask Claude to address them:

```
> Look at the review comments on PR #42 and fix the issues
```

Claude will:
1. Read each review comment
2. Make the necessary code changes
3. Commit and push the fixes

### Watching a PR for Activity

After creating a PR, Claude can monitor it for new activity:

```
> Watch this PR for review comments and CI failures
```

Claude will subscribe to events and notify you when:
- A reviewer leaves comments
- CI checks fail
- New commits are pushed

## Working with GitHub Issues

### Reading Issues

```
> What are the open issues in this repo?
> Show me issue #15
```

### Implementing an Issue

```
> Implement the feature described in issue #23
```

Claude will:
1. Read the issue description
2. Plan the implementation
3. Write the code
4. Create a commit (and optionally a PR)

### Creating Issues

```
> Create a GitHub issue for the bug I just found in the login flow
```

## CI/CD Integration

### Checking CI Status

```
> What's the CI status of this PR?
> Did the tests pass on the latest push?
```

### Fixing CI Failures

```
> The CI is failing on PR #42 — can you look at the logs and fix it?
```

Claude will:
1. Fetch the CI run logs
2. Identify the failing tests or build errors
3. Make the necessary fixes
4. Push a new commit

## Example: Full Workflow

Here's a complete workflow from issue to merged PR:

```
# 1. Start from an issue
> Look at issue #10 and implement it

# 2. Claude creates a branch, writes code, and commits
# ...

# 3. Create a PR
> Create a pull request for this branch

# 4. Address review comments
> Fix the review comments on the PR

# 5. Verify CI passes
> Check if CI is passing now

# 6. Done! The PR is ready to merge.
```

## Next Steps

Learn about all the commands and features available:

**[3. Commands and Features Reference →](03-commands-and-features.md)**
