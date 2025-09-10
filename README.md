# dbt BI Demo Project

This is a comprehensive dbt (data build tool) project showcasing a BI-ready data warehouse structure with proper schema organization using DuckDB as the database.

## Project Structure

```
dbt_demo/
├── models/
│   ├── staging/                # Staging layer - raw data ingestion
│   │   ├── stg_customers.sql   # Customer staging view
│   │   ├── stg_products.sql    # Product staging view  
│   │   ├── stg_orders.sql      # Order staging view
│   │   └── schema.yml          # Staging layer documentation and tests
│   ├── mart/                   # Mart layer - BI-ready models
│   │   ├── dim_customers.sql   # Customer dimension with regional classification
│   │   ├── dim_products.sql    # Product dimension with segmentation
│   │   ├── fct_orders.sql      # Fact table with enriched order data
│   │   ├── sales_summary.sql   # Aggregated sales analysis view
│   │   └── schema.yml          # Mart layer documentation
│   ├── demo/                   # Original demo models
│   │   ├── customers.sql       # Customer information table
│   │   ├── products.sql        # Product catalog table
│   │   ├── orders.sql          # Customer orders table
│   │   ├── customer_order_summary.sql  # Aggregated view
│   │   └── schema.yml          # Documentation and tests
│   └── example/                # Default example models
│       ├── my_first_dbt_model.sql
│       ├── my_second_dbt_model.sql
│       └── schema.yml
├── dbt_project.yml             # Project configuration
└── README.md                   # This file
```

## BI Schema Architecture

**Staging Layer (stg_*):**
- Raw data ingestion and basic validation
- Views that mirror source systems
- Data type consistency and basic cleaning

**Mart Layer:**
- **dim_customers**: Customer dimension with regional classification
- **dim_products**: Product dimension with price segmentation and grouping
- **fct_orders**: Fact table with complete order details and validation
- **sales_summary**: Aggregated view for BI reporting with time dimensions

## Key BI Features

- **Dimensional Modeling**: Proper star schema with facts and dimensions
- **Data Quality**: 30 comprehensive tests ensuring data integrity
- **Time Intelligence**: Year, quarter, month partitioning for time-based analysis
- **Segmentation**: Customer regions and product price segments for analysis
- **Data Validation**: Amount validation between calculated and stored values
- **Documentation**: Complete column-level documentation for BI users

## Setup Instructions

This project was set up using conda for package management:

1. **Install dbt with conda:**
   ```bash
   conda install -c conda-forge dbt-core -y
   ```

2. **Initialize the project:**
   ```bash
   dbt init dbt_demo
   ```

3. **Run the complete pipeline:**
   ```bash
   cd dbt_demo
   dbt run
   ```

4. **Run comprehensive tests:**
   ```bash
   dbt test
   ```

5. **Generate and serve documentation:**
   ```bash
   dbt docs generate
   dbt docs serve
   ```

## BI-Ready Metrics

The project provides these key business metrics:
- Total revenue by region, category, and time period
- Unique customers and products
- Order quantity and value statistics
- Price segment analysis
- Geographic performance metrics

## Database

This project uses **DuckDB** as the database, which is a lightweight, in-process SQL OLAP database management system ideal for BI workloads.

## Access Documentation

The comprehensive dbt documentation is available at: http://localhost:8080

## BI Use Cases

- Sales performance analysis by region and product category
- Customer segmentation and buying patterns
- Product performance and pricing strategy analysis
- Time-based trend analysis