# Imagen del servicio AgendaTurnos: sitio estático servido con Nginx.
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="AgendaTurnos" \
      org.opencontainers.image.description="Portal estático de información y solicitud de horas médicas"

# Contenido estático del portal (index.html, styles.css, script.js, verificacion.html)
COPY src/ /usr/share/nginx/html/

EXPOSE 80

# Verificación automatizada: el contenedor se considera "healthy" si responde verificacion.html
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/verificacion.html || exit 1
