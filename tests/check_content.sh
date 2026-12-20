#!/usr/bin/env bash
# Comprobaciones del CONTENIDO estático (no requiere Docker).
# Uso: tests/check_content.sh [directorio_src]
set -u
SRC="${1:-src}"
fallas=0

existe() {                       # existe <archivo>
  if [ -f "$SRC/$1" ]; then echo "OK    archivo $1"; else echo "FALLA archivo $1 no existe"; fallas=$((fallas+1)); fi
}
contiene() {                     # contiene <archivo> <texto> <descripcion>
  if grep -qF -- "$2" "$SRC/$1" 2>/dev/null; then echo "OK    $1 contiene $3"; else echo "FALLA $1 no contiene $3"; fallas=$((fallas+1)); fi
}

existe index.html
existe styles.css
existe verificacion.html
contiene index.html 'id="especialidades"'   "la sección de especialidades"
contiene index.html 'id="horarios"'         "la sección de horarios simulados"
contiene index.html 'id="form-solicitud"'   "el formulario de solicitud de hora"
contiene index.html 'id="estado"'           "el estado general del servicio"
contiene verificacion.html 'SERVICIO_OPERATIVO' "el marcador SERVICIO_OPERATIVO"

if [ "$fallas" -ne 0 ]; then echo "Resultado: $fallas comprobación(es) fallida(s)"; exit 1; fi
echo "Resultado: contenido válido"
