# Guía de contribución

Gracias por contribuir a **php84-fpm-alpine**. Para mantener la imagen ligera, estable y predecible, sigue estas pautas antes de abrir un issue o una Pull Request.

## Requisitos locales

- Docker con soporte para `buildx`.
- `make` instalado.
- Acceso a terminal compatible con POSIX (`sh` / `bash`).

## Flujo de trabajo

1. Haz un fork del repositorio y crea una rama desde `main`.
2. Copia `.env.example` a `.env` si necesitas ajustar el usuario o la etiqueta localmente.
3. Realiza cambios acotados y evita añadir extensiones sin un caso de uso general.
4. Si instalas paquetes `*-dev` de Alpine para compilar una extensión, elimínalos con `apk del --no-cache` en la misma capa `RUN` del `Dockerfile`.
5. Prueba el build y las verificaciones antes de subir tu rama:

```bash
make build
make verify
```

6. Abre una Pull Request hacia `main` completando la plantilla incluida en `.github/pull_request_template.md`.

## Convención de commits

Este repositorio usa **Conventional Commits** con gitmoji:

- `✨ feat:` nueva extensión, capacidad o etiqueta soportada.
- `🐛 fix:` corrección en el `Dockerfile`, `entrypoint.sh` o configuración de PHP.
- `📝 docs:` cambios en `README.md`, `README.en.md`, `CHANGELOG.md` o guías.
- `👷 ci:` ajustes en GitHub Actions o Dependabot.
- `🔧 chore:` mantenimiento general y archivos de configuración del repo.

## Documentación y versionado

- Cualquier cambio visible para usuarios de la imagen debe registrarse en la sección `[Unreleased]` de `CHANGELOG.md`.
- Cuando se modifique la lista de extensiones, herramientas, puerto, variables o uso, actualiza tanto `README.md` como `README.en.md`.
- No incluyas secretos, archivos `.env` ni credenciales en commits ni en ejemplos.