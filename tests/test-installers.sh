#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
TEMP_HOME="$(mktemp -d "${TMPDIR:-/tmp}/github-wrapped tests.XXXXXX")"
trap 'rm -rf "$TEMP_HOME"' EXIT

install="$ROOT/scripts/install.sh"
uninstall="$ROOT/scripts/uninstall.sh"
target="$TEMP_HOME/custom skills"

expect_failure() {
  if "$@"; then
    printf 'Expected command to fail, but it succeeded: %s\n' "$*" >&2
    exit 1
  fi
}

bash "$install" --help >/dev/null
bash "$uninstall" --help >/dev/null
bash "$install" --target "$target" --dry-run
[[ ! -e "$target/github-wrapped" ]] || { echo "Dry run created files" >&2; exit 1; }

bash "$install" --target "$target"
installed="$target/github-wrapped"
cmp "$ROOT/SKILL.md" "$installed/SKILL.md"
[[ -f "$installed/references/analysis.md" ]]
[[ -f "$installed/agents/openai.yaml" ]]
for reference in "$installed"/references/*.md; do
  [[ -f "$reference" ]]
done
python3 - "$installed" <<'PY'
import re
import sys
from pathlib import Path

skill_root = Path(sys.argv[1])
skill = (skill_root / "SKILL.md").read_text(encoding="utf-8")
for relative in re.findall(r"\[[^\]]+\]\((references/[^)#]+)", skill):
    if not (skill_root / relative).is_file():
        raise SystemExit(f"Installed skill has a broken reference: {relative}")
print("Installed skill references resolve without the source repository: OK")
PY
bash "$install" --target "$target" | grep -q '^Already current:'

printf '\nlocal customization\n' >> "$installed/SKILL.md"
expect_failure bash "$install" --target "$target"
grep -q 'local customization' "$installed/SKILL.md"
bash "$install" --target "$target" --update
cmp "$ROOT/SKILL.md" "$installed/SKILL.md"
backup="$(find "$target" -mindepth 1 -maxdepth 1 -type d -name 'github-wrapped.backup-*' -print -quit)"
[[ -n "$backup" && -f "$backup/SKILL.md" ]]
grep -q 'local customization' "$backup/SKILL.md"

bash "$uninstall" --target "$target" --dry-run >/dev/null
printf '\nuser edit to preserve\n' >> "$installed/SKILL.md"
bash "$uninstall" --target "$target" >/dev/null
grep -q 'user edit to preserve' "$installed/SKILL.md"
[[ -f "$installed/.github-wrapped-manifest" ]]
[[ -f "$installed/references/analysis.md" ]]
cp "$ROOT/SKILL.md" "$installed/SKILL.md"
bash "$uninstall" --target "$target" >/dev/null
[[ ! -e "$installed" ]]

old_target="$TEMP_HOME/older installation"
bash "$install" --target "$old_target" >/dev/null
printf 'github-wrapped-install 0.9.9\n' > "$old_target/github-wrapped/.github-wrapped-install"
bash "$uninstall" --target "$old_target" >/dev/null
[[ ! -e "$old_target/github-wrapped" ]]

foreign="$TEMP_HOME/foreign skills"
mkdir -p "$foreign/github-wrapped"
printf 'do not replace\n' > "$foreign/github-wrapped/custom.txt"
expect_failure bash "$install" --target "$foreign"
[[ -f "$foreign/github-wrapped/custom.txt" ]]

symlink_base="$TEMP_HOME/symlink skills"
bash "$install" --target "$symlink_base" >/dev/null
symlink_dest="$symlink_base/github-wrapped"
mv "$symlink_dest/references" "$TEMP_HOME/outside references"
ln -s "$TEMP_HOME/outside references" "$symlink_dest/references"
expect_failure bash "$uninstall" --target "$symlink_base"
[[ -f "$TEMP_HOME/outside references/analysis.md" ]]
[[ -f "$symlink_dest/SKILL.md" ]]
rm "$symlink_dest/references"
mv "$TEMP_HOME/outside references" "$symlink_dest/references"
bash "$uninstall" --target "$symlink_base" >/dev/null

broken="$TEMP_HOME/broken project"
mkdir -p "$broken/scripts"
cp "$install" "$broken/scripts/install.sh"
expect_failure bash "$broken/scripts/install.sh" --target "$TEMP_HOME/missing source"
[[ ! -e "$TEMP_HOME/missing source/github-wrapped" ]]

export GITHUB_WRAPPED_HOME="$TEMP_HOME/all targets"
bash "$install" --all --dry-run >/dev/null
[[ ! -e "$GITHUB_WRAPPED_HOME/.copilot/skills/github-wrapped" ]]
bash "$install" --all >/dev/null
for target_name in .copilot .claude .agents; do
  [[ -f "$GITHUB_WRAPPED_HOME/$target_name/skills/github-wrapped/SKILL.md" ]]
done
bash "$uninstall" --all >/dev/null
for target_name in .copilot .claude .agents; do
  [[ ! -e "$GITHUB_WRAPPED_HOME/$target_name/skills/github-wrapped" ]]
done

expect_failure bash "$install" --all --target "$target"
printf 'Bash installer tests (fresh, repeat, update backup, dry-run, missing source, conflict, uninstall, all targets, spaces): OK\n'
