# GitHub Wrapped 🎨

**Your code. Your year. Your story.**

Turn your GitHub history into a personalized illustrated world in one prompt.

## Try it now

Copy this into an AI agent that can read this public GitHub repository:

```text
Create my personal GitHub Wrapped for the current year using the skill at
https://github.com/cbries/github-wrapped.

Read SKILL.md and the references it requires from the current default branch.
Use one consistent commit for all files. Check your actual GitHub, privacy,
image-generation, preview, and export capabilities, then follow the skill.
Include every repository I am authorized to analyze, including private and
organization repositories when the environment permits safe processing.
Do not install anything, clone the repository, expose private details, or
publish the result. If you cannot safely access the skill or private data,
explain the limitation and offer the ZIP/manual alternative.
```

For German, paste:

```text
Erstelle mein persönliches GitHub Wrapped für das laufende Jahr mit dem Skill
unter https://github.com/cbries/github-wrapped.

Lies SKILL.md und alle dort benötigten Referenzen vom aktuellen Default-Branch
und verwende für alle Dateien denselben Commit-Stand. Prüfe deine tatsächlich
verfügbaren GitHub-, Datenschutz-, Bildgenerierungs-, Vorschau- und
Exportmöglichkeiten und befolge dann den Skill. Beziehe alle Repositories ein,
die ich analysieren lassen darf, einschließlich privater und Organisations-
Repositories, sofern die Umgebung eine sichere Verarbeitung erlaubt.
Installiere nichts, klone das Repository nicht, gib keine privaten Details
preis und veröffentliche das Ergebnis nicht. Falls der sichere Zugriff auf
Skill oder private Daten nicht möglich ist, erkläre die Einschränkung und
biete ZIP- oder manuelle Nutzung an.
```

The agent must have a way to read GitHub files. Repository access and native image generation depend on the agent, account, organization policy, and enabled tools; they are not supplied by this project.

## What is GitHub Wrapped?

GitHub Wrapped transforms evidence of your own software contributions into one coherent, funny, detailed hidden-object illustration. Think connected miniature worlds, seasonal journeys, tiny technical stories, running gags, and a findable Easter egg—not a statistics dashboard.

The skill analyzes authorized repositories, then passes only an anonymized visual scene description to image generation. Private data is included only when your environment authorizes it and can process it safely. Unsupported events are never invented.

## Quick start

### Zero-install use

Use the prompt above in an agent with authorized repository-reading access. No clone, account, backend, database, Docker, Python, npm, or project-specific service is required.

### Agent-assisted installation

Paste this into your agent:

```text
Install the GitHub Wrapped Agent Skill for your current environment from
https://github.com/cbries/github-wrapped.

Inspect the repository and current default branch first. Read SKILL.md and all
referenced files from one consistent commit. Identify the correct personal
skills directory for this agent, then install only the skill and its required
references. Preserve existing files and customizations; do not overwrite
conflicts or change other projects or global configuration. Verify every
installed reference and report the invocation syntax. Do not run an
uninspected installer script or request administrator access.
```

### Manual installation

Download the repository ZIP and copy the complete skill folder contents (`SKILL.md`, `references/`, and `agents/`) into the applicable personal skills directory. Alternatively, inspect and run the optional platform installer:

```sh
bash scripts/install.sh --target copilot
bash scripts/install.sh --target claude
bash scripts/install.sh --target codex
bash scripts/install.sh --all
```

PowerShell:

```powershell
.\scripts\install.ps1 -Target copilot
.\scripts\install.ps1 -All
```

Installers are optional, make no shell-profile changes, and never require elevated privileges. Review [the full installation and removal behavior](scripts/README.md) before use. To preview changes add `--dry-run` (PowerShell: `-DryRun`); updates require `--update` (`-Update`). Uninstall with `scripts/uninstall.sh` or `scripts/uninstall.ps1`.

## Example gallery

The [`examples/`](examples/) gallery includes synthetic style specimens—not personalized GitHub Wrapped results—and explains how to contribute genuine, permission-cleared work.

## How it works

1. The agent checks available tools, authorization, privacy boundaries, and output options.
2. It inventories authorized repositories and checks coverage before selecting verified personal contributions.
3. It turns safe, anonymized facts into a connected illustrated story.
4. It generates one image if a permitted renderer exists, or uses the documented fallback when explicitly configured.
5. It reports real coverage gaps and saves no data to project servers.

The agent does not run code from analyzed repositories, change GitHub data, or publish artwork.

## Supported AI agents

