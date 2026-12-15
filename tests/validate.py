#!/usr/bin/env python3
"""Validate project metadata, version alignment, skill references, and Markdown links."""

from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
errors: list[str] = []


def fail(message: str) -> None:
    errors.append(message)


skill_path = ROOT / "SKILL.md"
skill = skill_path.read_text(encoding="utf-8")
frontmatter = re.match(r"\A---\r?\n(.*?)\r?\n---(?:\r?\n|$)", skill, re.S)
if not frontmatter:
    fail("SKILL.md is missing YAML frontmatter")
else:
    name = re.search(r"(?m)^name:\s*['\"]?([a-z0-9-]+)['\"]?\s*$", frontmatter.group(1))
    description = re.search(r"(?m)^description:\s*(\S.*)$", frontmatter.group(1))
    if not name or name.group(1) != ROOT.name:
        fail("SKILL.md name must match the installed skill directory name")
    if not description or len(description.group(1)) > 1024:
        fail("SKILL.md needs a non-empty description of at most 1024 characters")
    if not re.search(r"(?m)^license:\s*MIT\s*$", frontmatter.group(1)):
        fail("SKILL.md must identify the MIT license")

version_match = re.search(r'(?m)^  version:\s*["\']?([0-9]+\.[0-9]+\.[0-9]+)["\']?\s*$', skill)
if not version_match:
    fail("SKILL.md metadata.version is missing")
else:
    version = version_match.group(1)
    changelog = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    if f"## [{version}]" not in changelog:
        fail(f"CHANGELOG.md does not contain version {version}")
    for relative, pattern in (
        ("scripts/install.sh", r"^VERSION=([0-9]+\.[0-9]+\.[0-9]+)$"),
        ("scripts/install.ps1", r"^\$Version = '([0-9]+\.[0-9]+\.[0-9]+)'$"),
    ):
        contents = (ROOT / relative).read_text(encoding="utf-8")
        match = re.search(pattern, contents, re.M)
        if not match or match.group(1) != version:
            fail(f"{relative} version does not match {version}")

for relative in (
    "SKILL.md",
    "README.md",
    "README.de.md",
    "LICENSE",
    "CHANGELOG.md",
    "CONTRIBUTING.md",
    "SECURITY.md",
    "PRIVACY.md",
    ".github/workflows/validate.yml",
    "agents/openai.yaml",
    "references/analysis.md",
    "references/image-generation.md",
    "references/privacy.md",
    "references/seasonal-scenes.md",
    "references/social-sharing.md",
    "references/storytelling.md",
    "references/visual-styles.md",
    "references/visual-metaphors.md",
    "scripts/install.sh",
    "scripts/install.ps1",
    "scripts/uninstall.sh",
    "scripts/uninstall.ps1",
    "examples/README.md",
):
    if not (ROOT / relative).is_file():
        fail(f"Required file is missing: {relative}")

for reference in re.findall(r"\[[^\]]+\]\((references/[^)#]+)", skill):
    if not (ROOT / unquote(reference)).is_file():
        fail(f"SKILL.md references a missing file: {reference}")

link_pattern = re.compile(r"(?<!!)\[[^\]]+\]\(([^)]+)\)")
for markdown in ROOT.rglob("*.md"):
    if ".git" in markdown.parts:
        continue
    content = markdown.read_text(encoding="utf-8")
    for raw_target in link_pattern.findall(content):
        target = raw_target.split(maxsplit=1)[0].strip("<>")
        parsed = urlsplit(target)
        if parsed.scheme or parsed.netloc or target.startswith("#"):
            continue
        path = unquote(parsed.path)
        if not path:
            continue
        resolved = (markdown.parent / path).resolve()
        if not resolved.exists():
            fail(f"Broken Markdown link in {markdown.relative_to(ROOT)}: {target}")

license_text = (ROOT / "LICENSE").read_text(encoding="utf-8")
if "Copyright (c) 2026 Dr. Christian Benjamin Ries" not in license_text:
    fail("LICENSE has an incorrect copyright line")
if "MIT License" not in license_text:
    fail("MIT license text is missing")

workflow = (ROOT / ".github/workflows/validate.yml").read_text(encoding="utf-8")
if "permissions:\n  contents: read" not in workflow:
    fail("CI must use read-only repository permissions")

if errors:
    print("\n".join(f"ERROR: {error}" for error in errors), file=sys.stderr)
    raise SystemExit(1)

print("Project metadata, versions, required files, skill references, Markdown links, and MIT license: OK")
