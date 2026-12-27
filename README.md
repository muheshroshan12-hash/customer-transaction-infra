# Banking microservices infrastructure

This repository contains the shared local setup for the customer and
transaction service repositories. It starts Kafka, PostgreSQL, and both
Spring Boot services with Docker Compose.

## Folder layout

Clone all three repositories into the same parent folder:

```bash
mkdir banking-workspace
cd banking-workspace
git clone <customer-service-repo-url> customer-service
git clone <transaction-service-repo-url> transaction-service
git clone <infrastructure-repo-url> customer-transaction-infra
```

The Compose file expects the two service folders beside this repository.

## Run the full stack

From this repository's folder, run:

```bash
docker compose up --build -d
```

The APIs are available at `http://localhost:8081` and `http://localhost:8082`.
PostgreSQL is available to database tools at `localhost:5433`; it creates the
`banking_customer` and `banking_transaction` databases and their tables on
first startup. Kafka is available at `localhost:9092`.

Follow the application logs with:

```bash
docker compose logs -f customer-service transaction-service
```

The default PostgreSQL username and password are `postgres` and `1234` for
local learning only. Set `DB_USERNAME` and `DB_PASSWORD` to override them.

Stop the stack with `docker compose down`. Data is kept in Docker volumes.
