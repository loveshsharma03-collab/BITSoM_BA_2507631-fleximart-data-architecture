USE fleximart_dw;

-- Insert data into dim_date

INSERT INTO dim_date VALUES
(20240101, '2024-01-01', 'Monday', 1, 1, 'January', 'Q1', 2024, false),
(20240102, '2024-01-02', 'Tuesday', 2, 1, 'January', 'Q1', 2024, false),
(20240103, '2024-01-03', 'Wednesday', 3, 1, 'January', 'Q1', 2024, false),
(20240104, '2024-01-04', 'Thursday', 4, 1, 'January', 'Q1', 2024, false),
(20240105, '2024-01-05', 'Friday', 5, 1, 'January', 'Q1', 2024, false),
(20240106, '2024-01-06', 'Saturday', 6, 1, 'January', 'Q1', 2024, true),
(20240107, '2024-01-07', 'Sunday', 7, 1, 'January', 'Q1', 2024, true),
(20240108, '2024-01-08', 'Monday', 8, 1, 'January', 'Q1', 2024, false),
(20240109, '2024-01-09', 'Tuesday', 9, 1, 'January', 'Q1', 2024, false),
(20240110, '2024-01-10', 'Wednesday', 10, 1, 'January', 'Q1', 2024, false),
(20240111, '2024-01-11', 'Thursday', 11, 1, 'January', 'Q1', 2024, false),
(20240112, '2024-01-12', 'Friday', 12, 1, 'January', 'Q1', 2024, false),
(20240113, '2024-01-13', 'Saturday', 13, 1, 'January', 'Q1', 2024, true),
(20240114, '2024-01-14', 'Sunday', 14, 1, 'January', 'Q1', 2024, true),
(20240115, '2024-01-15', 'Monday', 15, 1, 'January', 'Q1', 2024, false),
(20240116, '2024-01-16', 'Tuesday', 16, 1, 'January', 'Q1', 2024, false),
(20240117, '2024-01-17', 'Wednesday', 17, 1, 'January', 'Q1', 2024, false),
(20240118, '2024-01-18', 'Thursday', 18, 1, 'January', 'Q1', 2024, false),
(20240119, '2024-01-19', 'Friday', 19, 1, 'January', 'Q1', 2024, false),
(20240120, '2024-01-20', 'Saturday', 20, 1, 'January', 'Q1', 2024, true),
(20240121, '2024-01-21', 'Sunday', 21, 1, 'January', 'Q1', 2024, true),
(20240122, '2024-01-22', 'Monday', 22, 1, 'January', 'Q1', 2024, false),
(20240123, '2024-01-23', 'Tuesday', 23, 1, 'January', 'Q1', 2024, false),
(20240124, '2024-01-24', 'Wednesday', 24, 1, 'January', 'Q1', 2024, false),
(20240125, '2024-01-25', 'Thursday', 25, 1, 'January', 'Q1', 2024, false),
(20240126, '2024-01-26', 'Friday', 26, 1, 'January', 'Q1', 2024, false),
(20240127, '2024-01-27', 'Saturday', 27, 1, 'January', 'Q1', 2024, true),
(20240128, '2024-01-28', 'Sunday', 28, 1, 'January', 'Q1', 2024, true),
(20240129, '2024-01-29', 'Monday', 29, 1, 'January', 'Q1', 2024, false),
(20240130, '2024-01-30', 'Tuesday', 30, 1, 'January', 'Q1', 2024, false);


-- Insert data into dim_product

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('ELEC001', 'Laptop Pro 14', 'Electronics', 'Laptops', 85000.00),
('ELEC002', 'Smartphone X', 'Electronics', 'Smartphones', 45000.00),
('ELEC003', 'Wireless Headphones', 'Electronics', 'Audio', 12000.00),
('ELEC004', '4K LED TV', 'Electronics', 'Televisions', 65000.00),
('ELEC005', 'Bluetooth Speaker', 'Electronics', 'Audio', 6000.00),

('FASH001', 'Men Casual Shirt', 'Fashion', 'Clothing', 1999.00),
('FASH002', 'Women Denim Jeans', 'Fashion', 'Clothing', 2499.00),
('FASH003', 'Running Shoes', 'Fashion', 'Footwear', 4999.00),
('FASH004', 'Leather Wallet', 'Fashion', 'Accessories', 899.00),
('FASH005', 'Winter Jacket', 'Fashion', 'Clothing', 7999.00),

