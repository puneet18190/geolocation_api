#!/bin/bash

set -e

echo "Starting Geolocation API Docker setup..."

echo "Building containers..."
docker compose build

echo "Starting containers..."
docker compose up -d

echo "Waiting for DB to be ready..."
sleep 10

echo "Creating database..."
docker compose exec api rails db:create || true

echo "Running migrations..."
docker compose exec api rails db:migrate

echo "Running tests..."
docker compose exec api bundle exec rspec

echo "Setup complete!"
echo "API running at: http://localhost:3000"

echo "Attaching real-time logs (Ctrl+C to exit logs)..."
docker compose logs -f api