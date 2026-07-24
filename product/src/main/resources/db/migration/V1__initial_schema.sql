-- Create categories table first (referenced by self and products)
CREATE TABLE categories (
                            id UUID PRIMARY KEY,
                            name VARCHAR(100) NOT NULL,
                            parent_id UUID,
                            is_active BOOLEAN DEFAULT TRUE,
                            created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                            CONSTRAINT fk_categories_parent FOREIGN KEY (parent_id) REFERENCES categories (id) ON DELETE SET NULL
);

-- Create products table
CREATE TABLE products (
                          id UUID PRIMARY KEY,
                          sku VARCHAR(50) NOT NULL UNIQUE,
                          name VARCHAR(255) NOT NULL,
                          description TEXT,
                          price NUMERIC(12, 2) NOT NULL,
                          category_id UUID,
                          attributes JSONB, -- Removed 'images JSONB'
                          stock_quantity INTEGER DEFAULT 0,
                          is_active BOOLEAN DEFAULT TRUE,
                          created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                          updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                          CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE SET NULL
);

-- Create product_images table
CREATE TABLE product_images (
                                id UUID PRIMARY KEY,
                                product_id UUID NOT NULL,
                                image_url TEXT NOT NULL,
                                is_primary BOOLEAN DEFAULT FALSE,
                                display_order INTEGER DEFAULT 0,
                                created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                                CONSTRAINT fk_product_images_product FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
);

-- Create product_reviews table
CREATE TABLE product_reviews (
                                 id UUID PRIMARY KEY,
                                 product_id UUID NOT NULL,
                                 user_id UUID NOT NULL,
                                 rating INTEGER CHECK (rating >= 1 AND rating <= 5),
                                 review_text TEXT,
                                 created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                                 CONSTRAINT fk_product_reviews_product FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
);

-- Recommended Indexes for performance
CREATE INDEX idx_categories_parent_id ON categories (parent_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_product_images_product_id ON product_images (product_id);
CREATE INDEX idx_product_reviews_product_id ON product_reviews (product_id);
CREATE INDEX idx_product_reviews_user_id ON product_reviews (user_id);