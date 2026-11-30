-- Studi Kasus 1 — DDL & Tabel Master (Tipe Data & Primary Key)
-- Membuat Tabel Categories
CREATE TABLE categories (
    category_id   SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- Membuat Tabel Customers
CREATE TABLE customers (
    customer_id       SERIAL PRIMARY KEY,
    customer_name     VARCHAR(100) NOT NULL,
    email             VARCHAR(100) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Studi Kasus 2 — Relasi Tabel & Foreign Key
-- Membuat Tabel Products dengan FK Categories
CREATE TABLE products (
    product_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price        DECIMAL(12,2) NOT NULL,
    category_id  INT NOT NULL,
    CONSTRAINT fk_products_to_categories
        FOREIGN KEY (category_id) 
        REFERENCES categories(category_id)
);

-- Menambahkan Constraint Tidak Ada Harga Negatif
ALTER TABLE products
ADD CONSTRAINT no_negative_prices CHECK (price >= 0);


-- Studi Kasus 3 — Tabel Transaksional (Many-to-Many Relationship)
-- Membuat Tabel Orders dengan FK Customers
CREATE TABLE orders (
    order_id    SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_to_customers
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Membuat Tabel Order Details dengan Bridge Tabel
CREATE TABLE order_details (
    order_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(12,2) NOT NULL CHECK (unit_price >= 0),
    CONSTRAINT pk_order_details
        PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_details_to_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_details_to_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- Studi Kasus 4 — DML (Insert, Update, Delete)
-- Menambahkan Data untuk Kolom secara Berurutan
INSERT INTO categories (category_name)
VALUES ('Elektronik'),
       ('Pakaian'),
       ('Rumah Tangga');

INSERT INTO customers (customer_name, email, registration_date)
VALUES ('Rafi Rayhan',  'budi.santoso@email.com',  '2026-07-10 09:00:00'),
       ('Danendra Budi',    'siti.rahma@email.com',    '2026-07-22 14:30:00'),
       ('Akmal Maulana',  'andi.pratama@email.com',  '2026-08-05 19:45:00'),
       ('Dewi Lestari',  'dewi.lestari@email.com',  '2026-09-15 08:20:00');

INSERT INTO products (product_name, price, category_id)
VALUES ('Laptop ASUS',     8500000, 1),
       ('Headphone Sony',  1200000, 1),
       ('Kaos Polos',        75000, 2),
       ('Panci Stainless',  250000, 3);

INSERT INTO orders (customer_id, order_date)
VALUES (1, '2026-09-01 10:15:00'),
       (2, '2026-09-03 20:05:00'),
       (3, '2026-09-10 13:40:00');

INSERT INTO order_details (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 1, 8500000),
       (1, 3, 2,   75000),
       (2, 2, 1, 1200000),
       (3, 4, 1,  250000),
       (3, 3, 3,   75000);

-- Mengupdate Harga Produk Laptop ASUS
UPDATE products
SET price = 9000000
WHERE product_id = 1;

-- Menghapus Data Customer yang belum Bertransaksi
DELETE FROM customers
WHERE customer_id = 4;


-- Studi Kasus 5 — Modifikasi Tabel (Alter Table)
-- Menambahkan Kolom dan Data Phone Number Customers
ALTER TABLE customers
ADD COLUMN phone_number VARCHAR(20);

UPDATE customers 
SET phone_number = '081234567890' 
WHERE customer_id = 1;

UPDATE customers
SET phone_number = '085678901234' 
WHERE customer_id = 2;

UPDATE customers 
SET phone_number = '087812345678' 
WHERE customer_id = 3;

-- Memperpanjang Karakter Customers
ALTER TABLE customers
ALTER COLUMN customer_name TYPE VARCHAR(150);
