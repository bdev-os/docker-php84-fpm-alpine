# Changelog

Todos los cambios notables de este proyecto se documentan en este archivo.

El formato se basa en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el proyecto sigue [Versionado Semántico](https://semver.org/lang/es/).

## [Unreleased]

## [8.4.0] - 2026-12-30

### Agregado

- Imagen base `php:8.4-fpm-alpine` con soporte multiarquitectura (`linux/amd64` y `linux/arm64`).
- Herramientas `git`, `curl`, `zip`, `unzip`, `fcgi` y Composer 2.
- Extensiones PHP compiladas: `pdo_mysql`, `mbstring`, `exif`, `pcntl`, `bcmath`, `gd`, `intl`, `zip` y `opcache`.
- Configuración inicial de OPcache en `docker/conf.d/opcache.ini`.
- Script de arranque `docker/entrypoint.sh`.
- `HEALTHCHECK` FastCGI sobre `127.0.0.1:9000/ping`.
- Automatización de publicación en Docker Hub mediante `.github/workflows/publish.yml`.
- Automatización de integración continua en Pull Requests mediante `.github/workflows/ci.yml`.
- Documentación bilingüe (`README.md` y `README.en.md`), guía de contribución, política de seguridad y configuración de Dependabot.

[Unreleased]: https://github.com/bracodev/php84-fpm-alpine/compare/v8.4.0...HEAD
[8.4.0]: https://github.com/bracodev/php84-fpm-alpine/releases/tag/v8.4.0