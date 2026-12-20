#!/usr/bin/env bash
# Comprobaciones HTTP del SERVICIO en ejecución.
# Uso: tests/check_service.sh [url_base]   (por defecto http://localhost:8080)
set -u
BASE="${1:-http://localhost:8080}"
fallas=0

codigo() { curl --silent --output /dev/null --write-out '%{http_code}' "$1"; }

# Espera a que el puerto responda (reintenta mientras la conexión sea rechazada)
curl --silent --output /dev/null --retry 10 --retry-delay 2 --retry-connrefused "$BASE/" || true

esperar() {                      # esperar <ruta> <codigo_esperado> <descripcion>
  obtenido="$(codigo "$BASE$1")"
  if [ "$obtenido" = "$2" ]; then echo "OK    GET $1 -> $obtenido ($3)"; else echo "FALLA GET $1 -> $obtenido, se esperaba $2 ($3)"; fallas=$((fallas+1)); fi
}

esperar "/" 200 "página principal"
esperar "/verificacion.html" 200 "ruta de verificación"
esperar "/ruta-inexistente-ci.html" 404 "ruta inexistente debe responder 404"

if curl --silent "$BASE/verificacion.html" | grep -q "SERVICIO_OPERATIVO"; then
  echo "OK    verificacion.html contiene SERVICIO_OPERATIVO"
else
  echo "FALLA verificacion.html no contiene SERVICIO_OPERATIVO"; fallas=$((fallas+1))
fi

if [ "$fallas" -ne 0 ]; then echo "Resultado: $fallas comprobación(es) fallida(s)"; exit 1; fi
echo "Resultado: servicio verificado"
