# PHP 8.4-FPM Alpine

[![Docker Image Version](https://img.shields.io/docker/v/bracodev/php84-fpm-alpine?sort=semver&label=version)](https://hub.docker.com/r/bracodev/php84-fpm-alpine)
[![Docker Pulls](https://img.shields.io/docker/pulls/bracodev/php84-fpm-alpine)](https://hub.docker.com/r/bracodev/php84-fpm-alpine)
[![Image Size](https://img.shields.io/docker/image-size/bracodev/php84-fpm-alpine/latest)](https://hub.docker.com/r/bracodev/php84-fpm-alpine/tags)
[![PHP 8.4](https://img.shields.io/badge/PHP-8.4-777BB4?logo=php&logoColor=white)](https://www.php.net/)
[![Alpine Linux](https://img.shields.io/badge/Alpine-Linux-0D597F?logo=alpinelinux&logoColor=white)](https://alpinelinux.org/)
[![License: MIT](https://img.shields.io/badge/license-MIT-34d399)](./LICENSE)

[Español](./README.es.md) | **English**

Lightweight **PHP 8.4-FPM on Alpine Linux** base image built for APIs, microservices, and Laravel applications. Ships with Composer 2, production-ready compiled extensions, baseline OPcache tuning, a flexible `entrypoint`, and a built-in FastCGI `HEALTHCHECK`.

## Supported tags and architectures

| Tag | Description | Architectures |
| --- | --- | --- |
| `latest` | Latest stable release built from the default branch | `linux/amd64`, `linux/arm64` |
| `8.4` | Latest revision in the PHP 8.4 series | `linux/amd64`, `linux/arm64` |
| `8.4.0` | Immutable version pinned by semantic tag | `linux/amd64`, `linux/arm64` |

## What is included

- **Base image**: `php:8.4-fpm-alpine`
- **Tools**: `git`, `curl`, `zip`, `unzip`, `fcgi`, `composer` (v2)
- **Working directory**: `/var/www/html`
- **Exposed port**: `9000` (PHP-FPM)
- **Entrypoint**: `/usr/local/bin/docker-entrypoint.sh`
- **OPcache configuration**: `/usr/local/etc/php/conf.d/zz-opcache.ini`
- **Healthcheck**: FastCGI probe via `cgi-fcgi` against `127.0.0.1:9000/ping`

### Installed PHP extensions

| Extension | Common purpose |
| --- | --- |
| `pdo_mysql` | MySQL and MariaDB connectivity via PDO |
| `mbstring` | Multibyte string handling (UTF-8) |
| `exif` | Image metadata parsing |
| `pcntl` | Process control and CLI workers (queues and background tasks) |
| `bcmath` | Arbitrary-precision decimal arithmetic |
| `gd` | Image manipulation and generation |
| `intl` | Internationalization, locales, and Unicode formatting |
| `zip` | ZIP archive reading and creation |
| `opcache` | In-memory PHP bytecode caching |

Build-time development headers (`libpng-dev`, `libxml2-dev`, `icu-dev`, `oniguruma-dev`, `libzip-dev`) are removed within the same layer to keep image size compact.

## Quick start

### Pull the image

```bash
docker pull bracodev/php84-fpm-alpine:latest
```

### Run the container

```bash
docker run -d \
  --name php84-app \
  -p 9000:9000 \
  -v "$(pwd):/var/www/html" \
  bracodev/php84-fpm-alpine:8.4.0
```

### Verify extensions and Composer

```bash
docker run --rm --entrypoint php bracodev/php84-fpm-alpine:8.4.0 -m
docker run --rm --entrypoint composer bracodev/php84-fpm-alpine:8.4.0 --version
```

## Using as a base image

Example `Dockerfile` for a Laravel or PHP API project inheriting from this image:

```dockerfile
FROM bracodev/php84-fpm-alpine:8.4.0

WORKDIR /var/www/html

COPY composer.json composer.lock ./
RUN composer install --no-dev --no-scripts --no-autoloader --prefer-dist

COPY . .
RUN composer dump-autoload --optimize \
    && chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

EXPOSE 9000
CMD ["php-fpm", "-F"]
```

## Usage with Docker Compose

```yaml
services:
  app:
    image: bracodev/php84-fpm-alpine:8.4.0
    restart: unless-stopped
    working_dir: /var/www/html
    volumes:
      - ./:/var/www/html
    ports:
      - "9000:9000"
```

## Configuration and customization

### Default OPcache settings

The `docker/conf.d/opcache.ini` file is copied to `/usr/local/etc/php/conf.d/zz-opcache.ini` with the following defaults:

```ini
opcache.enable=1
opcache.enable_cli=0
opcache.memory_consumption=128
opcache.interned_strings_buffer=16
opcache.max_accelerated_files=10000
opcache.revalidate_freq=2
opcache.validate_timestamps=1
```

To override any directive in production (such as `opcache.validate_timestamps=0`), copy or mount an `.ini` file loaded later lexicographically, for example `/usr/local/etc/php/conf.d/zzz-custom.ini`.

### Entrypoint behavior

- No arguments: starts `php-fpm -F` in the foreground.
- Flags starting with `-`: forwards them directly to `php-fpm`.
- Any other command (such as `php artisan migrate` or `sh`): runs it via `exec`.

### Healthcheck

The image runs a `HEALTHCHECK` every 30 seconds (5s timeout, 10s start period, 3 retries) probing `/ping` over FastCGI on `127.0.0.1:9000`. If you customize the PHP-FPM pool configuration, keep `ping.path = /ping` enabled or override the `HEALTHCHECK` directive in your downstream image.

## Repository structure

```text
php84-fpm-alpine/
├── .github/
│   ├── workflows/
│   │   ├── ci.yml
│   │   └── publish.yml
│   ├── dependabot.yml
│   └── pull_request_template.md
├── docker/
│   ├── conf.d/
│   │   └── opcache.ini
│   └── entrypoint.sh
├── .dockerignore
├── .editorconfig
├── .env.example
├── .gitignore
├── CHANGELOG.md
├── CONTRIBUTING.es.md
├── CONTRIBUTING.md
├── docker-compose.yml
├── Dockerfile
├── LICENSE
├── Makefile
├── README.es.md
├── README.md
└── SECURITY.md
```

## Local development and building

To test changes or build a fork locally:

```bash
git clone [https://github.com/bracodev/php84-fpm-alpine.git](https://github.com/bracodev/php84-fpm-alpine.git)
cd php84-fpm-alpine
cp .env.example .env
make build
make verify
```

`Makefile` loads `.env` automatically when present, and inline variables override `.env`:

| Variable | Purpose | Default |
| --- | --- | --- |
| `DOCKERHUB_USER` | Docker Hub namespace | `bracodev` |
| `IMAGE_NAME` | Image repository name | `php84-fpm-alpine` |
| `IMAGE_TAG` | Semantic release tag | `8.4.0` |
| `PLATFORMS` | Target platforms for `buildx` | `linux/amd64,linux/arm64` |

To publish multi-architecture images locally:

```bash
make login
make multiarch DOCKERHUB_USER=your_username IMAGE_TAG=8.4.0
```

## Automated publishing (CI/CD)

The `.github/workflows/publish.yml` workflow builds and publishes `linux/amd64` and `linux/arm64` images to Docker Hub when a `v*` tag is pushed or when triggered manually via `workflow_dispatch`. Forks enabling publishing must configure `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN` in repository secrets.

## Contributing and security

- Read [`CONTRIBUTING.md`](./CONTRIBUTING.md) (or [`CONTRIBUTING.es.md`](./CONTRIBUTING.es.md)) before proposing new extensions or changes to `opcache.ini`.
- Check [`SECURITY.md`](./SECURITY.md) for reporting vulnerabilities in the image or its dependencies.
- Release history is tracked in [`CHANGELOG.md`](./CHANGELOG.md).

## License

Distributed under the **MIT** License. See [`LICENSE`](./LICENSE) for details.

Maintained by **BRACODEV** (`https://braco.dev`).