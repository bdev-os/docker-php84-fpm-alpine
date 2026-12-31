# PHP 8.4-FPM Alpine

[![Versión de la imagen Docker](https://img.shields.io/docker/v/bracodev/php84-fpm-alpine?sort=semver&label=version)](https://hub.docker.com/r/bracodev/php84-fpm-alpine)
[![Descargas en Docker Hub](https://img.shields.io/docker/pulls/bracodev/php84-fpm-alpine)](https://hub.docker.com/r/bracodev/php84-fpm-alpine)
[![Tamaño de la imagen](https://img.shields.io/docker/image-size/bracodev/php84-fpm-alpine/latest)](https://hub.docker.com/r/bracodev/php84-fpm-alpine/tags)
[![PHP 8.4](https://img.shields.io/badge/PHP-8.4-777BB4?logo=php&logoColor=white)](https://www.php.net/)
[![Alpine Linux](https://img.shields.io/badge/Alpine-Linux-0D597F?logo=alpinelinux&logoColor=white)](https://alpinelinux.org/)
[![Licencia: MIT](https://img.shields.io/badge/license-MIT-34d399)](./LICENSE)

**Español** | [English](./README.md)

Imagen base ligera de **PHP 8.4-FPM sobre Alpine Linux** diseñada para APIs, microservicios y aplicaciones Laravel. Incluye Composer 2, extensiones compiladas listas para producción, configuración inicial de OPcache, un `entrypoint` flexible y un `HEALTHCHECK` integrado sobre FastCGI.

## Etiquetas y arquitecturas soportadas

| Etiqueta | Descripción | Arquitecturas |
| --- | --- | --- |
| `latest` | Última versión estable publicada desde la rama principal | `linux/amd64`, `linux/arm64` |
| `8.4` | Última revisión de la serie PHP 8.4 | `linux/amd64`, `linux/arm64` |
| `8.4.0` | Versión inmutable fijada por etiqueta semántica | `linux/amd64`, `linux/arm64` |

## Qué incluye

- **Imagen base**: `php:8.4-fpm-alpine`
- **Herramientas**: `git`, `curl`, `zip`, `unzip`, `fcgi`, `composer` (v2)
- **Directorio de trabajo**: `/var/www/html`
- **Puerto expuesto**: `9000` (PHP-FPM)
- **Entrypoint**: `/usr/local/bin/docker-entrypoint.sh`
- **Configuración de OPcache**: `/usr/local/etc/php/conf.d/zz-opcache.ini`
- **Healthcheck**: sonda FastCGI mediante `cgi-fcgi` contra `127.0.0.1:9000/ping`

### Extensiones PHP instaladas

| Extensión | Uso habitual |
| --- | --- |
| `pdo_mysql` | Conexión a MySQL y MariaDB mediante PDO |
| `mbstring` | Manejo de cadenas multibyte (UTF-8) |
| `exif` | Lectura de metadatos de imágenes |
| `pcntl` | Control de procesos y workers CLI (colas y tareas en segundo plano) |
| `bcmath` | Aritmética decimal de precisión arbitraria |
| `gd` | Manipulación y generación de imágenes |
| `intl` | Internacionalización, configuraciones regionales y formato Unicode |
| `zip` | Lectura y creación de archivos ZIP |
| `opcache` | Caché de bytecode PHP en memoria |

Las cabeceras de desarrollo de compilación (`libpng-dev`, `libxml2-dev`, `icu-dev`, `oniguruma-dev`, `libzip-dev`) se eliminan dentro de la misma capa para mantener la imagen compacta.

## Inicio rápido

### Descargar la imagen

```bash
docker pull bracodev/php84-fpm-alpine:latest
```

### Ejecutar el contenedor

```bash
docker run -d \
  --name php84-app \
  -p 9000:9000 \
  -v "$(pwd):/var/www/html" \
  bracodev/php84-fpm-alpine:8.4.0
```

### Verificar extensiones y Composer

```bash
docker run --rm --entrypoint php bracodev/php84-fpm-alpine:8.4.0 -m
docker run --rm --entrypoint composer bracodev/php84-fpm-alpine:8.4.0 --version
```

## Uso como imagen base

Ejemplo de `Dockerfile` para un proyecto Laravel o API PHP que hereda de esta imagen:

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

## Uso con Docker Compose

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

## Configuración y personalización

### Valores por defecto de OPcache

El archivo `docker/conf.d/opcache.ini` se copia en `/usr/local/etc/php/conf.d/zz-opcache.ini` con los siguientes valores:

```ini
opcache.enable=1
opcache.enable_cli=0
opcache.memory_consumption=128
opcache.interned_strings_buffer=16
opcache.max_accelerated_files=10000
opcache.revalidate_freq=2
opcache.validate_timestamps=1
```

Para sobreescribir cualquier directiva en producción (por ejemplo `opcache.validate_timestamps=0`), copia o monta un archivo `.ini` que se cargue después en orden lexicográfico, por ejemplo `/usr/local/etc/php/conf.d/zzz-custom.ini`.

### Comportamiento del entrypoint

- Sin argumentos: inicia `php-fpm -F` en primer plano.
- Con flags que comienzan por `-`: los pasa directamente a `php-fpm`.
- Con cualquier otro comando (como `php artisan migrate` o `sh`): lo ejecuta mediante `exec`.

### Healthcheck

La imagen ejecuta un `HEALTHCHECK` cada 30 segundos (timeout de 5 s, periodo inicial de 10 s y 3 reintentos) sondeando `/ping` por FastCGI en `127.0.0.1:9000`. Si personalizas la configuración del pool de PHP-FPM, mantén habilitado `ping.path = /ping` o sobreescribe la directiva `HEALTHCHECK` en la imagen derivada.

## Estructura del repositorio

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

## Desarrollo y construcción local

Para probar cambios o construir un fork localmente:

```bash
git clone [https://github.com/bracodev/php84-fpm-alpine.git](https://github.com/bracodev/php84-fpm-alpine.git)
cd php84-fpm-alpine
cp .env.example .env
make build
make verify
```

`Makefile` carga `.env` automáticamente cuando existe, y las variables pasadas en línea tienen prioridad sobre `.env`:

| Variable | Propósito | Valor por defecto |
| --- | --- | --- |
| `DOCKERHUB_USER` | Espacio de nombres en Docker Hub | `bracodev` |
| `IMAGE_NAME` | Nombre del repositorio de la imagen | `php84-fpm-alpine` |
| `IMAGE_TAG` | Etiqueta de versión semántica | `8.4.0` |
| `PLATFORMS` | Plataformas objetivo para `buildx` | `linux/amd64,linux/arm64` |

Para publicar imágenes multiarquitectura localmente:

```bash
make login
make multiarch DOCKERHUB_USER=tu_usuario IMAGE_TAG=8.4.0
```

## Publicación automatizada (CI/CD)

El workflow `.github/workflows/publish.yml` compila y publica imágenes para `linux/amd64` y `linux/arm64` en Docker Hub al crear un tag `v*` o al ejecutarlo manualmente mediante `workflow_dispatch`. Los forks que habiliten la publicación deben configurar `DOCKERHUB_USERNAME` y `DOCKERHUB_TOKEN` en los secretos del repositorio.

## Contribuciones y seguridad

- Consulta [`CONTRIBUTING.es.md`](./CONTRIBUTING.es.md) (o [`CONTRIBUTING.md`](./CONTRIBUTING.md)) antes de proponer nuevas extensiones o cambios en `opcache.ini`.
- Revisa [`SECURITY.md`](./SECURITY.md) para reportar vulnerabilidades en la imagen o sus dependencias.
- El historial de versiones se registra en [`CHANGELOG.md`](./CHANGELOG.md).

## Licencia

Distribuido bajo licencia **MIT**. Consulta [`LICENSE`](./LICENSE) para más detalles.

Mantenido por **BRACODEV** (`https://braco.dev`).