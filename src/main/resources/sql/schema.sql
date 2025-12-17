\c mini_dish_db;

CREATE TYPE ingredient_category AS ENUM (
    'VEGETABLE',
    'ANIMAL',
    'MARINE',
    'DAIRY',
    'OTHER'
);

CREATE TYPE dish_type_enum AS ENUM (
    'START',
    'MAIN',
    'DESSERT'
);


CREATE TABLE Dish (
                      id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                      name VARCHAR(100) NOT NULL,
                      dish_type dish_type_enum NOT NULL
);

CREATE TABLE Ingredient (
                            id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            name VARCHAR(100) NOT NULL,
                            price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
                            category ingredient_category NOT NULL,
                            id_dish_int INT NOT NULL,
                            CONSTRAINT fk_ingredient_dish
                                FOREIGN KEY (id_dish_int)
                                    REFERENCES Dish(id)
                                    ON DELETE CASCADE
);
