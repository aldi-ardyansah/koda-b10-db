/* Data Definition Language */
CREATE TABLE products (
     product_id SERIAL PRIMARY KEY,
     product_name VARCHAR(100) NOT NULL,
     price INT NOT NULL CHECK (price > 0)
);

INSERT INTO products (product_name, price)
VALUES ('Laptop', 1000), ('Mouse', 50), ('Keyboard', 200);

/* Menemukan Product dengan Harga Lebih Tinggi dari Rata-Rata */
SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);