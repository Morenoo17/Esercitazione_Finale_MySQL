USE EsercitazioneFinale;

INSERT INTO Category (CategoryName)
VALUES 
('Action Figures'),
('Board Games'),
('Educational Toys'),
('Outdoor Toys'),
('Plush Toys');

INSERT INTO Region (RegionName)
VALUES 
('Northern Europe'),
('Southern Europe'),
('Western Europe'),
('North America'),
('Asia'),
('Oceania');

INSERT INTO State (StateName, RegionID)
VALUES
('Germany', 1),
('Sweden', 1),
('Italy', 2),
('Spain', 2),
('France', 3),
('USA', 4),
('Canada', 4),
('Japan', 5),
('China', 5),
('Australia', 6);

INSERT INTO Product (ProductName, CategoryID)
VALUES
('Superhero Figure', 1),
('Robot Warrior', 1),
('Family Board Game', 2),
('Strategy Game', 2),
('Science Kit', 3),
('Math Learning Set', 3),
('Kids Scooter', 4),
('Water Gun', 4),
('Teddy Bear', 5),
('Plush Panda', 5);

INSERT INTO Sales 
(SalesOrderNumber, SalesDate, ProductID, StateID, Quantity, UnitPrice)
VALUES
('TG1001', '2024-01-05', 1, 3, 3, 25),
('TG1002', '2024-01-10', 3, 6, 2, 40),
('TG1003', '2024-01-15', 5, 1, 1, 35),
('TG1004', '2024-02-01', 1, 3, 2, 25),
('TG1005', '2024-02-10', 7, 5, 4, 50),
('TG1006', '2024-02-20', 9, 6, 5, 20),
('TG1007', '2024-03-01', 3, 6, 1, 40),
('TG1008', '2024-03-10', 2, 2, 2, 30),
('TG1009', '2024-03-15', 10, 10, 3, 22),
('TG1010', '2024-03-20', 7, 5, 1, 50);