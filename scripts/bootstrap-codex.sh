#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<USAGE
Usage: ${0##*/} [--dry-run] [--force]
Copies template Codex config and prompts from this repo into ~/.codex/.
  --dry-run   Show actions without copying files
  --force     Overwrite existing files instead of skipping
USAGE
}

dry_run=0
force=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      dry_run=1
      ;;
    --force)
      force=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [[ -z "${HOME:-}" ]]; then
  echo "HOME is not set; aborting." >&2
  exit 1
fi

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "${script_dir}/.." && pwd)
src_dir="${repo_root}/.codex"
dst_dir="${HOME}/.codex"

log() { printf '%s\n' "$*"; }

copy_file() {
  local src="$1"
  local dst="$2"

  if [[ ! -f "$src" ]]; then
    log "Skipping missing template: ${src}"
    return
  fi

  if [[ -f "$dst" && $force -eq 0 ]]; then
    if cmp -s "$src" "$dst"; then
      log "Up-to-date: ${dst}"
    else
      log "Exists, skipping: ${dst} (use --force to overwrite)"
    fi
    return
  fi

  if [[ $dry_run -eq 1 ]]; then
    log "DRY-RUN: copy ${src} -> ${dst}"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    log "Copied ${src} -> ${dst}"
  fi
}

if [[ $dry_run -eq 0 ]]; then
  mkdir -p "$dst_dir"
fi

copy_file "${src_dir}/config.template.toml" "${dst_dir}/config.toml"

if [[ -d "${src_dir}/prompts" ]]; then
  while IFS= read -r -d '' prompt; do
    copy_file "$prompt" "${dst_dir}/prompts/$(basename "$prompt")"
  done < <(find "${src_dir}/prompts" -maxdepth 1 -type f -name '*.md' -print0)
fi

log "Done. Run 'codex' and execute /status to confirm settings."
