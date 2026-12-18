# Adding imports and connection settings
import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine


PROJECT_ROOT = Path(__file__).resolve().parent.parent

load_dotenv(PROJECT_ROOT / ".env")

DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")


# Adding a connection check
required_settings = {
    "DB_HOST": DB_HOST,
    "DB_PORT": DB_PORT,
    "DB_NAME": DB_NAME,
    "DB_USER": DB_USER,
    "DB_PASSWORD": DB_PASSWORD,
}

missing_settings = [
    name for name, value in required_settings.items()
    if not value
]

if missing_settings:
    raise ValueError(
        f"Missing database settings: {', '.join(missing_settings)}"
    )

# Creating the SQLAlchemy connection:

from sqlalchemy import URL

connection_url = URL.create(
    drivername="postgresql+psycopg",
    username=DB_USER,
    password=DB_PASSWORD,
    host=DB_HOST,
    port=int(DB_PORT),
    database=DB_NAME,
)

engine = create_engine(connection_url)

# Testing the connection before importing
from sqlalchemy import text

with engine.connect() as connection:
    result = connection.execute(text("SELECT current_database()"))
    print("Connected to database:", result.scalar())


# Define the path to the processed CSV
csv_path = PROJECT_ROOT / "data" / "processed" / "supply_chain_analysis.csv"

# Check that the file exists
if not csv_path.exists():
    raise FileNotFoundError(f"CSV file not found: {csv_path}")

# Load the processed data
df = pd.read_csv(csv_path)

print("Rows in CSV:", len(df))
print("Columns in CSV:", len(df.columns))

# Import data into PostgreSQL
df.to_sql(
    name="supply_chain_orders",
    con=engine,
    schema="public",
    if_exists="fail",
    index=False,
    chunksize=2000,
)

print("Data imported successfully!")