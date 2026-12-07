-- 1. Створи таблицю Members
CREATE TABLE Members(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    FullName TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    RegistrationDate TEXT DEFAULT CURRENT_DATE
);

-- 2. Створи таблицю Loans
CREATE TABLE Loans(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    MemberId INTEGER,
    BookTitle TEXT NOT NULL,
    LoanDate TEXT NOT NULL,
    DaysLate INTEGER CHECK (DaysLate >= 0),
    FOREIGN KEY (MemberId) REFERENCES Members(Id)
);

-- 3. Додай дані
INSERT INTO Members(FullName, Email, RegistrationDate)
VALUES
    ('Ivan Petrenko', 'ivan@example.com', '2024-01-15'),
    ('Maria Sydorenko', 'maria@example.com', '2024-02-20'),
    ('Oleg Kovalenko', 'oleg@example.com', '2024-03-10'),
    ('Anna Shevchenko', 'anna@example.com', '2024-04-05');

INSERT INTO Loans(MemberId, BookTitle, LoanDate, DaysLate)
VALUES
    (1, 'SQL for Beginners', '2024-05-01', 5),
    (2, 'Python Crash Course', '2024-05-10', 0),
    (1, 'C# in Depth', '2024-05-15', 2),
    (3, 'The Art of Programming', '2024-05-20', 10),
    (2, 'Data Science Handbook', '2024-06-01', 0);

-- 4. Виведи ім'я читача та назву книги, яку він взяв, для всіх позик
SELECT m.FullName, l.BookTitle
FROM Members AS m
JOIN Loans AS l ON m.Id = l.MemberId;

-- 5. Порахуй, скільки книг взяв кожен читач
SELECT m.FullName, COUNT(l.id)
FROM Members AS m
JOIN Loans AS l ON m.Id = l.MemberId
GROUP BY m.FullName;

-- 6. Виведи всіх читачів (навіть тих, хто не брав книг) та кількість їхніх позик
SELECT m.FullName, COUNT(l.Id)
FROM Members AS m
LEFT JOIN Loans AS l ON m.Id = l.MemberId
GROUP BY m.FullName;

-- 7. Зміни кількість прострочених днів (DaysLate) для позики з Id = 1 на 7
UPDATE Loans
SET DaysLate = 7
WHERE Id = 1;

-- 8. Видали позику з Id = 5.
DELETE Loans
WHERE Id = 5;

-- 9. Виведи ім'я читача, який має найбільшу кількість прострочених днів (DaysLate) за одну позику
SELECT Members.FullName, Loans.DaysLate
FROM Loans
JOIN Members ON Loans.MemberId = Members.Id
WHERE DaysLate = (SELECT MAX(Loans.DaysLate) FROM Loans);

-- 10. Виведи ім'я читача та назву книги, але тільки для тих позик, де DaysLate більше середнього значення DaysLate по всіх позиках.
SELECT Members.FullName, Loans.BookTitle
FROM Loans
JOIN Members ON Loans.MemberId = Members.Id
Where DaysLate > (SELECT AVG(Loans.DaysLate) FROM Loans);