-- 1. Створи таблицю Pilots
CREATE TABLE Pilots(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    ExperienceYears INTEGER CHECK (ExperienceYears >= 0)
);

-- 2. Створи таблицю Flights
CREATE TABLE Flights(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PilotId INTEGER,
    Destination TEXT NOT NULL,
    TicketPrice REAL CHECK(TicketPrice > 0),
    Passengers INTEGER CHECK(Passengers >= 0),
    FOREIGN KEY (PilotId) REFERENCES Pilots(Id)
);

-- 3.  Додай дані
INSERT INTO Pilots(Name, ExperienceYears)
VALUES
    ('Ivan Petrenko', 10),
    ('Maria Sydorenko', 5),
    ('Oleg Kovalenko', 2),
    ('Anna Shevchenko', 0);

INSERT INTO Flights(PilotId, Destination, TicketPrice, Passengers)
VALUES
    (1, 'Paris', 250.00, 150),
    (2, 'London', 180.00, 200),
    (1, 'New York', 500.00, 300),
    (3, 'Berlin', 120.00, 80);

-- 4. Виведи ім'я пілота та назву пункту призначення для всіх рейсів
SELECT p.Name, f.Destination
FROM Pilots AS p
JOIN Flights AS f ON p.Id = f.PilotId;

-- 5. Виведи всіх пілотів (навіть тих, хто не має рейсів) та кількість їхніх рейсів
SELECT p.Name, COUNT(f.Id)
FROM Pilots AS p
LEFT JOIN Flights AS f ON p.Id = f.PilotId
GROUP BY p.Name;

-- 6. Виведи назву пункту призначення та загальну кількість пасажирів для кожного рейсу (тобто для кожного напрямку)
SELECT Destination, SUM(Passengers)
FROM Flights
GROUP BY Destination;

-- 7. Виведи ім'я пілота та суму грошей, яку він заробив на всіх своїх рейсах (ціна квитка * кількість пасажирів)
SELECT p.Name, SUM(f.TicketPrice * f.Passengers)
FROM Pilots AS p
LEFT JOIN Flights AS f ON p.Id = f.PilotId
GROUP BY p.Name;

-- 8. Виведи назву рейсу (пункт призначення) та його ціну, але тільки для тих рейсів, ціна яких більша за середню ціну всіх рейсів
SELECT Destination, TicketPrice
FROM Flights
WHERE TicketPrice > (SELECT AVG(TicketPrice) FROM Flights);

-- 9. Виведи ім'я пілота, який має найбільший досвід (ExperienceYears). (Використай підзапит)
SELECT Name, ExperienceYears
FROM Pilots
WHERE ExperienceYears = (SELECT MAX(ExperienceYears) FROM Pilots);

-- 10. Виведи ім'я пілота та його досвід, але додай новий стовпчик ExperienceLevel, який буде містити
SELECT Name, ExperienceYears,
    CASE
        WHEN ExperienceYears > 5 THEN 'Senior'
        WHEN ExperienceYears > 2 THEN 'Middle'
        ELSE 'Junior'
    END AS ExperienceLevel
FROM Pilots;
