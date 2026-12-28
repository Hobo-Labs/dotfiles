#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
export HOME
HOME="$(mktemp -d)"
trap 'rm -rf "$HOME"' EXIT
mkdir -p "$HOME/.agents/skills/qa" "$HOME/.claude/skills"
ln -s missing "$HOME/.claude/skills/qa"
for pass in 1 2; do
	bash "$root/scripts/install-skills.sh"
	[[ ! -L "$HOME/.agents/skills/qa" && -d "$HOME/.agents/skills/qa" ]]
	[[ "$(readlink "$HOME/.claude/skills/qa")" == missing ]]
	for skill in "$root"/skills/*; do
		[[ -f "$skill/SKILL.md" ]]
		[[ "${skill##*/}" != qa ]] || continue
		for client in .agents .claude; do
			[[ "$HOME/$client/skills/${skill##*/}" -ef "$skill" ]]
		done
	done
done
