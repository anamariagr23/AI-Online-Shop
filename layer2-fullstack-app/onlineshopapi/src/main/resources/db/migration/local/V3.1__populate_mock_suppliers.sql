-- Insert 3 sample suppliers
INSERT INTO suppliers (id, name, contact_name, email, phone, country, city, county, street_address)
VALUES
    ('5e11e001-1111-1111-1111-111111111111', 'Tech Wholesale Ltd', 'John Smith', 'contact@techws.com', '+40-21-123-4567', 'Romania', 'Bucharest', 'Bucharest', 'Calea Victoriei 100'),
    ('5e11e002-2222-2222-2222-222222222222', 'Fashion Imports SRL', 'Maria Popescu', 'sales@fashionimports.ro', '+40-264-555-678', 'Romania', 'Cluj-Napoca', 'Cluj', 'Strada Moților 15'),
    ('5e11e003-3333-3333-3333-333333333333', 'Home & Living Co', 'Alex Ionescu', 'info@homeliving.com', '+40-21-789-0123', 'Romania', 'Bucharest', 'Bucharest', 'Bd. Unirii 50');

-- Update existing products with supplier assignments
-- Electronics products (category ca7e0001) -> Tech Wholesale Ltd
UPDATE products SET supplier_id = '5e11e001-1111-1111-1111-111111111111'
WHERE id IN (
    'fade0001-0000-0000-0000-000000000001',  -- Wireless Headphones
    'fade0002-0000-0000-0000-000000000002',  -- Smart Watch
    'fade0003-0000-0000-0000-000000000003'   -- Bluetooth Speaker
);

-- Clothing products (category ca7e0002) -> Fashion Imports SRL
UPDATE products SET supplier_id = '5e11e002-2222-2222-2222-222222222222'
WHERE id IN (
    'fade0004-0000-0000-0000-000000000004',  -- Cotton T-Shirt
    'fade0005-0000-0000-0000-000000000005'   -- Denim Jeans
);

-- Home & Garden products (category ca7e0003) -> Home & Living Co
UPDATE products SET supplier_id = '5e11e003-3333-3333-3333-333333333333'
WHERE id IN (
    'fade0006-0000-0000-0000-000000000006',  -- Garden Hose
    'fade0007-0000-0000-0000-000000000007'   -- LED Desk Lamp
);

-- Sports products (category ca7e0004) -> Tech Wholesale Ltd (also handles fitness tech)
UPDATE products SET supplier_id = '5e11e001-1111-1111-1111-111111111111'
WHERE id IN (
    'fade0008-0000-0000-0000-000000000008',  -- Yoga Mat
    'fade0009-0000-0000-0000-000000000009',  -- Running Shoes
    'fade000a-0000-0000-0000-00000000000a'   -- Fitness Tracker
);
