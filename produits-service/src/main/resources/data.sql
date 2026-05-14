-- Categories
INSERT INTO categorie (id, nom) VALUES (1, 'Électronique');
INSERT INTO categorie (id, nom) VALUES (2, 'Vêtements');
INSERT INTO categorie (id, nom) VALUES (3, 'Alimentation');

-- Produits
INSERT INTO produit (id, nom, prix, stock, categorie_id) VALUES (1, 'Smartphone Samsung', 799.99, 50, 1);
INSERT INTO produit (id, nom, prix, stock, categorie_id) VALUES (2, 'Laptop HP', 1299.99, 30, 1);
INSERT INTO produit (id, nom, prix, stock, categorie_id) VALUES (3, 'T-shirt Nike', 29.99, 200, 2);
INSERT INTO produit (id, nom, prix, stock, categorie_id) VALUES (4, 'Jean Levi''s', 59.99, 150, 2);
INSERT INTO produit (id, nom, prix, stock, categorie_id) VALUES (5, 'Café Arabica 1kg', 12.99, 500, 3);