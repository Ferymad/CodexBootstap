- First clone step: run `scripts/bootstrap-codex.sh --dry-run`, then rerun without `--dry-run`
  to copy `.codex` templates into `~/.codex/` (use `--force` only if you expect overwrites).
- Launch `codex` in this repository and execute `/status` before working; confirm model
  `gpt-5-codex`, approval policy, and that MCP server templates loaded correctly.
- Enable `/plan` when tasks impact more than one file or when automation will run longer than
  a couple of commands; keep the plan updated as steps finish.
- TODO: Replace the placeholder build/test/lint commands below with real project workflows
  once this template is cloned; delete the placeholder bullets afterwards.
- Build: `# TODO set project build command`
- Test: `# TODO set project test command`
- Lint: `# TODO set project lint command`
- Keep Markdown sources under 100 characters per line, update `docs/` when instructions
  change, and ensure Cursor + CLI share the same guidance before approving diffs.
