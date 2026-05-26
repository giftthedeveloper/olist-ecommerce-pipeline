# Olist Ecommerce Pipeline

A data pipeline that loads Olist ecommerce data from CSV files into Postgres and transforms it using dbt.

## What you need

- Docker
- Python 3.13+
- uv

## How to run

**1. Start the database**
```bash
docker compose up -d
```

**2. Load the data**
```bash
uv run main.py
```

This reads the CSV files from the `data/` folder and loads them into Postgres.

**3. Run the dbt transformations**
```bash
cd olist_dbt
uv run dbt run
```

**4. Run tests**
```bash
uv run dbt test
```

## dbt models

The models are split into 3 layers:

- `staging` — cleans and casts the raw tables
- `intermediate` — joins staging models together
- `marts` — final analytics tables

### Mart models

| Model | Description |
|---|---|
| `mart_revenue_by_category` | Total revenue per product category |
| `mart_order_fulfillment` | Average delivery time per seller state |
| `mart_customer_retention` | Customers who placed more than one order |
