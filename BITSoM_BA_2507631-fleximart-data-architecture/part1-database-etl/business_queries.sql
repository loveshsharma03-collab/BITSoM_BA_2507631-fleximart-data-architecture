-- Query 1: Customer Purchase History
-- Show customer name, email, total orders and total amount spent
-- Only include customers with at least 2 orders and spending more than 5000

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    SUM(oi.subtotal) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id, c.first_name, c.last_name, c.email
HAVING
    COUNT(o.order_id) >= 2
    AND SUM(oi.subtotal) > 5000
ORDER BY
    total_spent DESC;


-- Query 2: Product Sales Analysis
-- Show category wise product count, quantity sold and total revenue
-- Only include categories with revenue more than 10000

SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS num_products,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.category
HAVING
    SUM(oi.subtotal) > 10000
ORDER BY
    total_revenue DESC;


-- Query 3: Monthly Sales Trend for 2024
-- Show month wise total orders, revenue and cumulative revenue

SELECT
    MONTHNAME(order_date) AS month_name,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS monthly_revenue,
    (
        SELECT SUM(o2.total_amount)
        FROM orders o2
        WHERE YEAR(o2.order_date) = 2024
          AND MONTH(o2.order_date) <= MONTH(o1.order_date)
    ) AS cumulative_revenue
FROM orders o1
WHERE YEAR(order_date) = 2024
GROUP BY
    MONTH(order_date), MONTHNAME(order_date)
ORDER BY
    MONTH(order_date);
