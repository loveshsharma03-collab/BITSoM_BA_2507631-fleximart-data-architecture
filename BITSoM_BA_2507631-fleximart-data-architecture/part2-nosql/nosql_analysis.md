Section A: Limitations of RDBMS (Relational Database Management System)





Relational databases such as MySQL are designed to work best with structured and uniform data. However, in FlexiMart’s case, the product catalog is becoming highly diverse. Different products have different attributes. For example, laptops require specifications like RAM, processor, and storage, while shoes need attributes such as size, color, and material. In a relational database, this would require adding many columns that remain empty for most products or creating multiple tables, which increases complexity and reduces efficiency.



Another major limitation is frequent schema changes. When a new type of product is introduced, the database schema must be altered using commands like ALTER TABLE. These changes can be risky, time-consuming, and may cause downtime, especially when the database contains large volumes of data.



Additionally, storing customer reviews is not natural in relational databases. Reviews must be stored in separate tables and retrieved using joins, making queries complex and slower. Nested data structures such as reviews with ratings and comments are difficult to manage efficiently in RDBMS.







Section B: Benefits of Using MongoDB (NoSQL Database)



MongoDB overcomes these limitations by using a flexible, document-oriented data model. Each product is stored as a document in a JSON-like format, which allows different products to have different fields. For example, a laptop document can store RAM, processor, and storage details, while a shoe document can store size, color, and material without affecting other product documents. This flexibility removes the need for frequent schema changes and makes the system easier to maintain.



MongoDB also supports embedded documents, which makes it well suited for storing customer reviews. Reviews, ratings, comments, and timestamps can be embedded directly inside the product document. This reduces the need for complex joins and improves query performance because all related data is stored together in one place.



Another important benefit of MongoDB is horizontal scalability. MongoDB supports sharding, which allows data to be distributed across multiple servers. This makes it easier for FlexiMart to handle rapid growth, high traffic, and large volumes of diverse product data efficiently.







Section C: Trade-offs of Using MongoDB



Despite its flexibility, MongoDB also has some disadvantages compared to relational databases like MySQL. One major drawback is weaker support for complex transactions. Although MongoDB supports transactions, relational databases handle multi-table and financial transactions more efficiently and reliably, especially in systems that require strict ACID compliance.



Another disadvantage is data consistency. MongoDB often follows an eventual consistency model, which may not be suitable for applications that require real-time accuracy, such as payment processing or inventory stock updates. Additionally, MongoDB requires careful schema design at the application level, which can increase development responsibility and the chance of data inconsistency if not managed properly.

