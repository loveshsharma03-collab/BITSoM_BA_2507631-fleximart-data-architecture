# Task 3.1: Star Schema Design Documentation

## Section 1: Schema Overview

### FACT TABLE: fact_sales

**Grain:**  
One row per product per order line item.

**Business Process:**  
Sales transactions.

**Measures (Numeric Facts):**
- quantity_sold: Number of units sold
- unit_price: Price per unit at time of sale
- discount_amount: Discount applied
- total_amount: Final amount (quantity_sold × unit_price − discount_amount)

**Foreign Keys:**
- date_key → dim_date
- product_key → dim_product
- customer_key → dim_customer


### DIMENSION TABLE: dim_date

**Purpose:**  
Date dimension for time-based analysis.

**Type:**  
Conformed dimension.

**Attributes:**
- date_key (PK): Surrogate key in YYYYMMDD format
- full_date: Actual date
- day_of_week: Monday, Tuesday, etc.
- month: 1–12
- month_name: January, February, etc.
- quarter: Q1, Q2, Q3, Q4
- year: Calendar year
- is_weekend: Boolean


### DIMENSION TABLE: dim_product

**Purpose:**  
Stores descriptive details about products.

**Attributes:**
- product_key (PK): Surrogate key
- product_id: Business product ID
- product_name: Product name
- category: Product category
- subcategory: Product subcategory
- brand: Brand name
- price: Standard product price


### DIMENSION TABLE: dim_customer

**Purpose:**  
Stores customer information for customer-level analysis.

**Attributes:**
- customer_key (PK): Surrogate key
- customer_id: Business customer ID
- customer_name: Customer full name
- email: Email address
- city: City
- state: State
- country: Country


## Section 2: Design Decisions

The star schema uses a transaction-level grain where each row in the fact table represents one product sold in an order. This granularity was chosen because it provides maximum flexibility for analysis at both detailed and aggregated levels. Surrogate keys are used instead of natural keys to improve join performance and to avoid issues caused by changes in business attributes such as customer details or product information. This design supports efficient drill-down and roll-up operations, allowing analysts to move from high-level summaries such as yearly sales down to detailed product-level transactions using dimension tables.


## Section 3: Sample Data Flow

**Source Transaction:**  
Order #101, Customer John Doe, Product Laptop, Quantity 2, Unit Price 50000.

**Data Warehouse Representation:**

**fact_sales**
{
  date_key: 20240115,
  product_key: 5,
  customer_key: 12,
  quantity_sold: 2,
  unit_price: 50000,
  discount_amount: 0,
  total_amount: 100000
}

**dim_date**
{
  date_key: 20240115,
  full_date: '2024-01-15',
  month: 1,
  quarter: 'Q1',
  year: 2024
}

**dim_product**
{
  product_key: 5,
  product_name: 'Laptop',
  category: 'Electronics'
}

**dim_customer**
{
  customer_key: 12,
  customer_name: 'John Doe',
  city: 'Mumbai'
}

