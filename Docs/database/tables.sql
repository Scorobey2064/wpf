CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    login TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    full_name TEXT NOT NULL,
    role_id INT REFERENCES roles(id)
);

CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS manufacturers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS suppliers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS pickup_points (
    id SERIAL PRIMARY KEY,
    address TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    article TEXT PRIMARY KEY,
    name TEXT,
    unit TEXT,
    price NUMERIC(10,2),
    category_id INT REFERENCES categories(id),
    manufacturer_id INT REFERENCES manufacturers(id),
    supplier_id INT REFERENCES suppliers(id),
    discount_percent INT,
    stock_quantity INT,
    description TEXT,
    photo_path TEXT
);

CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    client_id INT REFERENCES users(id),
    pickup_point_id INT REFERENCES pickup_points(id),
    order_date TIMESTAMP,
    delivery_date TIMESTAMP,
    status TEXT,
    pickup_code TEXT
);

CREATE TABLE IF NOT EXISTS order_items (
    order_id INT REFERENCES orders(id),
    product_article TEXT REFERENCES products(article),
    quantity INT,
    PRIMARY KEY (order_id, product_article)
);
SELECT setval('orders_id_seq', (SELECT MAX(id) FROM orders), true);