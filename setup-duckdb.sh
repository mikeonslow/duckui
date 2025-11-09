#!/bin/bash

# Setup script for DuckDB with UI
# This script downloads and sets up DuckDB CLI with the UI extension

set -e

DUCKDB_VERSION="v1.2.1"
PLATFORM="linux-amd64"
DUCKDB_URL="https://github.com/duckdb/duckdb/releases/download/${DUCKDB_VERSION}/duckdb_cli-${PLATFORM}.zip"

echo "Setting up DuckDB with UI..."

# Create directories
mkdir -p data databases

# Download DuckDB CLI
if [ ! -f "duckdb" ]; then
    echo "Downloading DuckDB CLI ${DUCKDB_VERSION}..."
    wget -q ${DUCKDB_URL} -O duckdb.zip
    unzip -q duckdb.zip
    rm duckdb.zip
    chmod +x duckdb
    echo "DuckDB CLI installed successfully!"
else
    echo "DuckDB CLI already exists."
fi

echo ""
echo "Setup complete!"
echo ""
echo "To start DuckDB with UI:"
echo "  ./duckdb -ui"
echo ""
echo "Or to use a specific database:"
echo "  ./duckdb -ui databases/mydb.duckdb"
echo ""
echo "The UI will be available at: http://localhost:4213"
