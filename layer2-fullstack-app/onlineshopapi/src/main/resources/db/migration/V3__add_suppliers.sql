-- Create suppliers table
CREATE TABLE suppliers (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    county VARCHAR(100),
    street_address VARCHAR(255),
    CONSTRAINT uq_supplier_email UNIQUE (email)
);

-- Add supplier relationship to products table
ALTER TABLE products
ADD COLUMN supplier_id UUID REFERENCES suppliers(id) ON DELETE SET NULL;
