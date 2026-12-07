-- 1. Створи таблицю Publishers (Видавництва):
CREATE TABLE Publishers(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Country TEXT
);

-- 2. Створи таблицю Books:
CREATE TABLE Books(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Title TEXT NOT NULL,
    PublisherId INTEGER,
    Price REAL CHECK (Price > 0),
    Genre TEXT DEFAULT 'Unknown',
    FOREIGN KEY (PublisherId) REFERENCES Publishers(Id)
);

-- 3. Додай дані:
INSERT INTO Publishers(Name, Country)
VALUES
    ('Penguin Books', 'UK'),
    ('HarperCollins', 'USA'),
    ('Folio', 'Ukraine');

INSERT INTO Books(Title, PublisherId, Price, Genre)
VALUES
    ('The Great Gatsby', 1, 15.99, 'Classic'),
    ('1984', 1, 12.50, 'Dystopian'),
    ('The Hobbit', 2, 20.00, 'Fantasy'),
    ('To Kill a Mockingbird', 2, 18.75, 'Classic'),
    ('Kobzar', 3, 25.00, 'Poetry');

-- 4. Виведи назву кожної книги та ім'я її видавництва для всіх книг
SELECT b.Title, p.Name
FROM Books AS b
JOIN Publishers AS p ON b.PublisherId = p.Id;

-- 5. Порахуй, скільки книг випустило кожне видавництво
SELECT p.Name, COUNT(b.Id)
FROM Books AS b
JOIN Publishers AS p ON b.PublisherId = p.Id
GROUP BY p.Name;

-- 6. Виведи всі видавництва (навіть ті, що не мають книг) та кількість їхніх книг.
SELECT p.Name, COUNT(b.Id)
FROM Publishers AS p
LEFT JOIN Books AS b ON p.Id = b.PublisherId
GROUP BY p.Name;

-- 7. Зміни ціну книги "1984" на 999.99
UPDATE Books
SET Price = 999.99
WHERE Id = 2;

-- 8. Видали книгу "Kobzar"
DELETE Books
WHERE Id = 5;

-- 9. Виведи назву книги та її ціну, але тільки для тих книг, ціна яких більша за середню ціну всіх книг.
SELECT Title, Price
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);

-- 10. Виведи назву видавництва, яке випустило книгу з найбільшою ціною.
SELECT Publishers.Name
FROM Books
JOIN Publishers ON Books.PublisherId = Publishers.Id
WHERE Books.Price = (SELECT MAX(Books.Price) FROM Books);