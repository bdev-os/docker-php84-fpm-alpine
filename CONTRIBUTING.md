# Contributing Guide

[Español](./CONTRIBUTING.es.md) | **English**

Thank you for contributing to **php84-fpm-alpine**. To keep the image lightweight, stable, and predictable, please follow these guidelines before opening an issue or Pull Request.

## Local requirements

- Docker with `buildx` support.
- `make` installed.
- A POSIX-compatible shell (`sh` / `bash`).

## Workflow

1. Fork the repository and create a branch from `main`.
2. Copy `.env.example` to `.env` if you want to customize the namespace, image name, or tag locally.
3. Keep changes focused and avoid adding extensions without a broad use case.
4. If you install Alpine `*-dev` packages to compile an extension, remove them with `apk del --no-cache` in the same `RUN` layer in `Dockerfile`.
5. Run the build and verification checks before pushing your branch:

```bash
make build
make verify
```

6. Open a Pull Request targeting `main` and complete the checklist in `.github/pull_request_template.md`.

## Commit convention

This repository uses **Conventional Commits** with gitmoji:

- `✨ feat:` new extension, capability, or supported tag.
- `🐛 fix:` bug fix in `Dockerfile`, `entrypoint.sh`, or PHP configuration.
- `📝 docs:` updates to `README.md`, `README.es.md`, `CHANGELOG.md`, or guides.
- `👷 ci:` changes to GitHub Actions workflows or Dependabot.
- `🔧 chore:` general maintenance and repository configuration files.

## Documentation and versioning

- Record any user-facing change under `[Unreleased]` in `CHANGELOG.md`.
- Whenever extensions, tools, ports, variables, or usage change, update both `README.md` and `README.es.md` (and both `CONTRIBUTING` files when changing contribution rules).
- Never commit secrets, `.env` files, or credentials.