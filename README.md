# Energy Bill Database Schema

A PostgreSQL relational database schema for storing utility bill data, customer information, consumption readings, and derived energy usage insights.

## Overview

This project provides a normalized PostgreSQL database design for utility bill data extracted from energy bills. It includes relational tables, primary and foreign key relationships, validation constraints, indexes, and sample data for testing.

## Project Structure

```text
energy-bill-database/
├── create_sql_files.py
├── energy_bill_database/
│   ├── schema.sql
│   └── sample_data.sql
├── README.md
└── .gitignore
```

## Database Tables

The schema contains four relational tables:

### Customers

Stores customer information including:

* Customer number
* Full name
* Contact details
* Service address

### UtilityBills

Stores utility bill information including:

* Utility provider
* Account and meter numbers
* Billing period
* Due date
* Electricity consumption (kWh)
* Energy charges
* Taxes and fees
* Total amount due

### ConsumptionReadings

Stores meter readings associated with each utility bill, including:

* Reading date
* Reading type
* Meter reading
* Interval consumption
* Estimated reading flag

### EnergyInsights

Stores derived analytical insights such as:

* Usage trends
* Cost trends
* Peak usage
* Anomalies
* Energy efficiency recommendations
* Confidence scores

## Entity Relationships

```text
Customers
    │
    ├──────────────┐
    │              │
    ▼              ▼
UtilityBills   EnergyInsights
    │              ▲
    └──────────────┘
           │
           ▼
ConsumptionReadings
```

* One customer can have many utility bills.
* One utility bill can contain many consumption readings.
* One customer can have multiple energy insights.
* Energy insights may optionally reference a specific utility bill.

## Requirements

* PostgreSQL 17.x (or compatible)
* PostgreSQL command-line client (`psql`)
* Python 3.x (optional, for regenerating the SQL scripts)

## Regenerating the SQL Files

The repository includes a helper script that recreates both SQL files.

Run:

```bash
python create_sql_files.py
```

This generates:

```text
energy_bill_database/
├── schema.sql
└── sample_data.sql
```

## Creating the Database

Create a PostgreSQL database:

```bash
createdb -U postgres energy_bill_db
```

## Creating the Schema

Execute the schema script:

```bash
psql -U postgres -d energy_bill_db -f energy_bill_database/schema.sql
```

This creates:

* customers
* utility_bills
* consumption_readings
* energy_insights

## Loading Sample Data

Populate the database with sample records:

```bash
psql -U postgres -d energy_bill_db -f energy_bill_database/sample_data.sql
```

The sample dataset includes:

* 2 customers
* 3 utility bills
* 6 consumption readings
* 3 energy insights

## Verifying the Installation

List all tables:

```bash
psql -U postgres -d energy_bill_db -c "\dt"
```

Verify the utility bill records:

```bash
psql -U postgres -d energy_bill_db -c "SELECT bill_id, customer_id, utility_provider, billing_period_start, billing_period_end, total_consumption_kwh, total_amount_due FROM utility_bills ORDER BY bill_id;"
```

Verify the relationships:

```bash
psql -U postgres -d energy_bill_db -c "SELECT c.full_name, ub.bill_id, ub.total_consumption_kwh, ei.insight_type, ei.summary FROM customers c JOIN utility_bills ub ON c.customer_id = ub.customer_id LEFT JOIN energy_insights ei ON ub.bill_id = ei.bill_id ORDER BY ub.bill_id, ei.insight_id;"
```

## Features

* Normalized relational schema
* Primary and foreign key relationships
* Validation using CHECK constraints
* UNIQUE constraints
* Indexed foreign keys
* Transaction-based DDL and DML scripts
* Sample dataset for testing
* Compatible with PostgreSQL 17.x

## Tested Environment

The schema and sample data were successfully executed and verified using PostgreSQL 17.2.
