#!/bin/bash

# Quick start script for Duck-UI (third-party web interface)

echo "Starting Duck-UI with Docker Compose..."
echo ""
echo "This will start the Duck-UI web interface on port 5522"
echo ""

# Create directories if they don't exist
mkdir -p data databases

# Start Docker Compose
docker-compose up -d duck-ui

echo ""
echo "Duck-UI is starting..."
echo "Access it at: http://localhost:5522"
echo ""
echo "To stop: docker-compose down"
echo "To view logs: docker-compose logs -f duck-ui"
