#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
for directory in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
	mkdir -p "$directory"
	for skill in "$root"/skills/*; do
		[[ -f "$skill/SKILL.md" ]] || continue
		target="$directory/${skill##*/}"
		if [[ -e "$target" || -L "$target" ]]; then
			[[ "$target" -ef "$skill" ]] || printf 'Preserving %s\n' "$target"
			continue
		fi
		ln -s "$skill" "$target"
	done
done
