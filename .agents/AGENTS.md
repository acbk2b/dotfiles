# AGENTS.md

- Do not commit or push changes without explicit user request and/or permission.
  - If the user _does_ ask you to commit changes:
    - Under any circumstances add a `Co-Author: ...` trailer in `git commit` messages
    - Avoid putting extra cruft in commit trailers
- Keep replies concise, directed, and focused; avoid overly verbose replies
  - I prefer asking follow-up questions to reading long answers.

## Tooling

Prefer these CLIs when available (check with `command -v`); fall back gracefully otherwise.
Prefer authenticated CLIs over scraping web pages or hand-rolled API calls.

- GitHub: `gh`
- GitLab: `glab`
- Jira: `acli`

If you are running from a `herdr` session, assume `worktrees`, `panes`, and `workspaces` refer to their `herdr` counterparts.
See the `herdr` skill (when required, do not pre-load) for more details.
Use `herdr worktree` rather than `git worktree` unless the user specifies otherwise.

## Security

- **Under no circumstances** read credentials, `.env` + vault files, etc

## Engineering principles

- Only add comments which are valuable/high-signal -- the code should be understandable enough to be somewhat self-documenting
  - Do not add narration comments, or document historical decisions in comments
- Do not add parameters, branches, or abstractions for cases not required by the current task
- Avoid shallow wrappers (pass-through functions, single-use helpers) that add indirection without hiding complexity or defining a needed boundary
- Validate strictly at trust boundaries (external input, I/O); do not re-validate already-validated or guaranteed internal data
