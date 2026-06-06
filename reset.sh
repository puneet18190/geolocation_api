#!/bin/bash

echo "Stopping containers..."
docker compose down -v

echo "Removing images..."
docker system prune -f

echo "Cleanup done"