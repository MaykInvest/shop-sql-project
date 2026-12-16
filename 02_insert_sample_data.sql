-- Seed data for the online store (PostgreSQL)
-- Run AFTER 01_create_tables.sql. All data is fake and reproducible.
-- Re-running this file empties the tables first and restarts the ids at 1.
-- Result: 6 categories, 8 suppliers, 42 products, 200 customers,
--         1500 orders, about 4000 order items, 1500 payments.

SELECT setseed(0.42);   -- fixed random seed: same data every time

TRUNCATE TABLE payments, order_items, orders, products, suppliers, categories, customers
    RESTART IDENTITY;

-- ---------------------------------------------------------------
-- Categories
-- ---------------------------------------------------------------
INSERT INTO categories (name, description) VALUES
    ('Accessories', 'Keyboards, mice, cables and small peripherals'),
    ('Displays',    'Monitors and monitor accessories'),
    ('Audio',       'Headphones, speakers and microphones'),
    ('Storage',     'SSDs, hard drives, flash drives and memory cards'),
    ('Home Office', 'Furniture and organization for the desk'),
    ('Gaming',      'Gaming peripherals and streaming gear');

-- ---------------------------------------------------------------
-- Suppliers
-- ---------------------------------------------------------------
INSERT INTO suppliers (name, country, contact_email) VALUES
    ('TechNova',      'China',       'sales@technova.example.com'),
    ('Pixel Works',   'Taiwan',      'sales@pixelworks.example.com'),
    ('SoundWave Ltd', 'Japan',       'sales@soundwave.example.com'),
    ('DataVault',     'USA',         'sales@datavault.example.com'),
    ('HomeDesk Co',   'Brazil',      'sales@homedesk.example.com'),
    ('GameCore',      'South Korea', 'sales@gamecore.example.com'),
    ('CableMax',      'China',       'sales@cablemax.example.com'),
    ('ErgoLine',      'Germany',     'sales@ergoline.example.com');

