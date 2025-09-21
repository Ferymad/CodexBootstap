# Codex Bootstrap Template

This repository is a starter kit for bootstrapping new projects with the OpenAI Codex CLI,
Cursor integration, and supporting documentation. Clone it, run the bootstrap script, and
Codex will honor the bundled `AGENTS.md`, prompt templates, and configuration starters.

## Quick start
1. Install the Codex CLI 0.39.0 or newer (`npm install -g @openai/codex`).
2. Run `scripts/bootstrap-codex.sh` to copy template config files into `~/.codex/` (use
   `--dry-run` to preview actions; add `--force` to overwrite existing files).
3. Launch `codex` in this repo and run `/status` to confirm model, approval policy, and MCP
   server hints. Follow prompts in `AGENTS.md` for repo-specific expectations.
4. Open the repository in Cursor to share the same guidance and optional slash prompts.

## Repository layout
- `AGENTS.md` — root guidance applied to the entire repo; edit after cloning to reflect the
  project’s build/test conventions.
- `.codex/config.template.toml` — user-scope defaults; copy to `~/.codex/config.toml`.
- `.codex/prompts/` — reusable slash-command prompts (copied to `~/.codex/prompts/`).
- `docs/` — reference material on Codex operations, configuration, and IDE workflows.
- `scripts/bootstrap-codex.sh` — helper to install/update user-level Codex assets.

## Recommended next steps
- Customize `AGENTS.md` with build/test commands for the new project.
- Tailor `.codex/config.template.toml` for additional MCP servers or model overrides before
  running the bootstrap script.
- Extend `.codex/prompts/` with project-specific automation (e.g., `/tests`, `/review`).
- Keep `docs/` in sync with evolving processes so teammates and automation stay aligned.

For deeper guidance, start with `docs/Workspace_Operations_Handbook.md` and the Codex CLI &
Cursor guides in the same folder.
