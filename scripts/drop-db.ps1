# Apaga o banco OrientAI (recria no proximo start da API + seed demo)
$ErrorActionPreference = 'Stop'

Write-Host "==> Derrubando banco OrientAI..." -ForegroundColor Cyan
docker exec orientai-sql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "OrientAI_Sql@2026!" -C -Q @"
IF DB_ID('OrientAI') IS NOT NULL
BEGIN
  ALTER DATABASE OrientAI SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE OrientAI;
  PRINT 'dropped';
END
ELSE PRINT 'no db';
"@

Write-Host "Pronto. Suba a API (Back-end) para migrar e carregar a massa demo." -ForegroundColor Green
