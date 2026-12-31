<div align="center">
  <img src="https://raw.githubusercontent.com/bdev-os/docker-php84-fpm-alpine/refs/heads/main/docs/baner.svg" alt="bracodev/php84-fpm-alpine Banner" width="100%">

| [![Docker Version](https://img.shields.io/docker/v/bracodev/php84-fpm-alpine?sort=semver&label=version&logo=docker&logoColor=white&color=2496ED)](https://hub.docker.com/r/bracodev/php84-fpm-alpine) | [![Docker Pulls](https://img.shields.io/docker/pulls/bracodev/php84-fpm-alpine?logo=docker&logoColor=white&color=06B6D4)](https://hub.docker.com/r/bracodev/php84-fpm-alpine) | [![Image Size](https://img.shields.io/docker/image-size/bracodev/php84-fpm-alpine/latest?color=0D597F)](https://hub.docker.com/r/bracodev/php84-fpm-alpine/tags) | [![PHP 8.4](https://img.shields.io/badge/PHP-8.4-777BB4?logo=php&logoColor=white)](https://www.php.net/) | [![Alpine 3.21](https://img.shields.io/badge/Alpine-3.21-0D597F?logo=alpinelinux&logoColor=white)](https://alpinelinux.org/) | [![License: MIT](https://img.shields.io/badge/license-MIT-34D399)](https://github.com/bdev-os/docker-php84-fpm-alpine/blob/main/LICENSE) |
| :---: | :---: | :---: | :---: | :---: | :---: |

  <p align="center">
    <strong>English</strong> | <a href="https://github.com/bdev-os/docker-php84-fpm-alpine/blob/main/README.es.md">Español</a>
  </p>

  <p align="center">
    Lightweight, production-ready <strong>PHP 8.4-FPM on Alpine Linux</strong> base image optimized for APIs, microservices, and Laravel applications. Built with multi-arch support (<code>amd64</code> / <code>arm64</code>), Composer v2, optimized OPcache defaults, FastCGI health checks, and SLSA provenance v1.
  </p>
</div>

---

## ⚡ Supported Tags & Architectures

| Tag | Base Image | Architectures | Compressed Size | Support |
| :--- | :--- | :--- | :--- | :--- |
| `latest` | `php:8.4-fpm-alpine` | `linux/amd64`, `linux/arm64` | `~46.7 MB` | Active (Main) |
| `8.4` | `php:8.4-fpm-alpine` | `linux/amd64`, `linux/arm64` | `~46.7 MB` | Active (Minor) |
| `8.4.0` | `php:8.4.0-fpm-alpine` | `linux/amd64`, `linux/arm64` | `~46.7 MB` | Immutable (v8.4.0) |

---

## 📦 What's Included

- **Runtime & OS:** PHP 8.4-FPM on Alpine Linux (`php:8.4-fpm-alpine`)
- **CLI Tools:** `git`, `curl`, `fcgi`, `zip`, `unzip`, `composer` (v2.x)
- **Working Directory:** `/var/www/html`
- **Exposed Port:** `9000` (FastCGI)
- **Built-in Health Check:** FastCGI probe via `cgi-fcgi` against `127.0.0.1:9000/ping`
- **OPcache Tuning:** Baseline production-ready configuration in `/usr/local/etc/php/conf.d/zz-opcache.ini`
- **Security:** Supply-chain SLSA provenance v1 attestations.

### Compiled PHP Extensions

| Extension | Common Purpose |
| :--- | :--- |
| `pdo_mysql` | Database connectivity for MySQL / MariaDB |
| `mbstring` | Multibyte string processing (UTF-8) |
| `exif` | Image metadata parsing |
| `pcntl` | Process control for queue workers & CLI daemons |
| `bcmath` | Arbitrary-precision decimal mathematics |
| `gd` | Image manipulation and generation |
| `intl` | Internationalization, locale, and Unicode formatting |
| `zip` | ZIP archive compression & extraction |
| `opcache` | In-memory PHP bytecode caching |

---

## 🚀 Quick Start

### 1. Pull the Image
```bash
docker pull bracodev/php84-fpm-alpine:latest
```

### 2. Run Directly
```bash
docker run -d \
  --name php84-app \
  -p 9000:9000 \
  -v "$(pwd):/var/www/html" \
  bracodev/php84-fpm-alpine:latest
```

### 3. Verify Installation
```bash
docker run --rm --entrypoint php bracodev/php84-fpm-alpine:latest -v
docker run --rm --entrypoint php bracodev/php84-fpm-alpine:latest -m
docker run --rm --entrypoint composer bracodev/php84-fpm-alpine:latest --version
```

---

## 🏗️ Downstream Usage (Dockerfile)

Ideal base image for Laravel, Symfony, or custom PHP applications:

```dockerfile
FROM bracodev/php84-fpm-alpine:8.4.0

# Set up working directory
WORKDIR /var/www/html

# Install application dependencies
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-scripts --no-autoloader --prefer-dist

# Copy application source code
COPY . .

# Finish autoloading and adjust storage permissions
RUN composer dump-autoload --optimize \
    && chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

EXPOSE 9000
CMD ["php-fpm", "-F"]
```

---

## ⚙️ Configuration & Customization

### OPcache Settings
Default production settings in `/usr/local/etc/php/conf.d/zz-opcache.ini`:
```ini
opcache.enable=1
opcache.enable_cli=0
opcache.memory_consumption=128
opcache.interned_strings_buffer=16
opcache.max_accelerated_files=10000
opcache.revalidate_freq=2
opcache.validate_timestamps=1
```
*To override in production (e.g. set `validate_timestamps=0`), mount or copy your custom config to `/usr/local/etc/php/conf.d/zzz-custom.ini`.*

### Entrypoint Behavior
- **No arguments:** Starts `php-fpm -F` in foreground.
- **Flags starting with `-`:** Forwards them directly to `php-fpm`.
- **Custom command:** Runs via `exec` (e.g. `php artisan migrate`).

### Health Check
Monitors `/ping` over FastCGI on `127.0.0.1:9000` every 30 seconds:
```yaml
healthcheck:
  test: ["CMD", "cgi-fcgi", "-bind", "-connect", "127.0.0.1:9000"]
  interval: 30s
  timeout: 5s
  retries: 3
```

---

## 🛠️ Local Development

Clone the repository and run local verification checks:

```bash
git clone https://github.com/bracodev/php84-fpm-alpine.git
cd php84-fpm-alpine
cp .env.example .env
make build
make verify
```

---

## 🔒 Security & Support

- **Vulnerabilities:** Please refer to [SECURITY.md](https://github.com/bdev-os/docker-php84-fpm-alpine/blob/main/SECURITY.md) or contact `dev@braco.dev`.
- **Contributing:** Guidelines are available in [CONTRIBUTING.md](https://github.com/bdev-os/docker-php84-fpm-alpine/blob/main/CONTRIBUTING.md).
- **License:** Distributed under the **MIT License**. See [LICENSE](https://github.com/bdev-os/docker-php84-fpm-alpine/blob/main/LICENSE).

<hr>

<div align="center">
  Mantenido con ❤️ por <strong><a href="https://braco.dev">BRACODEV</a></strong> • <a href="https://github.com/bracodev">GitHub</a> • <a href="https://hub.docker.com/r/bracodev/php84-fpm-alpine">Docker Hub</a>
</div>