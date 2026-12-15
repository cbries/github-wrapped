# Changelog

Notable changes to GitHub Wrapped are documented here. This project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Changed

- Carousel slides are self-contained scenes without pipes, roads or other linear objects crossing page edges; visual checks flag any remaining edge problems.
- LinkedIn posts default to German and include a prose review, verified shareable highlights and an explanation of every image; English can be selected explicitly.

## [1.0.0] - 2026-12-15

### Added

- Portable Agent Skill for a personalized, illustrated GitHub year-in-review.
- Zero-install prompts and optional Bash and PowerShell installers.
- English and German quick-start documentation.
- Privacy, contribution, security, and example-submission guidance.
- Repository validation and isolated installer tests.
- LinkedIn sharing: `Share=linkedin` and `Output=carousel` (`Slides=2..6`, default 4) render the year as a left-to-right panorama in separately rendered 4:5 slides with matching seams and assemble a swipeable PDF locally; `Slides=1` gives one 4:5 image. The skill also checks the master at 400 px wide for mobile legibility.

### Security

- Default analysis includes only repositories the user is authorized to access and can process safely.
- No analytics, telemetry, backend, credential storage, or automatic publishing.
