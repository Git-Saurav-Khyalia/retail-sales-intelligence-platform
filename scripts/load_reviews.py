import pandas as pd
import traceback
from sqlalchemy import create_engine, text
from urllib.parse import quote_plus

# ==========================================================
# MySQL Configuration
# ==========================================================

USERNAME = "root"
PASSWORD = "Sarojdevi@123"   # <-- Replace with your password
HOST = "localhost"
PORT = "3306"
DATABASE = "retail_sales"

# Encode password (important if it contains @, #, %, etc.)
PASSWORD = quote_plus(PASSWORD)

# ==========================================================
# Create Connection
# ==========================================================

engine = create_engine(
    f"mysql+pymysql://{USERNAME}:{PASSWORD}@{HOST}:{PORT}/{DATABASE}"
)

# ==========================================================
# Test Connection
# ==========================================================

try:
    with engine.connect() as conn:
        version = conn.execute(text("SELECT VERSION();")).fetchone()
        print("=" * 60)
        print("✅ Connected Successfully!")
        print("MySQL Version:", version[0])
        print("=" * 60)
except Exception as e:
    print("❌ Connection Failed")
    print(e)
    exit()

# ==========================================================
# Read CSV
# ==========================================================

csv_path = r"C:\Users\BIT\Downloads\RetailSalesPlatform\data\cleaned\reviews_clean.csv"

reviews = pd.read_csv(csv_path)

print(f"\nCSV Loaded Successfully")
print(f"Total Rows in CSV : {len(reviews)}")

# ==========================================================
# Empty Existing Table
# ==========================================================

with engine.begin() as conn:
    conn.execute(text("TRUNCATE TABLE reviews"))

print("Existing data removed from reviews table.")

print("Rows before removing duplicates:", len(reviews))

reviews = reviews.drop_duplicates(
    subset=["review_id"],
    keep="first"
)

print("Rows after removing duplicates:", len(reviews))

# ==========================================================
# Upload Data
# ==========================================================

print("\nUploading data to MySQL...")

try:
    reviews.to_sql(
        name="reviews",
        con=engine,
        if_exists="append",
        index=False,
        chunksize=1000,
        
    )

    print("Import Successful!")

except Exception:
    print("\n===== FULL ERROR =====")
    traceback.print_exc() 

# ==========================================================
# Verify Import
# ==========================================================

with engine.connect() as conn:
    total = conn.execute(text("SELECT COUNT(*) FROM reviews")).scalar()

print("=" * 60)
print(f"Rows in MySQL Table : {total}")
print("=" * 60)

if total == len(reviews):
    print("🎉 SUCCESS! All rows imported correctly.")
else:
    print("⚠ Warning!")
    print(f"CSV Rows   : {len(reviews)}")
    print(f"MySQL Rows : {total}")