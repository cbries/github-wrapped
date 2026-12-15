# Optional installers

The installer scripts copy only `SKILL.md`, `references/*.md`, and `agents/openai.yaml`. They make no network requests, install no software, edit no agent settings or shell profiles, and require no administrator privileges. Review the scripts before running them.

## Personal destinations

| Target | Personal skill directory |
|---|---|
| `copilot` | `~/.copilot/skills/github-wrapped/` |
| `claude` | `~/.claude/skills/github-wrapped/` |
| `codex` | `~/.agents/skills/github-wrapped/` |

These are the current documented personal locations for GitHub Copilot, Claude Code, and OpenAI Codex. The project-level directories are different and are not modified by these scripts. Confirm the current official product docs before use.

## Install

```sh
bash scripts/install.sh --help
bash scripts/install.sh --target copilot
bash scripts/install.sh --target claude --dry-run
bash scripts/install.sh --target codex --update
bash scripts/install.sh --all
bash scripts/install.sh --target "/path/to/personal skills"
```

PowerShell parameters use named switches:

```powershell
.\scripts\install.ps1 -Help
.\scripts\install.ps1 -Target copilot -DryRun
.\scripts\install.ps1 -Target codex -Update
.\scripts\install.ps1 -All
.\scripts\install.ps1 -Target "/path/to/personal skills"
```

`--target` / `-Target` accepts `copilot`, `claude`, `codex`, or a custom **skills parent directory**. The installer adds a `github-wrapped/` folder below it. `--all` / `-All` installs to the three documented locations; it cannot be combined with a custom target. `--dry-run` makes no changes. Repeat installation is safe; an existing current installation is left untouched.

If a target exists but is not recognized as a GitHub Wrapped installation, the script refuses to overwrite it. Changed installations require the explicit `--update` / `-Update` option. Before updating, the script creates a timestamped sibling backup of the complete skill folder. It only writes files included in the distribution; unrelated files in the target remain untouched.

## Uninstall

```sh
bash scripts/uninstall.sh --help
bash scripts/uninstall.sh --target copilot
bash scripts/uninstall.sh --all --dry-run
```

```powershell
.\scripts\uninstall.ps1 -Help
.\scripts\uninstall.ps1 -Target copilot
.\scripts\uninstall.ps1 -All -DryRun
```

The uninstaller acts only on a target bearing the install marker and a valid manifest. It checks all managed files before removing anything. If any managed file was changed, the complete installation is left untouched for manual review. Otherwise, managed files are removed; untracked files are preserved, and leftover directories are removed only if empty. Review output before confirming.

For isolated tests only, `GITHUB_WRAPPED_HOME` can override the home directory used to resolve the three standard targets. Do not set it to a directory containing files you do not intend to test.
