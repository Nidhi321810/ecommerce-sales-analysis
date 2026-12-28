
-- ==================================================
-- PROJECT: E-COMMERCE SALES & CUSTOMER ANALYTICS
-- DATABASE: MySQL 8.0
-- FILE: analysis.sql
-- ==================================================


-- ==================================================
-- SECTION 1: INSERT SAMPLE DATA
-- ==================================================

-- CUSTOMERS

INSERT INTO customers VALUES
(1, 'Aarav', 'aarav@gmail.com', 'Delhi', '2025-01-10'),
(2, 'Priya', 'priya@gmail.com', 'Mumbai', '2025-01-15'),
(3, 'Rahul', 'rahul@gmail.com', 'Delhi', '2025-02-01'),
(4, 'Sneha', 'sneha@gmail.com', 'Pune', '2025-02-10'),
(5, 'Karan', 'karan@gmail.com', 'Bangalore', '2025-03-01'),
(6, 'Ananya', 'ananya@gmail.com', 'Delhi', '2025-03-15'),
(7, 'Rohan', 'rohan@gmail.com', 'Mumbai', '2025-04-01');


-- PRODUCTS

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Mobile Phone', 'Electronics', 25000, 35),
(103, 'Headphones', 'Electronics', 2000, 50),
(104, 'Office Chair', 'Furniture', 8000, 15),
(105, 'Study Table', 'Furniture', 6000, 12),
(106, 'Shoes', 'Fashion', 3000, 40),
(107, 'T-Shirt', 'Fashion', 800, 100),
(108, 'Smart Watch', 'Electronics', 5000, 25);


-- ORDERS

INSERT INTO orders VALUES
(1001, 1, '2025-04-01', 'Delivered'),
(1002, 2, '2025-04-02', 'Delivered'),
(1003, 1, '2025-04-05', 'Pending'),
(1004, 3, '2025-04-07', 'Delivered'),
(1005, 4, '2025-04-10', 'Cancelled'),
(1006, 5, '2025-04-12', 'Delivered'),
(1007, 6, '2025-04-15', 'Shipped'),
(1008, 2, '2025-04-18', 'Delivered'),
(1009, 7, '2025-04-20', 'Pending');


-- ORDER ITEMS

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 53000),
(2, 1001, 103, 2, 1800),
(3, 1002, 102, 1, 25000),
(4, 1002, 107, 3, 750),
(5, 1003, 108, 1, 4800),
(6, 1004, 104, 1, 8000),
(7, 1004, 105, 1, 6000),
(8, 1005, 106, 2, 3000),
(9, 1006, 101, 1, 55000),
(10, 1006, 103, 1, 2000),
(11, 1007, 102, 1, 24000),
(12, 1008, 106, 2, 2800),
(13, 1008, 107, 2, 800),
(14, 1009, 108, 1, 5000);


-- ==================================================
-- SECTION 2: BASIC DATA ANALYSIS
-- ==================================================

-- Q1: Display all customers

SELECT * FROM customers;


-- Q2: Find customers from Delhi

SELECT *
FROM customers
WHERE city = 'Delhi';


-- Q3: Find products priced above 5000

SELECT *
FROM products
WHERE price > 5000;


-- Q4: Find delivered orders

SELECT *
FROM orders
WHERE status = 'Delivered';


-- Q5: Display products from highest to lowest price

SELECT *
FROM products
ORDER BY price DESC;


-- Q6: Count total customers

SELECT COUNT(customer_name) AS total_customers
FROM customers;


-- Q7: Calculate average product price

SELECT AVG(price) AS average_price
FROM products;


-- Q8: Find the highest product price

SELECT MAX(price) AS highest_price
FROM products;


-- Q9: Find the lowest product price

SELECT MIN(price) AS lowest_price
FROM products;


-- Q10: Display unique product categories

SELECT DISTINCT category
FROM products;


-- ==================================================
-- SECTION 3: AGGREGATE FUNCTIONS & GROUP BY
-- ==================================================

-- Q11: Calculate total inventory value

SELECT SUM(price * stock) AS total_inventory_value
FROM products;


-- Q12: Calculate inventory value by category

SELECT
    category,
    SUM(price * stock) AS total_inventory_value
FROM products
GROUP BY category;


-- Q13: Count orders placed by each customer

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id;


-- Q14: Find categories with average price above 5000

SELECT category
FROM products
GROUP BY category
HAVING AVG(price) > 5000;


-- Q15: Calculate total quantity ordered per product

SELECT
    product_id,
    SUM(quantity) AS total_quantity
FROM order_items
GROUP BY product_id;


-- ==================================================
-- SECTION 4: JOIN ANALYSIS
-- ==================================================

-- Q16: Display customer names with their order IDs

SELECT
    customers.customer_name,
    orders.order_id
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;


-- Q17: Display product names and quantities ordered

SELECT
    products.product_name,
    order_items.quantity
FROM products
INNER JOIN order_items
ON products.product_id = order_items.product_id;


-- Q18: Calculate total revenue per order

SELECT
    orders.order_id,
    SUM(order_items.quantity * order_items.unit_price)
        AS total_order_value
FROM orders
INNER JOIN order_items
ON orders.order_id = order_items.order_id
GROUP BY orders.order_id;


-- Q19: Find customers who never placed an order

SELECT customers.customer_name
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.customer_id IS NULL;


-- ==================================================
-- SECTION 5: BUSINESS INSIGHTS
-- ==================================================

-- Q20: Calculate total revenue generated by each product

SELECT
    products.product_id,
    products.product_name,
    SUM(order_items.quantity * order_items.unit_price)
        AS total_revenue
FROM products
INNER JOIN order_items
ON products.product_id = order_items.product_id
GROUP BY products.product_id, products.product_name;


-- Q21: Count cancelled orders

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE status = 'Cancelled';


-- Q22: Calculate total revenue from delivered orders

SELECT
    SUM(order_items.quantity * order_items.unit_price)
        AS delivered_revenue
FROM orders
INNER JOIN order_items
ON orders.order_id = order_items.order_id
WHERE orders.status = 'Delivered';


-- Q23: Find revenue generated by each product category

SELECT
    products.category,
    SUM(order_items.quantity * order_items.unit_price)
        AS revenue
FROM order_items
INNER JOIN products
ON products.product_id = order_items.product_id
GROUP BY products.category
ORDER BY revenue DESC;


-- ==================================================
-- END OF PROJECT ANALYSIS
-- ==================================================
