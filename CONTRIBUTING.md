# Contributing

Thanks for helping improve GitHub Wrapped. Contributions should preserve the project's privacy-first behavior, factual grounding, portability, and welcoming tone.

## Before opening a change

- Search existing issues and pull requests for duplicates.
- For significant changes, open an issue first to agree on scope.
- Never include secrets, private repository content, customer information, or artwork without permission.
- Do not add analytics, telemetry, a backend, network calls, dependencies, or permission changes.
- Keep the root `SKILL.md` concise; put detailed guidance in a directly linked file under `references/`.
- Preserve both English and German quick-start documentation when changing user-facing behavior.

## Local checks

Run the repository checks that apply to your change:

```sh
python3 tests/validate.py
ruby tests/validate-frontmatter.rb
bash -n scripts/install.sh scripts/uninstall.sh tests/test-installers.sh
shellcheck scripts/install.sh scripts/uninstall.sh tests/test-installers.sh
bash tests/test-installers.sh
pwsh -NoProfile -File tests/test-installers.ps1
```

PowerShell checks are required for changes to `.ps1` files. Tests use isolated temporary directories and do not alter your personal skill installations.

## Pull requests

Explain the user-visible change, privacy implications, platforms tested, and any untested compatibility. Update relevant documentation and version references. Do not claim behavior or test results that you did not verify.

## License

By submitting a contribution, you agree that it is offered under the repository's MIT License.
