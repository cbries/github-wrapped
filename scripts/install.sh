#!/usr/bin/env bash
set -euo pipefail

VERSION=1.0.0
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE_DIR="$(cd "$SCRIPT_DIR/.." && pwd -P)"

usage() {
  cat <<'EOF'
Usage: install.sh (--target copilot|claude|codex|SKILLS_DIR | --all)
                  [--dry-run] [--update] [--help]

Install the GitHub Wrapped skill without network access or elevated privileges.
SKILLS_DIR is a custom skills parent directory; github-wrapped/ is created in it.
EOF
}

fail() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

files=()
load_source_files() {
  [[ -f "$SOURCE_DIR/SKILL.md" ]] || fail "Missing source file: $SOURCE_DIR/SKILL.md"
  [[ -f "$SOURCE_DIR/agents/openai.yaml" ]] || fail "Missing source file: $SOURCE_DIR/agents/openai.yaml"
  [[ -d "$SOURCE_DIR/references" && ! -L "$SOURCE_DIR/references" ]] || fail "Missing or symlinked source directory: $SOURCE_DIR/references"
  [[ ! -L "$SOURCE_DIR/SKILL.md" && ! -L "$SOURCE_DIR/agents" && ! -L "$SOURCE_DIR/agents/openai.yaml" ]] || fail "Refusing symlinked source files or directories."
  files=(SKILL.md agents/openai.yaml)
  for file in "$SOURCE_DIR"/references/*.md; do
    [[ -f "$file" && ! -L "$file" ]] || fail "Invalid or symlinked reference: $file"
    files+=("${file#"$SOURCE_DIR/"}")
  done
  ((${#files[@]} >= 3)) || fail "No Markdown references found in $SOURCE_DIR/references"
}

file_hash() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    fail "A SHA-256 utility (sha256sum or shasum) is required."
  fi
}

managed_target() {
  [[ -d "$1" && ! -L "$1" && -f "$1/.github-wrapped-install" ]] || return 1
  [[ "$(head -n 1 "$1/.github-wrapped-install")" =~ ^github-wrapped-install[[:space:]][0-9]+\.[0-9]+\.[0-9]+$ ]] || return 1
  [[ -f "$1/.github-wrapped-manifest" && ! -L "$1/.github-wrapped-manifest" ]]
}

check_managed_paths() {
  local destination="$1" relative directory component path
  for relative in "${files[@]}"; do
    directory="$(dirname "$relative")"
    path="$destination"
    IFS='/' read -r -a components <<< "$directory"
    for component in "${components[@]}"; do
      [[ "$component" == "." ]] && continue
      path="$path/$component"
      [[ ! -L "$path" ]] || fail "Refusing symlinked managed directory: $path"
    done
    [[ ! -L "$destination/$relative" ]] || fail "Refusing symlinked managed file: $destination/$relative"
  done
}

is_current() {
  local destination="$1" relative
  managed_target "$destination" || return 1
  for relative in "${files[@]}"; do
    [[ -f "$destination/$relative" ]] || return 1
    cmp -s "$SOURCE_DIR/$relative" "$destination/$relative" || return 1
  done
}

target_bases=()
target_names=()
all=false
dry_run=false
update=false
target_seen=false

while (($#)); do
  case "$1" in
    --target)
      (($# >= 2)) || fail "--target requires copilot, claude, codex, or a directory."
      [[ "$all" == false && "$target_seen" == false ]] || fail "Use either one --target or --all."
      target_seen=true
      case "$2" in
        copilot) target_names=(copilot); target_bases=("${GITHUB_WRAPPED_HOME:-$HOME}/.copilot/skills") ;;
        claude) target_names=(claude); target_bases=("${GITHUB_WRAPPED_HOME:-$HOME}/.claude/skills") ;;
        codex) target_names=(codex); target_bases=("${GITHUB_WRAPPED_HOME:-$HOME}/.agents/skills") ;;
        *) target_names=(custom); target_bases=("$2") ;;
      esac
      shift 2
      ;;
    --all)
      [[ "$target_seen" == false && "$all" == false ]] || fail "--all cannot be combined with --target."
      all=true
      home="${GITHUB_WRAPPED_HOME:-$HOME}"
      target_names=(copilot claude codex)
      target_bases=("$home/.copilot/skills" "$home/.claude/skills" "$home/.agents/skills")
      shift
      ;;
    --dry-run) dry_run=true; shift ;;
    --update) update=true; shift ;;
    --help|-h) usage; exit 0 ;;
    *) fail "Unknown option: $1" ;;
  esac
done

[[ "$target_seen" == true || "$all" == true ]] || { usage >&2; exit 2; }
load_source_files

destinations=()
actions=()
for i in "${!target_bases[@]}"; do
  base="${target_bases[$i]}"
  [[ "$base" = /* ]] || base="$PWD/$base"
  destination="$base/github-wrapped"
  [[ ! -L "$destination" ]] || fail "Refusing symlink target: $destination"
  if [[ -e "$destination" ]]; then
    if managed_target "$destination"; then
      check_managed_paths "$destination"
      if is_current "$destination"; then
        actions+=(current)
      elif [[ "$update" == true ]]; then
        actions+=(update)
      else
        fail "The managed installation at '$destination' differs from this version. Back it up and use --update."
      fi
    elif [[ -d "$destination" ]]; then
      shopt -s nullglob dotglob
      entries=("$destination"/*)
      shopt -u nullglob dotglob
      if ((${#entries[@]} == 0)); then
        actions+=(fresh)
      else
        fail "Refusing to overwrite an unrecognized or non-directory target: $destination"
      fi
    else
      fail "Refusing to overwrite an unrecognized or non-directory target: $destination"
    fi
  else
    actions+=(fresh)
  fi
  destinations+=("$destination")
done

for i in "${!destinations[@]}"; do
  destination="${destinations[$i]}"
  action="${actions[$i]}"
  if [[ "$action" == current ]]; then
    printf 'Already current: %s\n' "$destination"
    continue
  fi
  if [[ "$dry_run" == true ]]; then
    printf 'Would %s install at: %s\n' "$action" "$destination"
    continue
  fi

  parent="$(dirname "$destination")"
  mkdir -p "$parent"
  if [[ "$action" == update ]]; then
    backup="${destination}.backup-$(date '+%Y%m%d%H%M%S')"
    suffix=0
    while [[ -e "$backup" ]]; do
      suffix=$((suffix + 1))
      backup="${destination}.backup-$(date '+%Y%m%d%H%M%S')-$suffix"
    done
    cp -pR "$destination" "$backup"
    printf 'Backup created: %s\n' "$backup"
  else
    mkdir "$destination"
  fi

  for relative in "${files[@]}"; do
    mkdir -p "$destination/$(dirname "$relative")"
    cp "$SOURCE_DIR/$relative" "$destination/$relative"
  done

  manifest_tmp="$destination/.github-wrapped-manifest.tmp.$$"
  : > "$manifest_tmp"
  for relative in "${files[@]}"; do
    printf '%s\t%s\n' "$(file_hash "$destination/$relative")" "$relative" >> "$manifest_tmp"
  done
  mv -f "$manifest_tmp" "$destination/.github-wrapped-manifest"
  printf 'github-wrapped-install %s\n' "$VERSION" > "$destination/.github-wrapped-install"
  printf 'Installed %s: %s\n' "${target_names[$i]}" "$destination"
done
