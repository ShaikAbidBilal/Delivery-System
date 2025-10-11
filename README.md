# Delivery Management System

## Assignment Submission
This is a complete Delivery Management System built with Go, PostgreSQL, and Redis.

## Features
- User authentication and authorization
- Order management with status tracking
- Real-time order status updates
- Role-based access (Customer/Admin)
- Containerized with Docker

## How to Run

### Prerequisites
- Go 1.21+
- Docker Desktop

### Quick Start
1. Clone this repository
2. Run: `docker-compose up --build`
3. Access API at: http://localhost:8080

### API Endpoints
- `GET /health` - Health check
- `POST /api/orders` - Create order
- `GET /api/orders` - Get orders

## Architecture
- **Backend**: Go with Gorilla Mux
- **Database**: PostgreSQL
- **Cache**: Redis
- **Container**: Docker

## Testing
Run: `go test ./...`