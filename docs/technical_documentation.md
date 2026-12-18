# Technical Documentation

[← Back to Project Overview](../README.md)

## Table of Contents

- [Technology Stack](#1-technology-stack)
- [Data Processing Workflow](#2-data-processing-workflow)
- [Data Quality and Preparation](#3-data-quality-and-preparation)
- [Feature Engineering](#4-feature-engineering)
- [PostgreSQL Integration](#5-postgresql-integration)
- [SQL Analysis](#6-sql-analysis)
- [Power BI Development](#7-power-bi-development)
- [KPI Definitions](#8-kpi-definitions)
- [Financial Validation](#9-financial-validation)
- [Data Privacy and Security](#10-data-privacy-and-security)
- [Analytical Limitations](#11-analytical-limitations)

## 1. Technology Stack

| Tool | Purpose |
|---|---|
| Python (Pandas) | Data quality assessment and feature engineering |
| Jupyter Notebook | Data preparation and exploration |
| PostgreSQL | Data storage and management |
| SQLAlchemy and Psycopg | Database connection and data import |
| SQL | Business analysis and data validation |
| Power BI | Interactive reporting and visualisation |
| DAX | Business metrics and calculations |
| TopoJSON | Custom geographical market visualisation |

## 2. Data Processing Workflow

    Raw Dataset
        ↓
    Data Quality and Cleaning
        ↓
    Cleaned Dataset
        ↓
    Feature Engineering
        ↓
    Processed Dataset
        ↓
    PostgreSQL
        ↓
    SQL Analysis
        ↓
    Power BI Dashboard
        ↓
    Business Insights and Recommendations

Each processing stage prepares the data for the next stage while keeping the original dataset unchanged.

## 3. Data Quality and Preparation

The original dataset contains 180,519 order-item records and 53 columns.

Data preparation included:

- Checking missing values and duplicate records.
- Reviewing data types and date formats.
- Validating order and order-item identifiers.
- Checking shipping duration and delivery status consistency.
- Reviewing financial values.
- Removing unnecessary customer information.

Negative-profit records were retained because they represent potential business losses rather than necessarily indicating data errors.

The cleaned dataset is exported for use in the feature engineering notebook.

## 4. Feature Engineering

Additional fields were created to support business analysis.

| Feature | Purpose |
|---|---|
| shipping_delay_days | Difference between actual and scheduled shipping days |
| is_shipping_delayed | Identifies shipping schedule exceedances |
| order_year | Annual analysis |
| order_month | Monthly analysis |
| order_quarter | Quarterly analysis |
| order_day_of_week | Weekly performance analysis |
| is_loss_making | Identifies negative-profit order items |

The final processed dataset is exported as `supply_chain_analysis.csv`.

## 5. PostgreSQL Integration

The processed dataset is imported into PostgreSQL using `import_to_postgres.py`.

The script:

- Loads database settings from environment variables.
- Checks that the required settings and CSV file exist.
- Tests the database connection.
- Imports records in batches of 2,000.

The data is stored in `public.supply_chain_orders`.

## 6. SQL Analysis

SQL was used to investigate:

- Overall delivery performance.
- Shipping performance by market, region and country.
- Actual versus scheduled shipping durations.
- Monthly performance trends.
- Product category performance.
- Customer segment performance.
- Delivery performance across order value groups.

SQL techniques include joins where required, aggregations, conditional filtering, CTEs and window functions such as LAG and NTILE.

Distinct order identifiers were used for order-level analysis to avoid counting multiple items from the same order as separate orders.

## 7. Power BI Development

The dashboard contains four main reporting pages.

| Page | Purpose |
|---|---|
| Executive Overview | Overall order and delivery performance |
| Transportation & Logistics | Shipping efficiency and schedule reliability |
| Financial & Commercial | Revenue, profitability and commercial performance |
| Business Insights | Findings, recommendations and success indicators |

Supporting pages include:

- Country Financial Performance drill-through.
- Order Status Comparison tooltip.
- Financial Data Validation.

Power BI features include DAX measures, conditional formatting, custom tooltips, drill-through navigation, bookmarks, page navigation and a custom geographical map.

## 8. KPI Definitions

| KPI | Calculation |
|---|---|
| Total Orders | Distinct count of Order ID |
| Late Order Share | Late orders / Total orders |
| Cancellation Rate | Canceled orders / Total orders |
| Schedule Variance | Actual shipping days − Scheduled shipping days |
| Schedule Exceedance Rate | Orders exceeding schedule / Total orders in scope |
| Recorded Revenue | Sum of Order Item Total |
| Recorded Profit | Sum of Order Profit Per Order |
| Profit Margin | Recorded profit / Recorded revenue |
| Loss-making Order Share | Orders with negative total profit / Total orders in scope |
| Cancellation Exposure | Recorded net sales associated with canceled orders |

The executive overview includes all orders. Logistics and commercial metrics exclude canceled orders unless otherwise stated.

Financial values are aggregated at order-item level, while operational order counts use distinct order identifiers.

## 9. Financial Validation

Recorded revenue was compared with gross sales less discounts.

Recorded profit was compared with an estimate calculated from order-item revenue and recorded profit ratios.

| Validation | All Orders | Non-canceled Orders |
|---|---:|---:|
| Revenue discrepancy | 45.77 | 43.74 |
| Relative revenue discrepancy | 0.00014% | 0.00014% |
| Profit discrepancy | 6,439.57 | 6,200.66 |
| Relative profit discrepancy | 0.16% | 0.16% |

The differences are small relative to the overall financial values.

The original recorded revenue and profit fields were retained. The exact causes of the discrepancies were not independently established.

Aggregate validation does not guarantee the accuracy of every individual transaction.

## 10. Data Privacy and Security

- Unnecessary customer information was removed during preprocessing and from the Power BI data model.
- Original and processed datasets are excluded from GitHub.
- Database credentials are stored in a private `.env` file.
- An `.env.example` file provides configuration instructions.
- Relative file paths support reproducibility.
- Notebook outputs containing customer information are excluded from publication.

## 11. Analytical Limitations

The dataset does not provide sufficient information to establish operational root causes, actual customer delivery timestamps, payment settlement or the financial cost directly attributable to shipping delays.

Recommendations are based on observed performance patterns and require further business investigation before implementation.

[↑ Back to Top](#technical-documentation)