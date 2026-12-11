-- Sample schema used by all queries in this repo
CREATE TABLE sales (
    order_id INT, order_date DATE, sku VARCHAR(50), category VARCHAR(50),
    channel VARCHAR(50), units INT, revenue NUMERIC
);
CREATE TABLE orders (
    order_id INT, order_date DATE, customer_id INT, channel VARCHAR(50),
    payment_type VARCHAR(20), revenue NUMERIC, returned INT
);
CREATE TABLE inventory (sku VARCHAR(50), stock INT, wip INT);