('HOME001', 'Microwave Oven', 'Home', 'Kitchen Appliances', 18000.00),
('HOME002', 'Air Purifier', 'Home', 'Appliances', 22000.00),
('HOME003', 'Office Chair', 'Home', 'Furniture', 9500.00),
('HOME004', 'Study Table', 'Home', 'Furniture', 12000.00),
('HOME005', 'LED Table Lamp', 'Home', 'Lighting', 1200.00);


-- Insert data into dim_customer

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('CUST001', 'John Doe', 'Mumbai', 'Maharashtra', 'Retail'),
('CUST002', 'Amit Sharma', 'Delhi', 'Delhi', 'Retail'),
('CUST003', 'Priya Verma', 'Bengaluru', 'Karnataka', 'Corporate'),
('CUST004', 'Rahul Mehta', 'Ahmedabad', 'Gujarat', 'Retail'),
('CUST005', 'Sneha Iyer', 'Chennai', 'Tamil Nadu', 'Corporate'),
('CUST006', 'Vikram Singh', 'Jaipur', 'Rajasthan', 'Retail'),
('CUST007', 'Neha Kapoor', 'Delhi', 'Delhi', 'Corporate'),
('CUST008', 'Arjun Patel', 'Surat', 'Gujarat', 'Retail'),
('CUST009', 'Kavita Joshi', 'Pune', 'Maharashtra', 'Retail'),
('CUST010', 'Rohan Malhotra', 'Mumbai', 'Maharashtra', 'Corporate'),
('CUST011', 'Ananya Sen', 'Kolkata', 'West Bengal', 'Retail'),
('CUST012', 'Suresh Rao', 'Bengaluru', 'Karnataka', 'Corporate');

-- Insert data into fact_sales

INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240101, 1, 1, 1, 85000.00, 0.00, 85000.00),
(20240102, 2, 2, 2, 45000.00, 2000.00, 88000.00),
(20240103, 3, 3, 1, 12000.00, 0.00, 12000.00),
(20240104, 4, 4, 1, 65000.00, 5000.00, 60000.00),
(20240105, 5, 5, 3, 6000.00, 0.00, 18000.00),

(20240106, 6, 6, 4, 1999.00, 0.00, 7996.00),
(20240107, 7, 7, 3, 2499.00, 0.00, 7497.00),
(20240108, 8, 8, 2, 4999.00, 500.00, 9498.00),
(20240109, 9, 9, 5, 899.00, 0.00, 4495.00),
(20240110, 10, 10, 2, 7999.00, 1000.00, 14998.00),

(20240111, 11, 11, 1, 18000.00, 0.00, 18000.00),
(20240112, 12, 12, 2, 22000.00, 2000.00, 42000.00),
(20240113, 13, 1, 3, 9500.00, 0.00, 28500.00),
(20240114, 14, 2, 4, 12000.00, 2000.00, 46000.00),
(20240115, 15, 3, 5, 1200.00, 0.00, 6000.00),

(20240116, 1, 4, 1, 85000.00, 5000.00, 80000.00),
(20240117, 2, 5, 2, 45000.00, 0.00, 90000.00),
(20240118, 3, 6, 2, 12000.00, 0.00, 24000.00),
(20240119, 4, 7, 1, 65000.00, 0.00, 65000.00),
(20240120, 5, 8, 4, 6000.00, 0.00, 24000.00),

(20240121, 6, 9, 5, 1999.00, 0.00, 9995.00),
(20240122, 7, 10, 3, 2499.00, 0.00, 7497.00),
(20240123, 8, 11, 2, 4999.00, 500.00, 9498.00),
(20240124, 9, 12, 4, 899.00, 0.00, 3596.00),
(20240125, 10, 1, 2, 7999.00, 0.00, 15998.00),

(20240126, 11, 2, 1, 18000.00, 0.00, 18000.00),
(20240127, 12, 3, 3, 22000.00, 3000.00, 63000.00),
(20240128, 13, 4, 4, 9500.00, 0.00, 38000.00),
(20240129, 14, 5, 2, 12000.00, 0.00, 24000.00),
(20240130, 15, 6, 5, 1200.00, 0.00, 6000.00),

(20240106, 1, 7, 2, 85000.00, 0.00, 170000.00),
(20240107, 2, 8, 3, 45000.00, 3000.00, 132000.00),
(20240113, 3, 9, 4, 12000.00, 0.00, 48000.00),
(20240114, 4, 10, 2, 65000.00, 5000.00, 125000.00),
(20240120, 5, 11, 5, 6000.00, 0.00, 30000.00);



