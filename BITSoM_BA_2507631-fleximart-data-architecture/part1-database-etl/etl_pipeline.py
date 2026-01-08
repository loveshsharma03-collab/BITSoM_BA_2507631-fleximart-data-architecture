import pandas as pd
import mysql.connector

# ==============================
# DATABASE CONNECTION
# ==============================

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="lovesh.S@69sQl",   # confirmed
    database="fleximart"
)
cursor = conn.cursor()

# ==============================
# STEP 1: CUSTOMERS ETL
# ==============================

customers = pd.read_csv("../data/customers.csv")

# Remove duplicate customers by customer_id
customers = customers.drop_duplicates(subset=["customer_id"])

# Fix registration_date (mixed formats safely)
customers["registration_date"] = pd.to_datetime(
    customers["registration_date"],
    errors="coerce",
    infer_datetime_format=True
)
customers = customers.dropna(subset=["registration_date"])
customers["registration_date"] = customers["registration_date"].dt.strftime("%Y-%m-%d")

# Fill missing emails
customers["email"] = customers["email"].fillna(
    customers["customer_id"].str.lower() + "@example.com"
)

# Standardize phone numbers
customers["phone"] = customers["phone"].astype(str)
customers["phone"] = customers["phone"].str.replace(r"\D", "", regex=True)
customers["phone"] = "+91-" + customers["phone"].str[-10:]

# Insert customers
for _, row in customers.iterrows():
    cursor.execute("""
        INSERT IGNORE INTO customers
        (first_name, last_name, email, phone, city, registration_date)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (
        row["first_name"],
        row["last_name"],
        row["email"],
        row["phone"],
        row["city"],
        row["registration_date"]
    ))

conn.commit()

# Build customer_id (C001) → DB customer_id map
cursor.execute("SELECT customer_id, email FROM customers")
email_to_dbid = {email: cid for cid, email in cursor.fetchall()}
customer_map = dict(
    zip(customers["customer_id"], customers["email"].map(email_to_dbid))
)

# ==============================
# STEP 2: PRODUCTS ETL
# ==============================

products = pd.read_csv("../data/products.csv")

products = products.drop_duplicates(subset=["product_id"])

# Handle missing prices
products["price"] = products["price"].fillna(products["price"].median())

# Standardize category names
products["category"] = products["category"].astype(str).str.strip().str.capitalize()

# Handle missing stock
products["stock_quantity"] = products["stock_quantity"].fillna(0).astype(int)

# Insert products
for _, row in products.iterrows():
    cursor.execute("""
        INSERT IGNORE INTO products
        (product_name, category, price, stock_quantity)
        VALUES (%s, %s, %s, %s)
    """, (
        row["product_name"],
        row["category"],
        row["price"],
        row["stock_quantity"]
    ))

conn.commit()

# Build product_id (P001) → DB product_id map
cursor.execute("SELECT product_id, product_name FROM products")
name_to_dbid = {name: pid for pid, name in cursor.fetchall()}
product_map = dict(
    zip(products["product_id"], products["product_name"].map(name_to_dbid))
)

# ==============================
# STEP 3: SALES → ORDERS & ORDER_ITEMS
# ==============================

sales = pd.read_csv("../data/sales.csv")

# Remove duplicate transactions
sales = sales.drop_duplicates(subset=["transaction_id"])

# Parse mixed date formats SAFELY
sales["transaction_date"] = pd.to_datetime(
    sales["transaction_date"],
    errors="coerce",
    infer_datetime_format=True
)

# Drop rows with invalid critical data
sales = sales.dropna(
    subset=["transaction_date", "customer_id", "product_id", "quantity", "unit_price"]
)

sales["transaction_date"] = sales["transaction_date"].dt.strftime("%Y-%m-%d")

# Insert orders and order_items
for _, row in sales.iterrows():
    customer_db_id = customer_map.get(row["customer_id"])
    product_db_id = product_map.get(row["product_id"])

    if customer_db_id is None or product_db_id is None:
        continue

    total_amount = row["quantity"] * row["unit_price"]

    cursor.execute("""
        INSERT INTO orders
        (customer_id, order_date, total_amount, status)
        VALUES (%s, %s, %s, %s)
    """, (
        customer_db_id,
        row["transaction_date"],
        total_amount,
        row["status"]
    ))

    order_id = cursor.lastrowid

    cursor.execute("""
        INSERT INTO order_items
        (order_id, product_id, quantity, unit_price, subtotal)
        VALUES (%s, %s, %s, %s, %s)
    """, (
        order_id,
        product_db_id,
        row["quantity"],
        row["unit_price"],
        total_amount
    ))

conn.commit()

# ==============================
# DATA QUALITY REPORT
# ==============================

with open("data_quality_report.txt", "w") as f:
    f.write("DATA QUALITY REPORT\n")
    f.write("===================\n\n")
    f.write(f"Customers Records Loaded: {len(customers)}\n")
    f.write(f"Products Records Loaded: {len(products)}\n")
    f.write(f"Sales Records Processed: {len(sales)}\n\n")
    f.write("Checks Performed:\n")
    f.write("- Duplicate records removed\n")
    f.write("- Missing emails handled\n")
    f.write("- Missing prices handled\n")
    f.write("- Missing stock handled\n")
    f.write("- Mixed date formats standardized\n")
    f.write("- Surrogate keys via AUTO_INCREMENT\n")

print("\nETL PIPELINE COMPLETED SUCCESSFULLY")
print("DATA QUALITY REPORT GENERATED")

cursor.close()
conn.close()
