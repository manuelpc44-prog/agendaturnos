# Actividad 4 (PowerShell): tres mediciones de docker stats --no-stream.
# Ejecutar justo después de "docker compose up -d".
# Uso: .\scripts\medir_desempeno.ps1 [-Contenedor agendaturnos-web] [-Url http://localhost:8080]
param(
  [string]$Contenedor = "agendaturnos-web",
  [string]$Url = "http://localhost:8080"
)
$salida = "evidencias/stats_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$formato = "table {{.Name}}`t{{.CPUPerc}}`t{{.MemUsage}}`t{{.MemPerc}}`t{{.NetIO}}`t{{.BlockIO}}`t{{.PIDs}}"
New-Item -ItemType Directory -Force -Path evidencias | Out-Null

function Medir([string]$titulo) {
  "== $titulo | $(Get-Date -Format o)" | Tee-Object -FilePath $salida -Append
  docker stats --no-stream --format $formato $Contenedor | Tee-Object -FilePath $salida -Append
}

Medir "M1 servicio recien iniciado"

Write-Host "Generando 30 solicitudes a verificacion.html..."
1..30 | ForEach-Object { (Invoke-WebRequest -UseBasicParsing "$Url/verificacion.html").StatusCode } | Out-Null
Medir "M2 despues de 30 solicitudes"

Write-Host "Esperando 60 s sin solicitudes..."
Start-Sleep -Seconds 60
Medir "M3 tras 60 s sin solicitudes"
Write-Host "Mediciones guardadas en $salida"
