CREATE TABLE products (
                          product_id SERIAL PRIMARY KEY ,
                          name VARCHAR(50),
                          stock INT
);

CREATE TABLE sales (
                       sale_id SERIAL PRIMARY KEY ,
                       product_id INT REFERENCES products(product_id),
                       quantity INT
);

INSERT INTO products (name, stock) VALUES
                                       ('Áo sơ mi', 100),
                                       ('Quần jeans', 50),
                                       ('Giày thể thao', 20),
                                       ('Balo học sinh', 10);

CREATE OR REPLACE FUNCTION update_stock_after_sale()
RETURNS TRIGGER
AS $$
BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_update_stock_after_sale
AFTER INSERT ON sales
FOR EACH ROW
EXECUTE FUNCTION update_stock_after_sale();

--INSERT INTO sales (product_id, quantity)
INSERT INTO sales (product_id, quantity)
VALUES (1, 5);

SELECT * FROM products;
SELECT * FROM sales;