#!/usr/bin/env bash
set -u

# Install each skill separately so other tools can keep their own entries.
repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
targets=(
  "$HOME/.agents/skills"
  "$HOME/.codex/skills"
  "$HOME/.claude/skills"
  "$HOME/.config/opencode/skills"
)
conflicts=0

for target in "${targets[@]}"; do
  if ! mkdir -p -- "$target"; then
    printf 'Cannot create directory: %s\n' "$target" >&2
    conflicts=1
    continue
  fi
  for skill in "$repo_dir"/*/SKILL.md; do
    [[ -f "$skill" ]] || continue
    source_dir=${skill%/SKILL.md}
    name=${source_dir##*/}
    link="$target/$name"
    if [[ -L "$link" && $(readlink -- "$link") == "$source_dir" ]]; then
      printf 'Already linked: %s\n' "$link"
    elif [[ -e "$link" || -L "$link" ]]; then
      printf 'Conflict, left unchanged: %s\n' "$link" >&2
      conflicts=1
    elif ln -s -- "$source_dir" "$link"; then
      printf 'Linked: %s -> %s\n' "$link" "$source_dir"
    else
      conflicts=1
    fi
  done
done

exit "$conflicts"
