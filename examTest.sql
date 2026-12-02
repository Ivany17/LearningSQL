-- 1. Створи таблицю Bands
CREATE TABLE Bands(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Country TEXT
);

-- 2. Створи таблицю Concerts
CREATE TABLE Concerts(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    BandId INTEGER,
    Stage TEXT,
    TicketPrice REAL,
    TicketsSold INTEGER
);

-- 3. Додай дані
INSERT INTO Bands(Name, Country)
VALUES
    ('The Rolling Stones', 'UK'),
    ('Daft Punk', 'France'),
    ('Metallica', 'USA'),
    ('Queen', 'UK'),
    ('Coldplay', 'UK');

INSERT INTO Concerts(BandId, Stage, TicketPrice, TicketsSold)
VALUES
    (1, 'Main Stage', 150.00, 5000),
    (2, 'Electronic Stage', 80.00, 3000),
    (3, 'Rock Stage', 120.00, 4000),
    (1, 'Main Stage', 150.00, 2000),
    (4, 'Main Stage', 130.00, 3500);

-- 4. Виведи назву кожного гурту та назву сцени, на якій він виступав, для всіх концертів
SELECT b.Name, c.Stage
FROM Bands AS b
JOIN Concerts AS c ON b.Id = c.BandId;

-- 5. Порахуй, скільки всього квитків було продано на кожен гурт
SELECT b.Name, SUM(c.TicketsSold)
FROM Bands AS b
JOIN Concerts AS c ON b.Id = c.BandId
GROUP BY b.Name;

-- 6. Виведи всі гурти (навіть ті, які не мають концертів) та кількість їхніх концертів.
SELECT b.Name, COUNT(c.Id)
FROM Bands AS b
LEFT JOIN Concerts AS c ON b.Id = c.BandId
GROUP BY b.Name;

-- 7. Зміни ціну квитка на концерт гурту "Daft Punk" на 95.00
UPDATE Concerts
SET TicketPrice = 95.00
WHERE Id = 2;

-- 8. Видали концерт гурту "Queen"
DELETE FROM Concerts
WHERE Id = 5;

-- 9. Виведи назву гурту та загальну суму грошей, яку він заробив на всіх своїх концертах
SELECT b.Name, SUM(c.TicketPrice * c.TicketsSold) AS TotalPrice
FROM Bands AS b
JOIN Concerts AS c ON b.Id = c.BandId
GROUP BY b.Name;