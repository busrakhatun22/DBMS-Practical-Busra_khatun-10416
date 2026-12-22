-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers
-- Database: PostgreSQL

DROP TABLE IF EXISTS product_audit, product CASCADE;

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE product_audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    operation_type VARCHAR(10) NOT NULL,
    old_stock INT,
    new_stock INT,
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER
);

CREATE OR REPLACE FUNCTION record_product_audit()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO product_audit(product_id, operation_type, old_stock, new_stock,
                                  old_price, new_price, changed_by)
        VALUES (OLD.product_id, 'UPDATE', OLD.stock, NEW.stock,
                OLD.price, NEW.price, CURRENT_USER);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO product_audit(product_id, operation_type, old_stock, new_stock,
                                  old_price, new_price, changed_by)
        VALUES (OLD.product_id, 'DELETE', OLD.stock, NULL,
                OLD.price, NULL, CURRENT_USER);
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER product_audit_trigger
AFTER UPDATE OR DELETE ON product
FOR EACH ROW EXECUTE FUNCTION record_product_audit();

INSERT INTO product (product_name, stock, price) VALUES ('Keyboard', 20, 850);
UPDATE product SET stock = 18, price = 825 WHERE product_id = 1;
DELETE FROM product WHERE product_id = 1;

SELECT * FROM product_audit ORDER BY audit_id;

-- Example least-privilege roles (run by a database administrator):
-- CREATE ROLE inventory_manager;
-- CREATE ROLE read_only_auditor;
-- GRANT SELECT, INSERT, UPDATE ON product TO inventory_manager;
-- GRANT SELECT ON product_audit TO read_only_auditor;
-- REVOKE INSERT, UPDATE, DELETE ON product_audit FROM inventory_manager;
