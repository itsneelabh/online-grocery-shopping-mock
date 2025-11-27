# Grocery Store API

A mock REST API for an online grocery store, designed for testing and development purposes. This API provides endpoints for managing products, shopping carts, and orders.

## Features

- **Product Catalog**: Browse and search grocery products
- **Shopping Cart**: Create and manage shopping carts
- **Order Processing**: Create and retrieve orders
- **In-Memory Storage**: Fast, thread-safe in-memory data storage
- **Dockerized**: Ready for containerized deployment
- **Kubernetes Ready**: Includes manifests for deployment to Kubernetes/Kind

## Tech Stack

- **Language**: Go 1.25+
- **HTTP Server**: Standard library `net/http`
- **Storage**: In-memory with thread-safe operations
- **Containerization**: Docker
- **Orchestration**: Kubernetes manifests included

## Quick Start

### Running Locally

```bash
# Build and run
go build -o grocery-store-api .
./grocery-store-api

# Or use go run
go run main.go
```

The server will start on `http://localhost:8081`.

### Running with Docker

```bash
# Build the Docker image
docker build -t grocery-store-api:local .

# Run the container
docker run -p 8081:8081 grocery-store-api:local
```

### Deploying to Kind

```bash
# Create a Kind cluster
kind create cluster --name grocery-cluster

# Build and load the image
docker build -t grocery-store-api:local .
kind load docker-image grocery-store-api:local --name grocery-cluster

# Deploy to Kubernetes
kubectl apply -f k8s/ --context kind-grocery-cluster

# Port forward to access locally
kubectl port-forward svc/grocery-store-api 8081:8081 --context kind-grocery-cluster
```

## Testing

A verification script is included to test all endpoints:

```bash
./verify.sh
```

This script will test:
- Status endpoint
- Product listing
- Cart creation and management
- Order creation and retrieval

## API Documentation

For detailed API documentation including all endpoints, request/response formats, and examples, see [API_DOCS.md](./API_DOCS.md).

## Project Structure

```
grocery-store-api/
├── main.go              # Application entry point
├── handlers/            # HTTP request handlers
│   └── handlers.go
├── models/              # Data models
│   └── models.go
├── store/               # In-memory data storage
│   └── store.go
├── k8s/                 # Kubernetes manifests
│   ├── deployment.yaml
│   └── service.yaml
├── Dockerfile           # Docker build configuration
├── verify.sh            # API verification script
└── GROCERY_STORE_DESIGN.md  # Original design specification
```

## License

See [LICENSE](../LICENSE) file for details.
