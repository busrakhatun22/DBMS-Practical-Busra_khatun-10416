-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study: 1NF to BCNF
-- Database: PostgreSQL

DROP TABLE IF EXISTS order_item, orders, product, customer CASCADE;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    customer_city VARCHAR(60) NOT NULL
);
CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES customer(customer_id)
);
CREATE TABLE order_item (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customer VALUES (1, 'Asha', 'Bhilai'), (2, 'Ravi', 'Raipur');
INSERT INTO product VALUES (10, 'Notebook', 50.00), (11, 'Pen', 10.00);
INSERT INTO orders VALUES (1001, '2026-12-01', 1), (1002, '2026-12-02', 2);
INSERT INTO order_item VALUES (1001, 10, 2), (1001, 11, 3), (1002, 10, 1);

-- Reconstruct the original information using joins (lossless decomposition check).
SELECT o.order_id, o.order_date, c.customer_id, c.customer_name, c.customer_city,
       p.product_id, p.product_name, p.unit_price, oi.quantity
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
ORDER BY o.order_id, p.product_id;
