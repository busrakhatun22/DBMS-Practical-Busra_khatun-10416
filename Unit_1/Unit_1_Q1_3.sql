-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 1
-- Question Number: 1.3
-- Practical Title: DBMS Selection & Data Management Case Study
-- Database: PostgreSQL


DROP TABLE IF EXISTS payment, order_item, store_order, product, customer CASCADE;

CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    price NUMERIC(10,2) CHECK (price >= 0)
);

CREATE TABLE store_order (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE order_item (
    order_id INT REFERENCES store_order(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE payment (
    payment_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE NOT NULL REFERENCES store_order(order_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(20) DEFAULT 'Pending'
);

INSERT INTO customer (customer_name, email) VALUES
('Neha Sharma', 'neha@example.com'),
('Aman Das', 'aman@example.com');

INSERT INTO product (product_name, price) VALUES
('Keyboard', 850.00), ('Mouse', 450.00);

INSERT INTO store_order (customer_id, order_date) VALUES (1, CURRENT_DATE);
INSERT INTO order_item VALUES (1, 1, 1), (1, 2, 2);
INSERT INTO payment (order_id, amount, payment_status) VALUES (1, 1750.00, 'Paid');

SELECT c.customer_name, o.order_id, o.order_date
FROM customer c
JOIN store_order o ON c.customer_id = o.customer_id;

-- Data classification examples:
-- Operational data: customer names, product prices, order amounts and payment status.
-- Metadata: column descriptions, data types and constraint definitions.
-- Schema information: table definitions, primary keys and foreign keys.
