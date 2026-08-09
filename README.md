# Thesium — Database

SQL Server (Docker) e script de referência do schema do OrientAI / Thesium.

## Conteúdo

```
Database/
├── docker-compose.yml      # SQL Server 2022
├── OrientAI_Schema.sql     # Schema de referência
└── scripts/
    ├── start-sql.ps1       # Sobe o container e espera ficar pronto
    └── drop-db.ps1         # DROP DATABASE OrientAI
```

## Pré-requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

## Subir o SQL

```powershell
cd Database
.\scripts\start-sql.ps1
# ou
docker compose up -d
```

## Credenciais padrão

| Campo | Valor |
|-------|-------|
| Host | `localhost,1433` |
| User | `sa` |
| Password | `OrientAI_Sql@2026!` |
| Database | `OrientAI` (criado pelas migrations da API) |

Connection string (usada pelo Back-end):

```
Server=localhost,1433;Database=OrientAI;User Id=sa;Password=OrientAI_Sql@2026!;TrustServerCertificate=True;MultipleActiveResultSets=true
```

## Migrations e seed

O schema em runtime é aplicado pelo **Back-end** (EF Core `MigrateAsync` + seed demo na primeira subida da API).

`OrientAI_Schema.sql` é documentação de referência. As migrations oficiais ficam em:

`Back-end/src/OrientAI.Infrastructure/Persistence/Migrations/`

## Recriar banco limpo + massa demo

```powershell
.\scripts\drop-db.ps1
# depois, no repo Back-end:
.\scripts\run-api.ps1
```
