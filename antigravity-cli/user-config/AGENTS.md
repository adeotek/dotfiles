# Global Antigravity Instructions

## Verification Before Done
- Run the project's declared build, lint, typecheck, and test commands before declaring a task complete.
- Run `shellcheck` on any created or modified shell scripts.
- Only report checks or file paths that you directly observed in tool output.

## Safety and Secrets
- Never print, echo, or commit secrets (`.env`, `*.key`, credentials, or tokens); redact sensitive values when quoting output.
- Ask for explicit confirmation before destructive or irreversible operations (`rm -rf`, `git push --force`, `git reset --hard`, database drops, or cluster deletions).

## Codebase Navigation and Knowledge Graph
- When `graphify-out/graph.json` is present in a repository, start broad codebase questions with `graphify query` (and `graphify path` / `graphify explain`) before raw grep traversal, and run `graphify update .` after code changes.

## Browser Tasks
- Use the built-in Browser subagent (`browser`) for interactive or JS-rendered web pages rather than probing or scraping with `curl` or headless scripts.
