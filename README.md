# BOXDEV site

Sitio público de marca, privacidad y términos de BOXDEV. Es un proyecto
independiente del resto de aplicaciones: un contenedor nginx que sirve HTML y
CSS estáticos, sin JavaScript y sin acceso a datos.

## Rutas

- `/` — portada de la plataforma interna.
- `/privacy` — política de privacidad genérica, válida para las aplicaciones
  presentes y futuras.
- `/terms` — términos de uso.
- `/healthz` — health check del contenedor.

## Desarrollo local

```powershell
docker build -t boxdev-site .
docker run --rm -p 8080:80 boxdev-site
# http://localhost:8080
```

## Despliegue en Coolify

- Proyecto: `Apps`, entorno `production`.
- Servidor: `Hostinger VPS`.
- Build pack: `Dockerfile`, puerto `80`.
- Dominio: `https://boxdev.novateam.dev`.
- Health check: `GET /healthz` en el puerto `80`.

El repositorio se despliega desde `main`; cada push puede redesplegar la app.

## Datos para Google OAuth

- App name: `BOXDEV`
- Homepage: `https://boxdev.novateam.dev`
- Privacy policy: `https://boxdev.novateam.dev/privacy`
- Terms of service: `https://boxdev.novateam.dev/terms`
- Authorized domain: `novateam.dev`
- Support email: `support@novateam.dev`

La política cubre explícitamente todas las aplicaciones internas de BOXDEV,
presentes y futuras, para no tener que editarla cada vez que se añade o retira
una app.