The skill follows the open [Agent Skills specification](https://agentskills.io/specification). A supported skill format does **not** guarantee GitHub access or an image tool.

| Environment | Skill format / personal directory | GitHub analysis | Native image generation | Prompt fallback |
|---|---|---|---|---|
| GitHub Copilot in VS Code | Supported; `~/.copilot/skills/` | Requires an authorized GitHub connection/tool | Depends on enabled agent tools | Yes |
| GitHub Copilot CLI | Supported; `~/.copilot/skills/` | Requires authorized CLI/MCP access | Depends on enabled tools | Yes |
| Claude Code | Supported; `~/.claude/skills/` | Requires configured authorized tools | Depends on enabled tools | Yes |
| OpenAI Codex CLI / IDE | Supported; `~/.agents/skills/` | Requires configured authorized tools | Depends on enabled tools | Yes |
| Cursor | Skill import and invocation features exist; see [current Cursor docs](https://cursor.com/docs/agent/prompting). Global installation path and full reference behavior are not verified here. | Depends on configured access | Depends on enabled tools | Yes |
| Other Agent Skills clients | Format compatibility only; not individually tested | Client-specific | Client-specific | Yes |

Supported skill directories and syntax change. Confirm the current official [VS Code reference](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference), [GitHub Copilot CLI guide](https://docs.github.com/copilot/how-tos/copilot-cli/customize-copilot/add-skills), [Claude Code skills guide](https://code.claude.com/docs/en/skills), [Codex skills guide](https://developers.openai.com/codex/skills/), or your agent's documentation. In VS Code, Copilot CLI, Claude Code, and Cursor, invoke `/github-wrapped`; in Codex use `$github-wrapped`. Otherwise paste the zero-install prompt.

## Usage and parameters

Examples (aliases are accepted):

```text
/github-wrapped
/github-wrapped 2026
/github-wrapped 2026 Scope=all Style=3d Format=16:9
/github-wrapped 2026 Scope=org Organizations=org-a,org-b Exclude=org-a/demo
/github-wrapped 2026 Scope=workspace Style=comic Seasons=false
/github-wrapped 2026 Theme=space Style=3d
/github-wrapped 2026 Share=linkedin
/github-wrapped 2026 Output=carousel Slides=5
```

Defaults are the current calendar year through today, all authorized repositories, a 3D hidden-object world, 16:9, high detail, seasons and humor enabled, strict privacy, and automatic language/render/output selection. Every option is optional; German and English names are accepted.

See [the skill](SKILL.md) and its linked references for the full option set and all 14 supported styles: 3d, comic, isometric, pixel, watercolor, blueprint, retro, cyberpunk, christmas, miniature, clay, sketch, fantasy, and steampunk. Changing the style preserves the underlying story.

Choose a separate `Theme` for the story world: `workshop`, `space`, `city`, `garden`, `harbor`, `fantasy-expedition`, or `creative-campus`; `Theme=auto` selects a fitting setting from verified themes. Theme changes the metaphorical setting, not the visual style or evidence. See the [synthetic theme previews](examples/README.md#synthetic-theme-worlds).

### Sharing on LinkedIn

A 16:9 hidden-object world shrinks to a small card in the LinkedIn feed: the route, year sign, and big gags survive, but small scenes and the hidden object do not. For a swipeable post, `Share=linkedin` (or `Output=carousel`) tells the year as a left-to-right panorama instead: `Slides` (default 4, one per quarter) separately rendered 4:5 slides along one continuous route, assembled into a PDF at 1080 × 1350 px per page. It is not a zoomed picture cut into tiles. `Slides=1` gives one single 4:5 image.

A LinkedIn carousel is a PDF uploaded as a document post; no special feature is needed. The panorama uses one image call per slide, which can consume more AI credits than a single image. The skill never posts anything. Details, limits, and sources: [social sharing](references/social-sharing.md).

The skill also supplies a copy-ready LinkedIn post with hashtags and an AI-image disclosure. It checks each carousel seam for position and direction; independently generated panels may still fail that check and are then identified as a draft rather than described as seamless.

## Privacy

This project has no account system, backend, telemetry, analytics, or project-operated network service. It does not store API keys. Repository data stays subject to the permissions and processing terms of your AI provider and enabled tools; cloud inference may send prompts to that provider. Private and organization data must not be used unless the environment permits it and provides a safe processing path. Review [PRIVACY.md](PRIVACY.md) before use. No blanket legal or GDPR compliance guarantee is made.

## Requirements and AI costs

- An Agent Skills-compatible agent, or a way to read and follow the Markdown instructions.
- Authorized access to the repositories you choose to analyze.
- For a finished illustration, an enabled image-generation tool; if unavailable, use the skill's explicit prompt-only option.
- Optional installer: Bash on Linux/macOS, or PowerShell on Windows.

Image generation may consume paid AI credits or be subject to your provider's plan and limits. Check provider pricing before rendering.

## Troubleshooting

- **Skill does not appear:** verify the folder is named `github-wrapped`, the skill directory contains `SKILL.md` and `references/`, and the client supports Agent Skills. Restart or reload skills as documented by that client.
- **Private or organization repositories are missing:** confirm the selected account, granted repository access, organization SSO/app approval, pagination, and rate limits. The agent must report incomplete coverage; a public-only result is not proof of no private repositories.
- **No image is produced:** native image generation is not included or guaranteed. Follow the skill's prompt-only fallback; do not treat a generic graphic as the requested artwork.
- **Installer refuses an existing path:** it protects an unrecognized or customized installation. Inspect it, back it up yourself, or explicitly use the supported update option.
- **Uninstall leaves files behind:** if any managed file changed, the complete installation is deliberately left intact; untracked files are also preserved. See [installer documentation](scripts/README.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Please do not submit private data, customer information, or artwork without permission.

## Sponsoring

If GitHub Wrapped made your year in code a little more fun, you can [support the project on GitHub Sponsors](https://github.com/sponsors/cbries).

## License

MIT. See [LICENSE](LICENSE).
