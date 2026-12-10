PRAGMA foreign_keys = ON;

CREATE TABLE Bakery (
    BakeryID INTEGER PRIMARY KEY,
    BakeryName TEXT NOT NULL,
    Town TEXT NOT NULL
);

CREATE TABLE Product (
    ProductID INTEGER PRIMARY KEY,
    ProductName TEXT NOT NULL,
    PricePence INTEGER NOT NULL,
    BakeryID INTEGER NOT NULL REFERENCES Bakery(BakeryID)
);

INSERT INTO Bakery (BakeryID, BakeryName, Town)
VALUES (1, 'Clyde Bakery', 'Glasgow'),
       (2, 'Harbour Bakery', 'Greenock'),
       (3, 'Park Bakery', 'Glasgow');

INSERT INTO Product (ProductID, ProductName, PricePence, BakeryID)
VALUES (101, 'Morning roll', 80, 1),
       (102, 'Oat biscuit', 120, 1),
       (103, 'Empire biscuit', 120, 3),
       (104, 'Sourdough loaf', 350, 3),
       (105, 'Fruit scone', 100, 2);
