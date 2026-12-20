# AgendaTurnos

Portal web estático de información y solicitud de horas médicas (datos simulados), servido con Nginx en Docker.
Proyecto de la Unidad 3 de DevOps (IACC 2026): pipeline CI/CD con GitHub Actions, despliegue simulado y monitoreo con `docker logs` y `docker stats`.

## Estructura

| Ruta | Función |
|---|---|
| `src/` | `index.html`, `styles.css`, `script.js` y `verificacion.html` (ruta de verificación) |
| `Dockerfile` | Imagen basada en `nginx:1.27-alpine` con `HEALTHCHECK` sobre `verificacion.html` |
| `compose.yaml` | Servicio `web` (contenedor `agendaturnos-web`) publicado en el puerto 8080 |
| `.github/workflows/ci-cd.yml` | Pipeline con jobs `build`, `test` y `deploy` |
| `tests/` | `check_content.sh` (contenido) y `check_service.sh` (servicio HTTP) |
| `scripts/` | Medición de `docker stats` en tres momentos (bash y PowerShell) |
| `evidencias/` | Carpeta para capturas y salidas de comandos |

## Ejecución local (requiere Docker Desktop)

```bash
docker compose up -d --build
docker compose ps
curl -i http://localhost:8080/verificacion.html
```

Abrir `http://localhost:8080` en el navegador. Para terminar:

```bash
docker compose down
```

## Pruebas locales

```bash
bash tests/check_content.sh src
bash tests/check_service.sh http://localhost:8080
```

## Monitoreo

```bash
docker logs agendaturnos-web
docker stats --no-stream agendaturnos-web
bash scripts/medir_desempeno.sh          # Linux, macOS o Git Bash
.\scripts\medir_desempeno.ps1            # PowerShell
```

Nota: al abrir la página en el navegador también se registran solicitudes a `styles.css` y `script.js`.
Para accesos controlados conviene usar `curl`.

## Pipeline

- `push` y `pull_request`: ejecutan **build** y **test**.
- `push` a `main`: además ejecuta **deploy** (simulado), que depende de `test`.
- El deploy levanta el servicio con Docker Compose, espera el estado `healthy`, consulta `verificacion.html`,
  publica evidencias como artefacto y finaliza los contenedores.

El repositorio no contiene credenciales, tokens ni datos personales.