-- ---------------------------------------------------------------
-- Products (sku, name, category, supplier, cost, price, stock)
-- ---------------------------------------------------------------
INSERT INTO products (sku, name, category_id, supplier_id, cost_price, price, stock)
SELECT v.sku, v.name, c.id, s.id, v.cost, v.price, v.stock
FROM (VALUES
    ('ACC-001', 'Wireless Keyboard',        'Accessories', 'TechNova',      18.00,  29.90, 120),
    ('ACC-002', 'Wireless Mouse',           'Accessories', 'TechNova',       9.00,  15.50, 200),
    ('ACC-003', 'Webcam HD 1080p',          'Accessories', 'Pixel Works',   26.00,  45.00,  60),
    ('ACC-004', 'USB-C Hub 7-in-1',         'Accessories', 'CableMax',      21.00,  38.50,  90),
    ('ACC-005', 'Laptop Stand Aluminium',   'Accessories', 'ErgoLine',      17.00,  32.00,  70),
    ('ACC-006', 'HDMI Cable 2m',            'Accessories', 'CableMax',       3.50,   9.90, 300),
    ('ACC-007', 'Mouse Pad XL',             'Accessories', 'TechNova',       4.00,  12.90, 150),
    ('ACC-008', 'Bluetooth Adapter',        'Accessories', 'TechNova',       5.00,  11.90, 100),
    ('DSP-001', 'Monitor 24 inch FHD',      'Displays',    'Pixel Works',  105.00, 189.00,  35),
    ('DSP-002', 'Monitor 27 inch QHD',      'Displays',    'Pixel Works',  175.00, 299.00,  22),
    ('DSP-003', 'Monitor 32 inch 4K',       'Displays',    'Pixel Works',  260.00, 449.00,  12),
    ('DSP-004', 'Portable Monitor 15 inch', 'Displays',    'Pixel Works',   95.00, 169.00,  18),
    ('DSP-005', 'Monitor Arm Single',       'Displays',    'ErgoLine',      22.00,  39.90,  45),
    ('AUD-001', 'Headphones Wired',         'Audio',       'SoundWave Ltd', 32.00,  59.90,  80),
    ('AUD-002', 'Headphones Bluetooth',     'Audio',       'SoundWave Ltd', 48.00,  89.00,  65),
    ('AUD-003', 'Noise Cancelling Headset', 'Audio',       'SoundWave Ltd', 95.00, 169.00,  30),
    ('AUD-004', 'Speaker Bluetooth Mini',   'Audio',       'SoundWave Ltd', 24.00,  44.90, 110),
    ('AUD-005', 'Speaker Desktop 2.1',      'Audio',       'SoundWave Ltd', 42.00,  79.00,  40),
    ('AUD-006', 'USB Microphone',           'Audio',       'SoundWave Ltd', 38.00,  69.00,  50),
    ('AUD-007', 'Earbuds True Wireless',    'Audio',       'SoundWave Ltd', 36.00,  64.90,  95),
    ('STO-001', 'External SSD 500GB',       'Storage',     'DataVault',     48.00,  79.90,  60),
    ('STO-002', 'External SSD 1TB',         'Storage',     'DataVault',     70.00, 119.90,  55),
    ('STO-003', 'External SSD 2TB',         'Storage',     'DataVault',    120.00, 199.00,  25),
    ('STO-004', 'USB Flash Drive 64GB',     'Storage',     'DataVault',      4.50,  11.90, 250),
    ('STO-005', 'USB Flash Drive 128GB',    'Storage',     'DataVault',      7.50,  17.90, 180),
    ('STO-006', 'Memory Card 256GB',        'Storage',     'DataVault',     14.00,  29.90, 140),
    ('STO-007', 'External HDD 2TB',         'Storage',     'DataVault',     39.00,  64.00,  70),
    ('HOM-001', 'Desk Lamp LED',            'Home Office', 'HomeDesk Co',   11.00,  24.90,  85),
    ('HOM-002', 'Ergonomic Chair',          'Home Office', 'ErgoLine',     120.00, 219.00,  20),
    ('HOM-003', 'Standing Desk Converter',  'Home Office', 'ErgoLine',      85.00, 149.00,  15),
    ('HOM-004', 'Footrest Adjustable',      'Home Office', 'ErgoLine',      14.00,  27.90,  40),
    ('HOM-005', 'Cable Organizer Kit',      'Home Office', 'HomeDesk Co',    2.50,   7.90, 220),
    ('HOM-006', 'Whiteboard 60x90cm',       'Home Office', 'HomeDesk Co',   16.00,  29.00,  30),
    ('HOM-007', 'Desk Organizer Wood',      'Home Office', 'HomeDesk Co',    9.00,  19.90,  60),
    ('GAM-001', 'Gaming Mouse RGB',         'Gaming',      'GameCore',      19.00,  34.90,  75),
    ('GAM-002', 'Mechanical Keyboard',      'Gaming',      'GameCore',      42.00,  74.90,  55),
    ('GAM-003', 'Gaming Headset 7.1',       'Gaming',      'GameCore',      38.00,  69.90,  50),
    ('GAM-004', 'Gaming Chair',             'Gaming',      'GameCore',     110.00, 199.00,  14),
    ('GAM-005', 'Controller Wireless',      'Gaming',      'GameCore',      24.00,  44.90,  90),
    ('GAM-006', 'Mouse Pad RGB',            'Gaming',      'GameCore',       8.00,  19.90, 110),
    ('GAM-007', 'Capture Card 4K',          'Gaming',      'GameCore',      52.00,  94.90,  20),
    ('GAM-008', 'Streaming Light Kit',      'Gaming',      'GameCore',      28.00,  49.90,   3)
) AS v(sku, name, category, supplier, cost, price, stock)
JOIN categories c ON c.name = v.category
JOIN suppliers  s ON s.name = v.supplier;

-- ---------------------------------------------------------------
-- Customers: 200 generated rows
-- ---------------------------------------------------------------
INSERT INTO customers (first_name, last_name, email, phone, city, state, country, birth_date, signup_date, is_active)
SELECT
    fn, ln,
    lower(fn || '.' || ln || g || '@example.com'),
    '+55 ' || (11 + floor(random() * 80))::int || ' 9' || lpad(floor(random() * 100000000)::int::text, 8, '0'),
    split_part(city_row, '|', 1), split_part(city_row, '|', 2), 'Brazil',
    DATE '1960-01-01' + floor(random() * 16000)::int,         -- born 1960 to 2003
    DATE '2023-01-01' + floor(random() * 900)::int,           -- signed up 2023-01 to mid 2025
    random() > 0.06                                            -- about 6% inactive
