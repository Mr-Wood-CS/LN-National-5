# Building a Two-Table Database

A directory stores bakeries and their products. Each bakery is stored once. Every product links to an existing bakery.

## Understand the relationship

A **primary key** is a value that identifies one record.

A **foreign key** is a value in one table that links to a record in another table.

| Table | Fields |
| --- | --- |
| `Bakery` | `BakeryID` (primary key), `BakeryName`, `Town` |
| `Product` | `ProductID` (primary key), `ProductName`, `PricePence`, `BakeryID` (foreign key) |

Clyde Bakery has `BakeryID` 1. Two products link to it.

| ProductID | ProductName | BakeryID |
| --- | --- | --- |
| 101 | Morning roll | 1 |
| 102 | Oat biscuit | 1 |

Both products can use the same `BakeryID`. Each product has its own `ProductID`. This is a **one-to-many** relationship because one bakery can supply many products.

## 1. Enable foreign-key checks

Start with a blank SQLite database. Run all the code blocks in order in the same SQLite connection.

This command tells SQLite to check the links between records.

```sql
PRAGMA foreign_keys = ON;
```

## 2. Create the Bakery table

This code creates the `Bakery` table with `BakeryID` as its primary key.

```sql
CREATE TABLE Bakery (
    BakeryID INTEGER PRIMARY KEY,
    BakeryName TEXT NOT NULL,
    Town TEXT NOT NULL
);
```

## 3. Create the Product table

This code creates the `Product` table and links it to `Bakery`.

```sql
CREATE TABLE Product (
    ProductID INTEGER PRIMARY KEY,
    ProductName TEXT NOT NULL,
    PricePence INTEGER NOT NULL,
    BakeryID INTEGER NOT NULL REFERENCES Bakery(BakeryID)
);
```

`NOT NULL` means a value must be entered.

`REFERENCES Bakery(BakeryID)` means the product’s `BakeryID` must match a bakery in the `Bakery` table.

## 4. Add valid records

Add the bakeries first so the products can link to them.

```sql
INSERT INTO Bakery (BakeryID, BakeryName, Town)
VALUES (1, 'Clyde Bakery', 'Glasgow'),
       (2, 'Harbour Bakery', 'Greenock'),
       (3, 'Park Bakery', 'Glasgow');
```

Now add the products with the matching bakery IDs.

```sql
INSERT INTO Product (ProductID, ProductName, PricePence, BakeryID)
VALUES (101, 'Morning roll', 80, 1),
       (102, 'Oat biscuit', 120, 1),
       (103, 'Empire biscuit', 120, 3),
       (104, 'Sourdough loaf', 350, 3),
       (105, 'Fruit scone', 100, 2);
```

Prices are stored in pence. For example, £1.20 is stored as `120`.

## 5. Try an invalid record

This code tries to add a product for bakery 99.

```sql
INSERT INTO Product (ProductID, ProductName, PricePence, BakeryID)
VALUES (106, 'Shortbread', 110, 99);
```

SQLite stops this insert because bakery 99 is not listed in the `Bakery` table.

[Next lesson — SQL Equi-Join Operations](../../../docs/04-ddd/4.4-implementation/3.4.3-sql-equi-joins.md)
