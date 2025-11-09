# DuckDB UI Setup

This repository provides multiple ways to run DuckDB with a web-based user interface.

## Quick Start

### Option 1: Duck-UI (Third-Party Web Interface) - Recommended for Docker Users

**Start Duck-UI:**
```bash
./start-duck-ui.sh
# or
docker-compose up -d duck-ui
```

Access at: **http://localhost:5522**

**Features:**
- Web-based SQL editor
- Data visualization
- Query history
- Works with DuckDB WASM in the browser
- No local DuckDB installation needed

---

### Option 2: Official DuckDB UI (Docker)

**Start Official DuckDB UI:**
```bash
./start-official-ui.sh
# or
docker-compose --profile official up -d duckdb-official
```

Access at: **http://localhost:4213**

---

### Option 3: Official DuckDB UI (Local Install)

**Setup (one-time):**
```bash
chmod +x setup-duckdb.sh
./setup-duckdb.sh
```

**Start DuckDB with UI:**
```bash
./duckdb -ui
# or with a specific database:
./duckdb -ui databases/mydb.duckdb
```

Access at: **http://localhost:4213**

---

## Loading Sample Data

### With Local DuckDB:
```bash
./duckdb databases/sample.duckdb < init-sample-data.sql
./duckdb -ui databases/sample.duckdb
```

### With SQL in the UI:
Open the UI and run the contents of `init-sample-data.sql`

---

## Sample Queries

Once you have the sample data loaded, try these queries in the UI:

```sql
-- View all customers
SELECT * FROM customers;

-- View all orders
SELECT * FROM orders;

-- Customer summary with total spending
SELECT * FROM customer_summary
ORDER BY total_spent DESC;

-- Top spending customers
SELECT
    c.name,
    c.country,
    SUM(o.amount) as total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name, c.country
ORDER BY total_spent DESC
LIMIT 5;

-- Orders by status
SELECT
    status,
    COUNT(*) as order_count,
    SUM(amount) as total_amount
FROM orders
GROUP BY status;
```

---

## Project Structure

```
.
├── docker-compose.yml          # Docker setup for both UI options
├── setup-duckdb.sh            # Setup script for local DuckDB
├── start-duck-ui.sh           # Quick start for Duck-UI
├── start-official-ui.sh       # Quick start for official UI
├── init-sample-data.sql       # Sample data initialization
├── data/                      # Directory for data files (CSV, Parquet, etc.)
└── databases/                 # Directory for DuckDB database files
```

---

## Working with Data Files

### CSV Files
```sql
-- Read CSV
SELECT * FROM 'data/myfile.csv';

-- Create table from CSV
CREATE TABLE mytable AS SELECT * FROM 'data/myfile.csv';
```

### Parquet Files
```sql
-- Read Parquet
SELECT * FROM 'data/myfile.parquet';

-- Create table from Parquet
CREATE TABLE mytable AS SELECT * FROM 'data/myfile.parquet';
```

### Export Data
```sql
-- Export to CSV
COPY (SELECT * FROM customers) TO 'data/customers_export.csv' (HEADER, DELIMITER ',');

-- Export to Parquet
COPY (SELECT * FROM customers) TO 'data/customers_export.parquet' (FORMAT PARQUET);
```

---

## Comparison: Duck-UI vs Official DuckDB UI

| Feature | Duck-UI | Official DuckDB UI |
|---------|---------|-------------------|
| **Installation** | Docker only | Docker or local binary |
| **Port** | 5522 | 4213 |
| **Backend** | DuckDB WASM (browser) | DuckDB native |
| **Performance** | Good for small/medium data | Better for large datasets |
| **Data Persistence** | Browser-based | File-based databases |
| **Use Case** | Quick analysis, demos | Production, large datasets |

---

## Stopping Services

### Duck-UI:
```bash
docker-compose down
```

### Official DuckDB UI (Docker):
```bash
docker-compose --profile official down
```

### Local DuckDB:
Just close the terminal or press `Ctrl+C`

---

## Troubleshooting

### Port Already in Use
If port 5522 or 4213 is already in use, edit `docker-compose.yml` and change the port mapping:
```yaml
ports:
  - "YOUR_PORT:5522"  # for Duck-UI
  # or
  - "YOUR_PORT:4213"  # for Official UI
```

### Docker Permission Issues
If you get permission errors with Docker:
```bash
sudo usermod -aG docker $USER
# Then log out and log back in
```

### Can't Access UI in Browser
- Check if the service is running: `docker-compose ps`
- Check logs: `docker-compose logs -f`
- Verify the port is not blocked by firewall

---

## Advanced Usage

### Persistent Databases
Place your `.duckdb` files in the `databases/` directory. They will be accessible from both Docker containers.

### Loading Large Datasets
```sql
-- Load from remote URL
CREATE TABLE mytable AS SELECT * FROM 'https://example.com/data.parquet';

-- Load from S3 (requires httpfs extension)
INSTALL httpfs;
LOAD httpfs;
SET s3_region='us-east-1';
SELECT * FROM 's3://bucket/path/file.parquet';
```

### Using Extensions
```sql
-- List available extensions
SELECT * FROM duckdb_extensions();

-- Install and load an extension
INSTALL spatial;
LOAD spatial;
```

---

## Resources

- [Official DuckDB Documentation](https://duckdb.org/docs/)
- [DuckDB UI Documentation](https://duckdb.org/docs/stable/core_extensions/ui)
- [Duck-UI GitHub](https://github.com/caioricciuti/duck-ui)
- [DuckDB Extensions](https://duckdb.org/docs/extensions/overview)

---

## License

This setup is provided as-is for working with DuckDB. Refer to individual project licenses:
- DuckDB: MIT License
- Duck-UI: Check the project repository
