<div align="center">

# HomeSpace Infrastructure

**Docker Compose, Keycloak và tài liệu triển khai cho toàn nền tảng.**

**Tiếng Việt** · [English](README.md)

![Docker Compose](https://img.shields.io/badge/Docker%20Compose-2563eb?style=flat-square) ![Keycloak 26](https://img.shields.io/badge/Keycloak%2026-2563eb?style=flat-square) ![PostgreSQL 16](https://img.shields.io/badge/PostgreSQL%2016-2563eb?style=flat-square) ![Kafka](https://img.shields.io/badge/Kafka-2563eb?style=flat-square) ![MongoDB](https://img.shields.io/badge/MongoDB-2563eb?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/homespace-platform/hs-infra?style=flat-square&label=last%20commit) ![Commits](https://img.shields.io/github/commit-activity/t/homespace-platform/hs-infra?style=flat-square&label=commits) [![CI](https://img.shields.io/github/actions/workflow/status/homespace-platform/hs-infra/publish-keycloak.yml?style=flat-square&label=build)](https://github.com/homespace-platform/hs-infra/actions)

</div>

---

## Tổng quan

Toàn bộ thành phần dùng chung và có trạng thái: PostgreSQL (Keycloak và Core), PostgreSQL pgvector (AI), MongoDB, Redis, Kafka, Gotenberg và Keycloak, cùng các giao diện quản trị (pgAdmin, RedisInsight, Kafka UI). `docker-compose.yml` chạy local, `compose.production.yml` chạy trên EC2 do Dokploy quản lý. Repo cũng build image Keycloak tùy biến.

## Tính năng chính

- **Stack local** — một lệnh chạy toàn bộ dependency.
- **Compose production** — 9 service gồm cả pgAdmin. RedisInsight và Kafka UI tạm tắt.
- **Keycloak tùy biến** — gửi event sang Kafka, đăng nhập bằng số điện thoại và theme HomeSpace.
- **Hướng dẫn triển khai** — AWS EC2, DNS, Dokploy, Vercel và checklist kiểm tra.
- **Postman collection** và tài liệu tích hợp eKYC.

## Vai trò trong hệ thống

| | |
|---|---|
| **Cổng / điểm truy cập** | `PostgreSQL 5432, AI DB 5433, MongoDB 27017, Redis 6379, Kafka 9092, Keycloak 8080` |
| **Phụ thuộc** | Docker |
| **Được dùng bởi** | Every backend service |
| **Triển khai** | Dokploy Compose (Git provider) |

### Kiến trúc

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

## Công nghệ

| Hạng mục | Công nghệ |
|---|---|
| Orchestration | Docker Compose, Dokploy, Traefik |
| Data | PostgreSQL 16, pgvector, MongoDB 7, Redis 7, Kafka 4 |
| Identity | Keycloak 26.5 (custom image, Java providers) |
| Tooling | pgAdmin, RedisInsight, Kafka UI, Gotenberg |

## Bắt đầu

**Yêu cầu:** Docker với Compose v2.

**Chạy local**

```powershell
cp .env.example .env     # fill in values
docker compose up -d --wait

# production syntax check
docker compose --env-file .env.prod -f compose.production.yml config --quiet
```

**Kiểm thử và build**

```bash
node scripts/validate-vietmap-poi-postman.mjs
```

## Cấu hình

`.env` cho local và `.env.prod` cho production (xem `.env.example`). Trên Dokploy dán nội dung `.env.prod` vào tab **Environment** của Compose. Cổng database và UI quản trị chỉ mở cho người vận hành, hãy giới hạn trong AWS security group.

## Cấu trúc thư mục

| Đường dẫn | Mô tả |
|---|---|
| `docker-compose.yml / compose.production.yml` | Stack local và production |
| `keycloak/` | Event publisher, đăng nhập SĐT, theme, realm export |
| `postgres/, pgadmin/` | SQL khởi tạo và danh sách server pgAdmin |
| `deploy/dokploy.md` | Hướng dẫn triển khai |
| `postman/` | Postman collection |
| `integration/` | Tài liệu tích hợp bên thứ ba |

## Tài liệu

- [Triển khai Vercel, AWS EC2 và Dokploy](deploy/dokploy.md)
- [Ghi chú topic Kafka và quy trình vận hành](docs/DEV_NOTES.md)
- [Hướng dẫn admin hợp đồng cọc](documents/DEPOSIT_AGREEMENT_ADMIN_GUIDE.md)

## Repo liên quan

[`hs-core-api`](https://github.com/homespace-platform/hs-core-api) · [`hs-gateway-server`](https://github.com/homespace-platform/hs-gateway-server) · [`hs-discovery-server`](https://github.com/homespace-platform/hs-discovery-server) · [`hs-ai-service`](https://github.com/homespace-platform/hs-ai-service)

---

<div align="center">

Thuộc **[Nền tảng HomeSpace](https://github.com/homespace-platform)**

</div>
