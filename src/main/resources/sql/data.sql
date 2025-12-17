INSERT INTO Dish (name, dish_type)
VALUES
    ('Salade fraîche', 'START'),
    ('Poulet grillé', 'MAIN'),
    ('Riz aux légumes', 'MAIN'),
    ('Gâteaux au chocolat','DESSERT'),
    ('Salade de fruits','DESSERT');

INSERT INTO Ingredient (name, price, category, id_dish_int)
VALUES
    ('Laitue', 800.00, 'VEGETABLE', 1),
    ('Tomate', 600.00, 'VEGETABLE', 1),
    ('Poulet', 4500.00, 'ANIMAL', 2),
    ('Chocolat', 3000.00, 'OTHER', 4),
    ('Beurre', 2500.00, 'DAIRY', 4);