FROM (
    SELECT g,
           (ARRAY['Ana','Bruno','Carla','Diego','Eva','Felipe','Gabriela','Hugo','Isabela','Joao',
                  'Karen','Lucas','Marina','Nicolas','Olivia','Pedro','Quiteria','Rafael','Sofia','Tiago',
                  'Ursula','Vitor','Wanda','Xavier','Yasmin','Zeca','Beatriz','Caio','Daniela','Eduardo'])
               [1 + floor(random() * 30)::int] AS fn,
           (ARRAY['Silva','Costa','Mendes','Lima','Rocha','Alves','Nunes','Pereira','Souza','Oliveira',
                  'Santos','Ribeiro','Carvalho','Gomes','Martins','Araujo','Barbosa','Dias','Teixeira','Moreira',
                  'Cardoso','Correia','Cunha','Freitas','Lopes','Machado','Melo','Monteiro','Pinto','Ramos'])
               [1 + floor(random() * 30)::int] AS ln,
           (ARRAY['Sao Paulo|SP','Sao Paulo|SP','Sao Paulo|SP',
                  'Rio de Janeiro|RJ','Rio de Janeiro|RJ',
                  'Belo Horizonte|MG','Curitiba|PR','Porto Alegre|RS',
                  'Salvador|BA','Recife|PE','Fortaleza|CE',
                  'Brasilia|DF','Campinas|SP','Florianopolis|SC'])
               [1 + floor(random() * 14)::int] AS city_row
    FROM generate_series(1, 200) AS g
) AS t;

-- ---------------------------------------------------------------
-- Orders: 1500 rows, only customers 1-170 buy (and early ids buy more),
-- so customers 171-200 never ordered. Each order is after the signup date.
-- ---------------------------------------------------------------
INSERT INTO orders (customer_id, order_date, status, shipping_city, shipping_cost)
SELECT customer_id, order_date,
       CASE
           WHEN order_date < DATE '2025-11-15' THEN
               CASE WHEN r < 0.08 THEN 'cancelled'
                    WHEN r < 0.11 THEN 'shipped'
                    ELSE 'delivered' END
           ELSE
               CASE WHEN r < 0.10 THEN 'cancelled'
                    WHEN r < 0.30 THEN 'pending'
                    WHEN r < 0.50 THEN 'paid'
                    WHEN r < 0.75 THEN 'shipped'
                    ELSE 'delivered' END
       END,
       city,
       round((5 + random() * 25)::numeric, 2)
FROM (
    SELECT c.id AS customer_id,
           c.city AS city,
           c.signup_date + floor(random() * (DATE '2025-12-31' - c.signup_date + 1))::int AS order_date,
           random() AS r
    FROM (SELECT 1 + floor(170 * power(random(), 1.7))::int AS cid
          FROM generate_series(1, 1500)) AS o
    JOIN customers c ON c.id = o.cid
) AS x
ORDER BY order_date, customer_id;

-- ---------------------------------------------------------------
-- Order items: 1 to 5 different products per order.
-- Cheaper products sell more often. 3 newly launched products
-- (ACC-008, HOM-006, GAM-008) are never sold.
-- unit_price = price paid at the time (about 0-12% below today's price).
-- (The product choice depends on the order id, so every order gets its own
--  set of products. A random() inside an uncorrelated subquery would be
--  evaluated only once.)
-- ---------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT o.id,
       p.id,
       1 + floor(power(random(), 2) * 3)::int,
       round((p.price * (0.88 + random() * 0.12))::numeric, 2)
FROM (SELECT id, 1 + floor(power(random(), 1.5) * 5)::int AS n_items
      FROM orders) AS o
CROSS JOIN LATERAL (
    SELECT id, price
    FROM products
    WHERE sku NOT IN ('ACC-008', 'HOM-006', 'GAM-008')
    ORDER BY ln((('x' || substr(md5(o.id::text || '-' || id::text), 1, 8))::bit(32)::bigint + 1) / 4294967297.0)
             / (1000.0 / (price + 50)) DESC
    LIMIT o.n_items
) AS p;

-- ---------------------------------------------------------------
-- Payments: one per order = items total + shipping
-- ---------------------------------------------------------------
INSERT INTO payments (order_id, method, amount, paid_at, status)
SELECT o.id,
       (ARRAY['credit_card','credit_card','credit_card','debit_card','pix','pix','bank_transfer','paypal'])
           [1 + floor(random() * 8)::int],
       t.items_total + o.shipping_cost,
       CASE WHEN o.status = 'pending' THEN NULL
            ELSE o.order_date::timestamp + random() * interval '48 hours' END,
       CASE o.status WHEN 'pending'   THEN 'pending'
                     WHEN 'cancelled' THEN CASE WHEN random() < 0.5 THEN 'refused' ELSE 'refunded' END
                     ELSE 'approved' END
FROM orders o
JOIN (SELECT order_id, SUM(quantity * unit_price) AS items_total
      FROM order_items GROUP BY order_id) t ON t.order_id = o.id;