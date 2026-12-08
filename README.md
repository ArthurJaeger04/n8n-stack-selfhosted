# Stack de automação self-hosted (n8n + PostgreSQL + Redis + RabbitMQ)

[![CI](https://github.com/ArthurJaeger04/n8n-stack-selfhosted/actions/workflows/ci.yml/badge.svg)](https://github.com/ArthurJaeger04/n8n-stack-selfhosted/actions/workflows/ci.yml)

Ambiente de automação em Docker Compose, com reverse proxy, healthchecks e dados persistentes.

## Arquitetura

```mermaid
flowchart LR
    U[Navegador ou curl] -->|localhost:8080| C[Caddy]
    C --> N[n8n]
    N --> P[(PostgreSQL)]
    N --> R[(Redis)]
    N <--> Q[[RabbitMQ]]
```

## Como rodar

1. `cp .env.example .env` e preencha as senhas (`openssl rand -hex 16`)
2. `docker compose up -d`
3. Acesse http://localhost:8080 e importe os fluxos da pasta `workflows/`

## Fluxos

- **Recebe evento:** webhook valida o campo `origem`. Evento inválido vai pra fila `eventos-erro`, e duplicado em 60s é descartado com Redis. O resto vai pra fila `eventos`.
- **Processa fila:** consome a fila `eventos` e grava no PostgreSQL.
- **Status:** `GET /webhook/status` mostra o total de eventos no banco e no Redis.
