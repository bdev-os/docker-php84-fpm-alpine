## 🚀 PHP 8.4-FPM Alpine — Release v8.4.0

[Español](#español) | [English](#english)

---

### English

Initial production-ready base image release of **PHP 8.4-FPM** built on **Alpine Linux**, designed for lightweight containers, modern PHP/Laravel workloads, and automated multi-architecture publishing via GitHub Actions.

#### ✨ Highlights

- 🪶 **Lightweight Alpine base** running PHP 8.4-FPM (`8.4.0`).
- ⚡ **Tuned OPcache defaults** loaded via dedicated `opcache.ini`.
- 🧰 **Essential CLI tooling** included: **Composer 2**, **Git**, and **Curl**.
- 🩺 **Built-in container health check** powered by `cgi-fcgi`.
- 🚪 **Custom container entrypoint** (`docker/entrypoint.sh`) ready for base-image extension.
- 🏗️ **Automated multi-architecture CI/CD builds** via GitHub Actions (`.github/workflows/publish.yml`).

#### 🧩 Included PHP Extensions

| Extension | Purpose |
| :--- | :--- |
| `pdo_mysql` | MySQL / MariaDB database connectivity via PDO |
| `mbstring` | Multibyte string handling (UTF-8) |
| `exif` | Image metadata reading |
| `pcntl` | Process control for workers and CLI daemons |
| `bcmath` | Arbitrary precision mathematics |
| `gd` | Image generation and manipulation |
| `intl` | Internationalization and locale formatting |
| `zip` | ZIP archive compression and extraction |
| `opcache` | PHP bytecode caching for improved performance |

#### 📦 Quick Start

Pull and run the base image directly from Docker Hub:

```bash
docker pull bracodev/php84-fpm-alpine:8.4.0
docker run -d --name php84-fpm-app bracodev/php84-fpm-alpine:8.4.0
```

#### 🛠️ Project Tooling & Governance

- 🔄 **CI/CD & Automation:** `build-and-verify` workflow, `.github/workflows/publish.yml`, and `.github/dependabot.yml`.
- 🧪 **Local DX:** `Makefile`, `docker-compose.yml`, `.env.example`, and `.editorconfig`.
- 📚 **Documentation & Standards:** Bilingual docs (`README.md` / `README.es.md`), `CHANGELOG.md`, `CONTRIBUTING.md`, `SECURITY.md`, PR template, and `LICENSE`.

#### 📬 Support & Security

- 🐛 **Issues & Bug Reports:** [GitHub Issues](https://github.com/bdev-os/docker-php84-fpm-alpine/issues)
- 🔐 **Security & Maintainer Contact:** `dev@braco.dev`

---

### Español

Lanzamiento inicial listo para producción de la imagen base **PHP 8.4-FPM** sobre **Alpine Linux**, diseñada para contenedores ligeros, cargas modernas en PHP/Laravel y publicación multiarquitectura automatizada mediante GitHub Actions.

#### ✨ Aspectos destacados

- 🪶 **Base ligera en Alpine** ejecutando PHP 8.4-FPM (`8.4.0`).
- ⚡ **Valores base de OPcache ajustados** cargados desde `opcache.ini`.
- 🧰 **Herramientas CLI esenciales** incluidas: **Composer 2**, **Git** y **Curl**.
- 🩺 **Health check integrado** en el contenedor mediante `cgi-fcgi`.
- 🚪 **Entrypoint personalizado** (`docker/entrypoint.sh`) listo para extender la imagen base.
- 🏗️ **Builds CI/CD multiarquitectura automatizados** con GitHub Actions (`.github/workflows/publish.yml`).

#### 🧩 Extensiones PHP incluidas

| Extensión | Propósito |
| :--- | :--- |
| `pdo_mysql` | Conectividad a bases de datos MySQL / MariaDB mediante PDO |
| `mbstring` | Manejo de cadenas multibyte (UTF-8) |
| `exif` | Lectura de metadatos de imágenes |
| `pcntl` | Control de procesos para workers y demonios CLI |
| `bcmath` | Matemática de precisión arbitraria |
| `gd` | Generación y manipulación de imágenes |
| `intl` | Internacionalización y formato de configuraciones regionales |
| `zip` | Compresión y extracción de archivos ZIP |
| `opcache` | Caché de bytecode PHP para mayor rendimiento |

#### 📦 Inicio rápido

Descarga y ejecuta la imagen base directamente desde Docker Hub:

```bash
docker pull bracodev/php84-fpm-alpine:8.4.0
docker run -d --name php84-fpm-app bracodev/php84-fpm-alpine:8.4.0
```

#### 🛠️ Herramientas y gobernanza del proyecto

- 🔄 **CI/CD y automatización:** workflow `build-and-verify`, `.github/workflows/publish.yml` y `.github/dependabot.yml`.
- 🧪 **DX local:** `Makefile`, `docker-compose.yml`, `.env.example` y `.editorconfig`.
- 📚 **Documentación y estándares:** docs bilingües (`README.md` / `README.es.md`), `CHANGELOG.md`, `CONTRIBUTING.md`, `SECURITY.md`, plantilla de PR y `LICENSE`.

#### 📬 Soporte y seguridad

- 🐛 **Issues y reportes de fallos:** [GitHub Issues](https://github.com/bdev-os/docker-php84-fpm-alpine/issues)
- 🔐 **Seguridad y contacto del mantenedor:** `dev@braco.dev`