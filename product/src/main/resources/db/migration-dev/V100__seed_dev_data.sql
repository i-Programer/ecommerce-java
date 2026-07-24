-- Seed Categories
-- Using fixed UUIDs so foreign keys can safely reference parent records
INSERT INTO categories (id, name, parent_id, is_active)
VALUES
    ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Electronics', NULL, TRUE),
    ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Footwear', NULL, TRUE),
    ('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'Smartphones', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', TRUE),
    ('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Running Shoes', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', TRUE);

-- Seed Products
INSERT INTO products (id, sku, name, description, price, category_id, attributes, stock_quantity, is_active)
VALUES
    (
        'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01',
        'PHONE-PRO-15',
        'Apex Phone Pro 15',
        'Next-generation flagship smartphone with ultra-fast display and camera.',
        999.99,
        'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21',
        '{"brand": "ApexTech", "color": "Titanium Black", "storage": "256GB"}'::jsonb,
        45,
        TRUE
    ),
    (
        'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02',
        'RUN-STRIDE-X',
        'CloudStride Marathon X',
        'Lightweight high-cushion running shoes built for long distances.',
        149.50,
        'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22',
        '{"brand": "CloudStride", "color": "Neon Green", "gender": "Unisex"}'::jsonb,
        120,
        TRUE
    );

-- Seed Product Images
INSERT INTO product_images (id, product_id, image_url, is_primary, display_order)
VALUES
    (gen_random_uuid(), 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'https://cdn.example.com/products/phone-front.jpg', TRUE, 1),
    (gen_random_uuid(), 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'https://cdn.example.com/products/phone-back.jpg', FALSE, 2),
    (gen_random_uuid(), 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'https://cdn.example.com/products/shoe-side.jpg', TRUE, 1);

-- Seed Product Reviews
INSERT INTO product_reviews (id, product_id, user_id, rating, review_text)
VALUES
    (
        gen_random_uuid(),
        'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01',
        'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380f01',
        5,
        'Incredible phone! Battery life easily lasts two days.'
    ),
    (
        gen_random_uuid(),
        'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01',
        'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380f02',
        4,
        'Great overall, though a bit heavy in the hand.'
    ),
    (
        gen_random_uuid(),
        'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02',
        'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380f01',
        5,
        'Ran a full marathon in these straight out of the box with zero blisters.'
    );