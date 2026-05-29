UPDATE users
SET country        = 'Romania',
    city           = 'Cluj-Napoca',
    county         = 'Cluj',
    street_address = 'Strada Memorandumului 28'
WHERE email = 'admin@onlineshop.com';

UPDATE users
SET country        = 'Romania',
    city           = 'Bucharest',
    county         = 'Bucharest',
    street_address = 'Bulevardul Unirii 1'
WHERE email = 'customer@onlineshop.com';
