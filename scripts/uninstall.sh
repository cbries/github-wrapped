#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: uninstall.sh (--target copilot|claude|codex|SKILLS_DIR | --all)
                    [--dry-run] [--help]

Remove unchanged files from a marked GitHub Wrapped installation only.
Modified and untracked files are preserved.
EOF
}
fail() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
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
valid_relative_path() {
  [[ "$1" == "SKILL.md" || "$1" == "agents/openai.yaml" || "$1" =~ ^references/[A-Za-z0-9._-]+\.md$ ]]
}

target_bases=()
target_names=()
all=false
dry_run=false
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
    --help|-h) usage; exit 0 ;;
    *) fail "Unknown option: $1" ;;
  esac
done
[[ "$target_seen" == true || "$all" == true ]] || { usage >&2; exit 2; }

destinations=()
for base in "${target_bases[@]}"; do
  [[ "$base" = /* ]] || base="$PWD/$base"
  destinations+=("$base/github-wrapped")
done

for i in "${!destinations[@]}"; do
  destination="${destinations[$i]}"
  [[ ! -L "$destination" ]] || fail "Refusing symlink target: $destination"
  [[ -d "$destination" ]] || { printf 'Not installed: %s\n' "$destination"; continue; }
  [[ -f "$destination/.github-wrapped-install" && ! -L "$destination/.github-wrapped-install" ]] || fail "No valid GitHub Wrapped marker at '$destination'."
  [[ "$(head -n 1 "$destination/.github-wrapped-install")" =~ ^github-wrapped-install[[:space:]][0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "Unrecognized install version at '$destination'."
  manifest="$destination/.github-wrapped-manifest"
  [[ -f "$manifest" && ! -L "$manifest" ]] || fail "Missing or invalid install manifest at '$destination'."

  entries=()
  while IFS=$'\t' read -r hash relative; do
    [[ "$hash" =~ ^[a-fA-F0-9]{64}$ ]] || fail "Invalid hash in manifest at '$destination'."
    valid_relative_path "$relative" || fail "Unsafe path in manifest at '$destination'."
    entries+=("$hash"$'\t'"$relative")
  done < "$manifest"
  ((${#entries[@]} > 0)) || fail "Empty manifest at '$destination'."

  for entry in "${entries[@]}"; do
    relative="${entry#*$'\t'}"
    path="$destination/$relative"
    parent="$destination"
    directory="$(dirname "$relative")"
    IFS='/' read -r -a components <<< "$directory"
    for component in "${components[@]}"; do
      [[ "$component" == "." ]] && continue
      parent="$parent/$component"
      [[ ! -L "$parent" ]] || fail "Refusing symlinked managed directory: $parent"
    done
    [[ ! -L "$path" ]] || fail "Refusing symlinked managed file: $path"
  done

  modified=()
  for entry in "${entries[@]}"; do
    hash="${entry%%$'\t'*}"
    relative="${entry#*$'\t'}"
    path="$destination/$relative"
    if [[ -f "$path" ]]; then
      if [[ "$(file_hash "$path")" != "$hash" ]]; then
        modified+=("$path")
      fi
    fi
  done

  if ((${#modified[@]} > 0)); then
    for path in "${modified[@]}"; do
      printf 'Preserving modified file: %s\n' "$path"
    done
    printf 'No files removed; restore or back up modified files first: %s\n' "$destination"
    continue
  fi

  for entry in "${entries[@]}"; do
    relative="${entry#*$'\t'}"
    path="$destination/$relative"
    if [[ -f "$path" ]]; then
      if [[ "$dry_run" == true ]]; then
        printf 'Would remove: %s\n' "$path"
      else
        rm "$path"
        printf 'Removed: %s\n' "$path"
      fi
    fi
  done

  if [[ "$dry_run" == true ]]; then
    printf 'Would remove install marker and manifest: %s\n' "$destination"
  else
    rm "$manifest" "$destination/.github-wrapped-install"
    rmdir "$destination/references" "$destination/agents" "$destination" 2>/dev/null || true
    printf 'Uninstalled %s: %s\n' "${target_names[$i]}" "$destination"
  fi
done
