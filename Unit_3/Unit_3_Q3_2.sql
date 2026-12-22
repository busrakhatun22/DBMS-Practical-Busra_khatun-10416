-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics Using Joins, Subqueries & Aggregates
-- Database: PostgreSQL

DROP TABLE IF EXISTS order_item, orders, product, customer CASCADE;

CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL
);
CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(40),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    order_date DATE NOT NULL
);
CREATE TABLE order_item (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customer (customer_name) VALUES ('Asha'), ('Ravi'), ('Nina'), ('Omar');
INSERT INTO product (product_name, category, price) VALUES
('Keyboard', 'Accessories', 800), ('Mouse', 'Accessories', 400),
('Monitor', 'Electronics', 7000), ('Webcam', 'Electronics', 1500);
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-11-02'), (1, '2026-12-05'), (2, '2026-12-10'), (3, '2026-11-18');
INSERT INTO order_item VALUES
(1,1,1), (1,2,2), (2,3,1), (3,1,2), (3,3,1), (4,2,1);

-- Customer-wise order totals
SELECT c.customer_name, o.order_id, SUM(p.price * oi.quantity) AS order_total
FROM customer c JOIN orders o ON c.customer_id = o.customer_id
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY c.customer_name, o.order_id
ORDER BY o.order_id;

-- Products never ordered
SELECT p.product_name
FROM product p LEFT JOIN order_item oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- Highest-value order
SELECT order_id, SUM(p.price * oi.quantity) AS total
FROM order_item oi JOIN product p ON oi.product_id = p.product_id
GROUP BY order_id ORDER BY total DESC LIMIT 1;

-- Monthly revenue
SELECT DATE_TRUNC('month', o.order_date)::DATE AS month, SUM(p.price * oi.quantity) AS revenue
FROM orders o JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY DATE_TRUNC('month', o.order_date) ORDER BY month;

-- Category-wise sales
SELECT p.category, SUM(p.price * oi.quantity) AS sales
FROM product p JOIN order_item oi ON p.product_id = oi.product_id
GROUP BY p.category;

-- Customers spending above average customer spending (subquery)
SELECT customer_name
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(p.price * oi.quantity) > (
    SELECT AVG(customer_total) FROM (
        SELECT SUM(p2.price * oi2.quantity) AS customer_total
        FROM orders o2 JOIN order_item oi2 ON o2.order_id = oi2.order_id
        JOIN product p2 ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) totals
);
