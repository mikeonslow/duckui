#!/bin/bash

# Start script for official DuckDB UI using Docker

echo "Starting Official DuckDB UI with Docker Compose..."
echo ""
echo "This will start the official DuckDB UI on port 4213"
echo ""

# Create directories if they don't exist
mkdir -p data databases

# Start Docker Compose with official profile
docker-compose --profile official up -d duckdb-official

echo ""
echo "DuckDB Official UI is starting..."
echo "Access it at: http://localhost:4213"
echo ""
echo "To stop: docker-compose --profile official down"
echo "To view logs: docker-compose logs -f duckdb-official"
