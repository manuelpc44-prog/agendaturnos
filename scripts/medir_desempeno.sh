#!/usr/bin/env bash
# Actividad 4: tres mediciones de docker stats --no-stream en momentos distintos.
# Ejecutar justo después de "docker compose up -d".
# Uso: bash scripts/medir_desempeno.sh [contenedor] [url_base]
set -euo pipefail
CONTENEDOR="${1:-agendaturnos-web}"
URL="${2:-http://localhost:8080}"
SALIDA="evidencias/stats_$(date +%Y%m%d_%H%M%S).txt"
FORMATO='table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}\t{{.NetIO}}\t{{.BlockIO}}\t{{.PIDs}}'
mkdir -p evidencias

medir() {
  echo "== $1 | $(date -Iseconds)" | tee -a "$SALIDA"
  docker stats --no-stream --format "$FORMATO" "$CONTENEDOR" | tee -a "$SALIDA"
}

medir "M1 servicio recien iniciado"

echo "Generando 30 solicitudes a verificacion.html..."
for i in $(seq 1 30); do curl --silent --output /dev/null --write-out '%{http_code} ' "$URL/verificacion.html"; done; echo
medir "M2 despues de 30 solicitudes"

echo "Esperando 60 s sin solicitudes..."
sleep 60
medir "M3 tras 60 s sin solicitudes"
echo "Mediciones guardadas en $SALIDA"
