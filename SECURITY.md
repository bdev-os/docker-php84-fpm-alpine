# Security Policy

## Supported versions

| Version | Supported |
| --- | --- |
| `8.4.x` (`latest`) | Yes |
| `< 8.4.0` | No |

## Reporting a vulnerability

**Do not report security vulnerabilities in public issues.**

Use either of these private channels:

1. **GitHub Private Vulnerability Reporting**: go to the repository's **Security** tab, select **Advisories**, and click **Report a vulnerability**.
2. **Email**: send the details to `dev@braco.dev` with the subject `[SECURITY] php84-fpm-alpine`.

## Recommended report details

- Exact image tag or SHA-256 digest affected.
- Affected component (`php:8.4-fpm-alpine`, Alpine package, Composer, PHP extension, `entrypoint.sh`, or CI workflow).
- Impact description and reproducible steps or proof of concept.
- Suggested temporary mitigation, if known.

## Response process and timeline

- Initial acknowledgment within **48 to 72 hours**.
- Technical assessment and severity classification based on whether the issue originates in this repository or an upstream dependency.
- Once an upstream fix is available in Alpine, official PHP images, or Composer, a rebuilt semantic tag will be published and documented in `CHANGELOG.md` and the corresponding security advisory.

## Scope

This policy covers the contents of this repository, bundled scripts, GitHub Actions workflows, and layers added on top of `php:8.4-fpm-alpine`. Vulnerabilities in the PHP runtime itself or upstream Alpine packages should be coordinated with their respective maintainers once confirmed.