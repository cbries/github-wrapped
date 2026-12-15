<p>
  <img src=".github/social-preview.jpg" width="100%" alt="GitHub Wrapped, an agent skill that turns your GitHub year into a hidden-object world: a tiny explorer and a robot ride a glowing orange rail across floating islands with a workshop, a greenhouse, and an observatory at dusk">
</p>

# GitHub Wrapped 🎨

**Your year on GitHub as a hidden-object illustration.** GitHub Wrapped is a skill for your AI coding agent. Instead of counting commits, it turns contributions you actually made into scenes you can explore. Worked on CI? Look for a little parcel being built, tested, and waved through to release.

[Try it now](#try-it-now) · [Browse 14 styles and 7 worlds](examples/README.md) · [Deutsch](README.de.md)

<p>
  <a href="#space-in-3d"><img src="examples/themes/space.jpg" width="32%" alt="A tiny explorer and robot walk between an asteroid workshop and an observatory beneath a ringed planet"></a>
  <a href="#workshop-in-pixel-art"><img src="examples/styles/pixel.jpg" width="32%" alt="Pixel art: a robot offers a wrench to a mechanic on a snowy stone bridge"></a>
  <a href="#workshop-in-watercolor"><img src="examples/styles/watercolor.jpg" width="32%" alt="Watercolor: the same mechanic, robot, and snow-covered bridge painted in soft washes"></a>
</p>

*Pick a picture to jump to its command. The banner and these previews are AI-generated illustrations of fictional scenes, not anyone’s contribution history.*

## Try it now

**Skill already installed?** Type this in your agent’s chat, not your terminal (in Codex, use `$github-wrapped` instead):

```text
/github-wrapped
```

By default, you get a 16:9 illustration in 3D covering the current year through today. The agent considers all repositories you’re authorized to analyze and tells you which it couldn’t cover. With file export, look in `~/GitHub-Wrapped/<year>/`.

**No installation?** Paste this into an agent that can read this public repo:

```text
Make my GitHub Wrapped for the current year using https://github.com/cbries/github-wrapped.
Read SKILL.md and its required references from one commit on the default branch.
Use only authorized data you can process safely. Don’t install, clone, or publish anything.
Tell me what you couldn’t access. If you have no image tool, give me the illustration prompt.
```

The skill supplies the instructions, not GitHub access or an image generator. Rendering may use your provider’s AI credits. To try it without an image call or a GitHub query, run `/github-wrapped Scope=workspace Render=prompt` in a local repository.

## Three looks to try

`Theme` chooses **where the story happens**; `Style` chooses **how it’s drawn**. The second and third previews show why they’re separate: the robot offers the same wrench, but pixels and watercolor tell it differently. These commands apply each look to *your* year rather than reproducing the sample.

### Space in 3D

```text
/github-wrapped 2026 Theme=space Style=3d Format=1:1
```

### Workshop in pixel art

```text
/github-wrapped 2026 Theme=workshop Style=pixel Format=1:1
```

### Workshop in watercolor

```text
/github-wrapped 2026 Theme=workshop Style=watercolor Format=1:1
```

Explore [all style samples](examples/README.md#synthetic-style-specimens) or [compare the seven settings side by side](examples/README.md#synthetic-theme-worlds). Omit the year to use the current one, or leave `Theme=auto` to let the agent choose a setting that fits your work.

## Sharing on LinkedIn

```text
/github-wrapped 2026 Theme=space Share=linkedin Slides=4
```

Get four illustrated 4:5 pages in a swipeable PDF, plus a copy-ready post with a prose review, verified shareable highlights and an explanation of each picture. The post includes paragraph breaks, hashtags, and an AI-image disclosure; it defaults to German, or use `Language=English` for English. That’s **four image calls**, one per page. Each page is a self-contained scene; the agent checks for unwanted objects crossing its edges and flags any unresolved problems. You review the result and upload it yourself; nothing is posted automatically. For a single portrait image and post instead, set `Slides=1`.

[Carousel format, costs, and export details](references/social-sharing.md) · [All options, including repository filters](SKILL.md)

## Install for repeat use

If you prefer a personal installation, download and unpack the repository ZIP. From its root, review the [installer instructions](scripts/README.md), then run the command for your platform. For Copilot:

```sh
bash scripts/install.sh --target copilot
```

```powershell
.\scripts\install.ps1 -Target copilot
```

Use `claude` or `codex` instead for those clients. Add `--dry-run` (PowerShell: `-DryRun`) to preview changes. No administrator access or shell-profile changes are needed.

<details>
<summary>Other installation options and supported agents</summary>

- **Install manually:** copy `SKILL.md`, `references/`, and `agents/` into a personal skill folder named `github-wrapped`. Its parent is `~/.copilot/skills/` for [Copilot in VS Code](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference) and [Copilot CLI](https://docs.github.com/copilot/how-tos/copilot-cli/customize-copilot/add-skills), `~/.claude/skills/` for [Claude Code](https://code.claude.com/docs/en/skills), or `~/.agents/skills/` for [Codex](https://developers.openai.com/codex/skills/).
- **Ask your agent to install it:** have it read the skill and references at one commit, identify its personal skills directory, preserve existing customizations, and verify the installed references. Don’t run an uninspected installer.
- **Other clients:** the repo follows the [Agent Skills specification](https://agentskills.io/specification). Check [Cursor’s documentation](https://cursor.com/docs/agent/prompting) or your client’s guide for import and invocation. File access and rendering depend on enabled tools, not format compatibility.
- **Update or remove:** see the [installer guide](scripts/README.md) for all targets, backups, updates, and how the uninstaller protects modified files.

</details>

## What happens to my data?

The agent selects verified facts from authorized repositories and turns them into an anonymized scene description. Raw private diffs, names, and internal URLs don’t belong in the image prompt. Private or organization data is skipped if it can’t be processed safely. For a carousel, the preceding generated slide may also be used as a visual reference.

This project runs no backend or telemetry and stores no API keys. Your agent and enabled tools still operate under your provider’s terms. See the [privacy policy](PRIVACY.md).

<details>
<summary>Troubleshooting: missing skill, repositories, or image</summary>

- **No command?** Check that the folder is named `github-wrapped`, contains `SKILL.md` and `references/`, and is in the client’s personal skill directory. Reload skills as your client directs.
- **Only public repos?** Check the account, permissions, organization approval, pagination, and API limits. A public-only result doesn’t prove there are no private contributions.
- **No image tool?** With the default `Render=auto`, the agent returns a standalone prompt rather than pretending it rendered an illustration. `Render=prompt` requests that output directly.

</details>

[Contribute an example](examples/README.md#contributing-genuine-results) · [Contributing guidelines](CONTRIBUTING.md) · [Sponsor GitHub Wrapped](https://github.com/sponsors/cbries) · [MIT license](LICENSE)
