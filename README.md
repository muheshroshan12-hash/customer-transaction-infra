# Banking microservices infrastructure

This repository contains the shared local setup for the customer and
transaction service repositories. It starts Kafka, PostgreSQL, and both
Spring Boot services with Docker Compose.

## Folder layout

Clone all three repositories into the same parent folder:

```bash
mkdir banking-workspace
cd banking-workspace
git clone https://github.com/muheshroshan12-hash/customer-service.git customer-service
git clone https://github.com/muheshroshan12-hash/transaction-service.git transaction-service
git clone https://github.com/muheshroshan12-hash/customer-transaction-infra.git customer-transaction-infra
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

## Run on local Kubernetes

Build the service images first from the infrastructure repository:

```bash
docker compose build
```

Create the local database credential Secret and apply the manifests:

```bash
kubectl create secret generic banking-db-credentials \
  --from-literal=username=postgres \
  --from-literal=password=1234 \
  -n customer-transaction
kubectl apply -f k8s/ -n customer-transaction
```

Watch the Pods start:

```bash
kubectl get pods -n customer-transaction --watch
```

View a service's logs with:

```bash
kubectl logs -f deployment/customer-service -n customer-transaction
kubectl logs -f deployment/transaction-service -n customer-transaction
```

The Kubernetes PostgreSQL instance is separate from the Docker Compose
database. These manifests use the local images built by Docker Compose; push
the images to a container registry for a cluster on another machine.
