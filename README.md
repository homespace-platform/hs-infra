<div align="center">

# HomeSpace Infrastructure

**Docker Compose, Keycloak and deployment guides for the whole platform.**

**English** · [Tiếng Việt](README.vi.md)

![Docker Compose](https://img.shields.io/badge/Docker%20Compose-2563eb?style=flat-square) ![Keycloak 26](https://img.shields.io/badge/Keycloak%2026-2563eb?style=flat-square) ![PostgreSQL 16](https://img.shields.io/badge/PostgreSQL%2016-2563eb?style=flat-square) ![Kafka](https://img.shields.io/badge/Kafka-2563eb?style=flat-square) ![MongoDB](https://img.shields.io/badge/MongoDB-2563eb?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/homespace-platform/hs-infra?style=flat-square&label=last%20commit) ![Commits](https://img.shields.io/github/commit-activity/t/homespace-platform/hs-infra?style=flat-square&label=commits) [![CI](https://img.shields.io/github/actions/workflow/status/homespace-platform/hs-infra/publish-keycloak.yml?style=flat-square&label=build)](https://github.com/homespace-platform/hs-infra/actions)

</div>

---

## Overview

Everything stateful and shared: PostgreSQL (Keycloak and Core), PostgreSQL with pgvector (AI), MongoDB, Redis, Kafka, Gotenberg and Keycloak, plus admin UIs (pgAdmin, RedisInsight, Kafka UI). `docker-compose.yml` runs the stack locally and `compose.production.yml` runs it on the EC2 server managed by Dokploy. The repository also builds the custom Keycloak image.

## Key features

- **Local stack** — one command starts all dependencies.
- **Production Compose** — 9 services including pgAdmin. RedisInsight and Kafka UI are temporarily disabled.
- **Custom Keycloak** — event publisher to Kafka, phone-number login and HomeSpace themes.
- **Deployment guide** — AWS EC2, DNS, Dokploy, Vercel and verification checklist.
- **Postman collections** and eKYC integration material.

## Role in the platform

| | |
|---|---|
| **Port / endpoint** | `PostgreSQL 5432, AI DB 5433, MongoDB 27017, Redis 6379, Kafka 9092, Keycloak 8080` |
| **Depends on** | Docker |
| **Used by** | Every backend service |
| **Deployment** | Dokploy Compose (Git provider) |

### Architecture

```mermaid
flowchart LR
    web["Web<br/>Next.js"] & mobile["Mobile<br/>Expo"] & admin["Admin<br/>React + Vite"] --> gw["API Gateway<br/>:8080"]
    gw --> core["Core API<br/>:8081"] & ai["AI Service<br/>:8084"] & chat["Chat<br/>:8082"] & news["News<br/>:8083"] & notif["Notification<br/>:8085"]
    gw -. discovery .-> eureka["Discovery<br/>:8761"]
    kc["Keycloak"] -. JWT .-> gw
    core --> pg[("PostgreSQL")] & redis[("Redis")]
    core --> chain["Smart contracts<br/>Sepolia"]
    ai --> pgv[("pgvector")] & mongo[("MongoDB")]
    ai -. price model .- ml["Machine learning lab"]
    chat & news & notif --> mongo
    core & chat & news & kc --> kafka{{"Kafka"}} --> notif
    classDef cur fill:#2563eb,stroke:#1e3a8a,color:#fff,stroke-width:3px
    class infra cur
    class pg,redis,pgv,mongo,kafka,kc cur
```

## Tech stack

| Layer | Technology |
|---|---|
| Orchestration | Docker Compose, Dokploy, Traefik |
| Data | PostgreSQL 16, pgvector, MongoDB 7, Redis 7, Kafka 4 |
| Identity | Keycloak 26.5 (custom image, Java providers) |
| Tooling | pgAdmin, RedisInsight, Kafka UI, Gotenberg |

## Getting started

**Prerequisites:** Docker with Compose v2.

**Run locally**

```powershell
cp .env.example .env     # fill in values
docker compose up -d --wait

# production syntax check
docker compose --env-file .env.prod -f compose.production.yml config --quiet
```

**Test and build**

```bash
node scripts/validate-vietmap-poi-postman.mjs
```

## Configuration

`.env` for local and `.env.prod` for production (see `.env.example`). On Dokploy paste the `.env.prod` content into the Compose **Environment** tab. Database and admin-UI ports are published for operators only; restrict them in the AWS security group.

## Project structure

| Path | Description |
|---|---|
| `docker-compose.yml / compose.production.yml` | Local and production stacks |
| `keycloak/` | Event publisher, phone login, themes, realm export |
| `postgres/, pgadmin/` | Init SQL and pgAdmin servers |
| `deploy/dokploy.md` | Deployment guide |
| `postman/` | API collections |
| `integration/` | Third-party integration material |

## Documentation

- [Deployment on Vercel, AWS EC2 and Dokploy](deploy/dokploy.md)
- [Kafka topic notes and operational procedures](docs/DEV_NOTES.md)
- [Deposit agreement admin guide](documents/DEPOSIT_AGREEMENT_ADMIN_GUIDE.md)

## Related repositories

[`hs-core-api`](https://github.com/homespace-platform/hs-core-api) · [`hs-gateway-server`](https://github.com/homespace-platform/hs-gateway-server) · [`hs-discovery-server`](https://github.com/homespace-platform/hs-discovery-server) · [`hs-ai-service`](https://github.com/homespace-platform/hs-ai-service)

---

<div align="center">

Part of **[HomeSpace Platform](https://github.com/homespace-platform)**

</div>
