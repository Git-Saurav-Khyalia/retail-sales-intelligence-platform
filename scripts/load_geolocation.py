import pandas as pd
from sqlalchemy import create_engine
from urllib.parse import quote_plus

USERNAME = "root"
PASSWORD = quote_plus("Sarojdevi@123")   # <-- Put your real password here
HOST = "localhost"
PORT = "3306"
DATABASE = "retail_sales"

engine = create_engine(
    f"mysql+pymysql://{USERNAME}:{PASSWORD}@{HOST}:{PORT}/{DATABASE}"
)

geo = pd.read_csv("data/cleaned/geolocation_clean.csv")

print("CSV Rows:", len(geo))

with engine.connect() as conn:
    print("Connected Successfully!")

from sqlalchemy import text

# Empty table first
with engine.begin() as conn:
    conn.execute(text("TRUNCATE TABLE geolocation"))

print("Table truncated.")

chunk_size = 50000
total = len(geo)

for start in range(0, total, chunk_size):
    end = min(start + chunk_size, total)

    geo.iloc[start:end].to_sql(
        "geolocation",
        con=engine,
        if_exists="append",
        index=False,
        method="multi",
        chunksize=1000
    )

    print(f"Inserted {end:,} / {total:,} rows")

# Verify
with engine.connect() as conn:
    count = conn.execute(
        text("SELECT COUNT(*) FROM geolocation")
    ).scalar()

print(f"\nRows in MySQL: {count:,}")