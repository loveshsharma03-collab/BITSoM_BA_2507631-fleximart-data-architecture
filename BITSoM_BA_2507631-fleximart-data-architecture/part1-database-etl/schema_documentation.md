FlexiMart Database Schema Documentation



Entity–Relationship Description



Customers Table



The customers table is used to store basic information about each customer registered on the FlexiMart platform. Every customer is uniquely identified using a customer\_id, which acts as the primary key. The table also stores the customer’s first name, last name, email address, phone number, city, and registration date.



Each customer can place multiple orders over time. Therefore, the relationship between customers and orders is one-to-many, where one customer can be associated with many orders, but each order belongs to only one customer.



Products Table



The products table stores information related to all products available for sale on the FlexiMart platform. Each product is uniquely identified by a product\_id, which is the primary key. Other attributes include product name, category, price, and stock quantity.



A product can appear in multiple customer orders. Hence, the products table has a one-to-many relationship with the order\_items table, where one product can be linked to many order items.



Orders Table



The orders table stores overall order information for each purchase made by a customer. It includes an order\_id as the primary key, customer\_id as a foreign key referencing the customers table, order date, total order amount, and order status.



Each order is placed by one customer, but a customer can place many orders. Additionally, one order can contain multiple products, which are detailed in the order\_items table.



Order\_Items Table



The order\_items table stores item-level details for each order. It includes order\_item\_id as the primary key, order\_id and product\_id as foreign keys, quantity ordered, unit price at the time of purchase, and subtotal.



This table helps resolve the many-to-many relationship between orders and products by breaking it into two one-to-many relationships.



Normalization Explanation (Third Normal Form)



The FlexiMart database schema is designed according to Third Normal Form (3NF) to reduce data redundancy and maintain data integrity.



In First Normal Form (1NF), all tables contain atomic values, meaning each field stores only one value, and there are no repeating groups. Each record is uniquely identified using a primary key.



In Second Normal Form (2NF), all non-key attributes are fully dependent on the entire primary key. For example, in the order\_items table, attributes such as quantity, unit\_price, and subtotal depend entirely on order\_item\_id and not partially on order\_id or product\_id.



In Third Normal Form (3NF), there are no transitive dependencies. Customer details such as name, email, phone number, and city are stored only in the customers table and not repeated in the orders table. Similarly, product details such as product name, category, and price are stored only in the products table.



This design avoids update anomalies by ensuring that changes to customer or product information need to be made in only one place. It prevents insert anomalies by allowing customers and products to exist independently of orders. It also avoids delete anomalies, as deleting an order does not remove customer or product information.



Sample Data Representation



Customers (Sample Records)



Customer ID: 1

First Name: Rahul

Last Name: Sharma

Email: rahul.sharma@gmail.com



Phone: +91-9876543210

City: Bangalore

Registration Date: 2023-01-15



Customer ID: 2

First Name: Priya

Last Name: Patel

Email: priya.patel@yahoo.com



Phone: +91-9988776655

City: Mumbai

Registration Date: 2023-02-20



Products (Sample Records)



Product ID: 1

Product Name: Samsung Galaxy S21

Category: Electronics

Price: 45999.00

Stock Quantity: 150



Product ID: 2

Product Name: Nike Running Shoes

Category: Fashion

Price: 3499.00

Stock Quantity: 80



Orders (Sample Records)



Order ID: 1

Customer ID: 1

Order Date: 2024-01-15

Total Amount: 45999.00

Status: Completed



Order ID: 2

Customer ID: 2

Order Date: 2024-01-16

Total Amount: 5998.00

Status: Completed



Order Items (Sample Records)



Order Item ID: 1

Order ID: 1

Product ID: 1

Quantity: 1

Unit Price: 45999.00

Subtotal: 45999.00



Order Item ID: 2

Order ID: 2

Product ID: 2

Quantity: 2

Unit Price: 2999.00

Subtotal: 5998.00

