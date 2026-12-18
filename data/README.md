# Dataset

[← Back to Project Overview](../README.md)

## Table of Contents

- [Dataset Overview](#dataset-overview)
- [Data Source and Licence](#data-source-and-licence)
- [Directory Structure](#directory-structure)
- [Data Preparation](#data-preparation)
- [Database Import](#database-import)
- [Responsible Data Handling](#responsible-data-handling)

## Dataset Overview

This project uses the DataCo Smart Supply Chain dataset, which contains historical supply chain transactions covering orders, shipping, products, customers and financial performance.

| Attribute | Description |
|---|---|
| Original records | 180,519 |
| Original columns | 53 |
| Unique orders | 65,752 |
| Analysis period | January 2015 – January 2018 |
| Geographical markets | 5 |
| Data granularity | Order-item level |

## Data Source and Licence

DataCo SMART SUPPLY CHAIN FOR BIG DATA ANALYSIS.

Authors: Fabian Constante, Fernando Silva and António Pereira (2019).

- Source: https://data.mendeley.com/datasets/8gx2fvg2k6/5
- DOI: 10.17632/8gx2fvg2k6.5
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

The dataset was modified through data cleaning, feature engineering
and removal of unnecessary customer information.

The original dataset is not redistributed in this repository.
The Power BI report contains a reduced analytical version of the data.

## Directory Structure

    data/
    ├── raw/
    ├── interim/
    └── processed/

| Folder | Purpose |
|---|---|
| raw/ | Original dataset |
| interim/ | Cleaned dataset |
| processed/ | Final analytical dataset |

These folders are excluded from Git version control.

## Data Preparation

1. Download the original dataset from its source.
2. Place the CSV file in the `data/raw/` directory.
3. Run the data quality notebook.
4. Run the feature engineering notebook.
5. The processed dataset will be generated in `data/processed/`.

## Database Import

Create a PostgreSQL database and configure the connection settings using the `.env.example` template.

Install the required Python dependencies and run:

    python scripts/import_to_postgres.py

The processed dataset will be imported into the `public.supply_chain_orders` table.

## Responsible Data Handling

Unnecessary customer information was removed from the analytical dataset because it is not required for the business objectives.

The original dataset remains unchanged and is stored locally.