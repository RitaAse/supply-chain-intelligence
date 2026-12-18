# Supply Chain Intelligence

An end-to-end business intelligence project analysing supply chain operations, shipping performance and commercial profitability using Python, PostgreSQL, SQL and Power BI.

## Project Overview

This project evaluates historical supply chain transactions to identify operational challenges, assess financial performance and recommend areas for business improvement.

The analysis goes beyond reporting performance metrics by connecting business findings to recommended actions and measurable success indicators.

## Table of Contents

- [Business Objectives](#business-objectives)
- [Dataset Overview](#dataset-overview)
- [Technology Stack](#technology-stack)
- [Project Workflow](#project-workflow)
- [Interactive Power BI Dashboard](#interactive-power-bi-dashboard)
- [Dashboard Walkthrough](#dashboard-walkthrough)
- [Dashboard Overview](#dashboard-overview)
- [Key Business Findings](#key-business-findings)
- [Potential Business Value](#potential-business-value)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
- [Data Privacy and Validation](#data-privacy-and-validation)
- [Further Documentation](#further-documentation)
- [Limitations](#limitations)

## Business Objectives

- Assess how effectively the business meets its shipping commitments.
- Identify underperforming shipping services.
- Evaluate operational performance across geographical markets.
- Analyse revenue, profitability and product performance.
- Identify opportunities for operational and commercial improvement.

## Dataset Overview

| Metric | Value |
|---|---:|
| Order-item records | 180,519 |
| Unique orders | 65,752 |
| Non-canceled orders | 62,897 |
| Geographical markets | 5 |
| Analysis period | Jan 2015 – Jan 2018 |

Source: DataCo Smart Supply Chain Dataset.

See the [Dataset Documentation](data/README.md) for data access and preparation instructions.

## Technology Stack

| Tool | Purpose |
|---|---|
| Python (Pandas) | Data cleaning, validation and feature engineering |
| PostgreSQL | Data storage and management |
| SQLAlchemy and Psycopg | Database integration |
| SQL | Business analysis |
| Power BI and DAX | Interactive reporting and business metrics |
| TopoJSON | Custom geographical market visualisation |

## Project Workflow

```mermaid
flowchart TD
    A[Raw Dataset] --> B[Data Quality and Cleaning]
    B --> C[Cleaned Dataset]
    C --> D[Feature Engineering]
    D --> E[Processed Dataset]
    E --> F[PostgreSQL]
    F --> G[SQL Business Analysis]
    F --> H[Power BI Dashboard]
    G --> I[Business Insights]
    H --> I
    I --> J[Recommendations and Improvement Opportunities]
```

## Interactive Power BI Dashboard

[Download the Power BI Report (.pbix)](powerbi/supply_chain_intelligence.pbix)

Open the report in Microsoft Power BI Desktop to explore:

- Interactive filters and slicers.
- Country-level financial drill-through.
- Custom report tooltips.
- Dynamic KPIs.
- Report navigation and bookmarks.

## Dashboard Walkthrough

The video demonstrates the interactive features of the
Power BI dashboard, including report navigation, market
filters, country-level drill-through and custom tooltips.

https://github.com/user-attachments/assets/55673a11-a5b5-4c95-b269-4c89ffce1fe9


## Dashboard Overview

### 1. Executive Overview

Provides an overview of order volumes, delivery performance,
cancellations, geographical distribution and monthly trends.

![Executive Overview](images/01_executive_overview.png)

### 2. Transportation & Logistics Performance

Evaluates shipping durations, schedule reliability and
performance differences across shipping modes and markets.

![Transportation and Logistics](images/02_transportation_logistics.png)

### 3. Financial & Commercial Performance

Analyses recorded revenue, profitability, product performance,
loss-making orders and discount strategies.

![Financial and Commercial Performance](images/03_financial_commercial.png)

### 4. Business Insights & Recommendations

Connects business findings to recommended actions,
improvement priorities and measurable success indicators.

![Business Insights](images/04_business_insights.png)

### Additional Dashboard Features

#### Country Financial Performance

Enables detailed financial analysis at country level
through drill-through navigation.

![Country Financial Performance](images/05_country_financial_performance.png)

#### Order Status Comparison

A custom tooltip comparing financial performance across
all orders and non-canceled orders.

![Order Status Comparison](images/06_order_status_comparison.png)

## Key Business Findings

| Finding | Business Recommendation |
|---|---|
| 54.82% of all orders are classified as late. | Prioritise shipping reliability improvements. |
| First Class records 100% schedule exceedance among non-canceled orders. | Validate shipping records and review the one-day service commitment. |
| Second Class and Standard Class both take approximately four days. | Restore the intended Second Class speed advantage or revise its service offering. |
| Standard Class contributes approximately 42% of schedule exceedances. | Prioritise improvements based on affected order volume. |
| 21.13% of non-canceled orders are loss-making despite a 12.03% overall margin. | Investigate underperforming markets, products and transactions. |
| Canceled orders account for 1.41M in recorded net sales. | Identify preventable cancellations and associated financial exposure. |

## Potential Business Value

An illustrative scenario shows that a 10% relative reduction in Standard Class schedule exceedances could result in approximately 1,500 fewer orders exceeding their shipping schedules over the analysed period.

Additional commercial improvement opportunities are discussed in the Business Value Assessment.

These scenarios are hypothetical and do not represent achieved improvements.

## Repository Structure

```text
supply-chain-intelligence/
├── data/
│   └── README.md
├── notebooks/
│   ├── 01_data_quality.ipynb
│   └── 02_feature_engineering.ipynb
├── scripts/
│   └── import_to_postgres.py
├── sql/
│   └── 01_data_quality.sql
    └── 02_core_kpis.sql
    └── 03_delivery_analysis.sql
    └── 04_logistics_analysis.sql
    └── 05_business_analysis.sql
├── powerbi/
├── images/
├── docs/
│   ├── business_analysis.md
│   ├── business_value_assessment.md
│   └── technical_documentation.md
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Getting Started

1. Download the dataset using the instructions in the [Dataset Documentation](data/README.md).
2. Install the Python dependencies:

```bash
pip install -r requirements.txt
```

3. Run the data quality notebook followed by the feature engineering notebook.
4. Create a PostgreSQL database.
5. Copy `.env.example` to `.env` and provide your database credentials.
6. Import the processed dataset:

```bash
python scripts/import_to_postgres.py
```

7. Run the SQL analysis scripts in numerical order
   against the PostgreSQL database.

## Data Privacy and Validation

Unnecessary customer information was removed during preprocessing and from the Power BI data model.

Database credentials are stored separately and excluded from version control.

Financial reconciliation was performed to assess the consistency of recorded revenue and profit calculations.

Raw, intermediate and processed datasets are excluded from the repository.

## Further Documentation

- [Business Analysis](docs/business_analysis.md)
- [Business Value Assessment](docs/business_value_assessment.md)
- [Technical Documentation](docs/technical_documentation.md)
- [Dataset Documentation](data/README.md)

## Limitations

Recorded shipping durations do not confirm actual customer deliveries, and financial values do not confirm payment settlement.

Observed performance patterns do not establish causal relationships. Recommended improvements require further operational and commercial investigation.

## Author

**Rita Asemota**

MSc Data-Driven Design

Data Analytics | Business Intelligence | Data & AI Solutions

[↑ Back to Top](#supply-chain-intelligence)