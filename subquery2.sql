/* Data Definition Language */
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    amount INT NOT NULL CHECK (amount > 0)
);

INSERT INTO transactions(customer_id, amount)
VALUES (101,500), (101, 300), (102, 150);

/* Mencari Pelanggan dengan Transaksi Lebih Besar dari Rata-Rata Transaksinya Sendiri */
SELECT
    transaction_id,
    customer_id,
    amount
FROM transactions AS t1
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions AS t2
    WHERE t2.customer_id = t1.customer_id
)
ORDER BY customer_id;