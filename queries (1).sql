
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Bangalore'),
(3, 'Rahul', 'Mumbai'),
(4, 'Sneha', 'Chennai'),
(5, 'Karan', 'Hyderabad'),
(6, 'Divya', 'Bangalore');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Headphones', 'Electronics', 2000),
(103, 'Office Chair', 'Furniture', 7500),
(104, 'Desk', 'Furniture', 12000),
(105, 'Keyboard', 'Electronics', 1500),
(106, 'Monitor', 'Electronics', 15000);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-05'),
(1002, 2, 102, 2, '2026-01-08'),
(1003, 3, 103, 1, '2026-02-10'),
(1004, 1, 105, 3, '2026-02-15'),
(1005, 4, 104, 1, '2026-03-02'),
(1006, 5, 106, 2, '2026-03-10'),
(1007, 2, 101, 1, '2026-03-15'),
(1008, 6, 102, 3, '2026-04-01'),
(1009, 3, 105, 2, '2026-04-12'),
(1010, 4, 106, 1, '2026-04-20'),
(1011, 5, 103, 2, '2026-05-05'),
(1012, 1, 102, 1, '2026-05-18');

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

select customer_name from customers where city='chennai';

SELECT DISTINCT city FROM customers;

select* from products where price>5000;

select * from orders order by order_date desc;

select count(*) as total_orders from orders;

select product_id,product_name from products 
where category='Electronics';

SELECT SUM(o.quantity *p.price) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id;

SELECT p.product_name,SUM(o.quantity *p.price) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id group by product_name;

SELECT p.category,SUM(o.quantity *p.price) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id group by category;


SELECT MONTH(o.order_date) AS sales_month,SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY MONTH(o.order_date)
ORDER BY sales_month;

SELECT c.customer_name,SUM(o.quantity * p.price) AS total_cost
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_cost DESC;

SELECT c.customer_name,COUNT(o.order_id) AS no_of_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY no_of_orders DESC;

SELECT p.product_name,SUM(o.quantity) as no_of_units
FROM products p
JOIN orders o
ON p.product_id=o.product_id
GROUP BY p.product_name
ORDER BY no_of_units DESC;

SELECT c.customer_name,SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

SELECT c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
SUM(o.quantity * p.price) / COUNT(DISTINCT o.order_id)
AS average_order_value
FROM orders o
JOIN products p
ON o.product_id = p.product_id;

