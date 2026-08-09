# Sobe o SQL Server (Docker) para o OrientAI / Thesium
$ErrorActionPreference = 'Continue'
Set-Location (Split-Path $PSScriptRoot -Parent)

Write-Host "==> Subindo SQL Server (orientai-sql)..." -ForegroundColor Cyan
docker compose up -d
if ($LASTEXITCODE -ne 0) {
  Write-Host "Falha ao subir o container. Veja: docker compose logs" -ForegroundColor Red
  exit 1
}

Write-Host "Aguardando SQL ficar pronto..." -ForegroundColor Cyan
for ($i = 1; $i -le 45; $i++) {
  Start-Sleep -Seconds 3
  docker exec orientai-sql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "OrientAI_Sql@2026!" -C -Q "SELECT 1" 2>$null | Out-Null
  if ($LASTEXITCODE -eq 0) {
    Write-Host "SQL pronto em localhost:1433" -ForegroundColor Green
    exit 0
  }
  Write-Host "  tentativa $i..."
}
Write-Host "SQL ainda nao respondeu. Veja: docker logs orientai-sql" -ForegroundColor Yellow
exit 1
