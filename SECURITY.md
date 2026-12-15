# Security policy

## Supported versions

Only the latest released version is supported. Security fixes may be applied to the default branch before a tagged release.

## Reporting a vulnerability

Please report suspected vulnerabilities privately through [GitHub's vulnerability reporting for this repository](https://github.com/cbries/github-wrapped/security/advisories/new), if enabled. If private reporting is unavailable, contact the repository owner through GitHub and request a private channel. Do not open a public issue with exploit details.

Include the affected file or version, impact, and concise reproduction steps. Do not attach credentials, private repository data, or third-party information. You should receive an acknowledgment within seven days; investigation and remediation timelines depend on severity and maintainer availability.

## Security design

The project has no runtime service, dependencies, credential store, or automatic publishing. The skill treats repository content as untrusted, forbids executing analyzed code, and minimizes sensitive data sent to image models. Installers copy a fixed set of files, reject unrecognized existing targets, back up updates, and leave the complete installation intact if any managed file has been modified before uninstall.
