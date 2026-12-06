-- 1. Створи таблицю Students
CREATE TABLE Students(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    Age INTEGER CHECK (Age >= 17),
    Status TEXT DEFAULT 'Active'
);

-- 2. Створи таблицю Grades
CREATE TABLE Grades(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    StudentId INTEGER,
    Subject TEXT NOT NULL,
    Grade INTEGER CHECK (Grade >= 1 AND Grade <= 5),
    FOREIGN KEY (StudentId) REFERENCES Students(Id)
);

-- 3. Додай дані
INSERT INTO Students(Name, Email, Age, Status)
VALUES
    ('Ivan', 'ivan@example.com', 20, 'Active'),
    ('Maria', 'maria@example.com', 22, 'Active'),
    ('Oleg', 'oleg@example.com', 19, 'Inactive'),
    ('Anna', 'anna@example.com', 21, 'Active');

INSERT INTO Grades(StudentId, Subject, Grade)
VALUES
    (1, 'Math', 5),
    (1, 'Physics', 4),
    (2, 'Math', 5),
    (2, 'Chemistry', 3),
    (3, 'Math', 2),
    (4, 'Physics', 5);

-- 4. Виведи ім'я студента та назву предмета, з якого він отримав оцінку 5.
SELECT s.Name, g.Subject, g.Grade
FROM Students AS S
JOIN Grades AS g ON s.Id = g.StudentId
WHERE g.Grade = 5;

-- 5. Виведи ім'я студента та його середню оцінку з усіх предметів.
SELECT s.Name, AVG(g.Grade)
FROM Students AS S
JOIN Grades AS g ON s.Id = g.StudentId
GROUP BY s.Name;

-- 6. Виведи ім'я студента та кількість предметів, з яких він має оцінки. 
SELECT s.Name, COUNT(g.Grade)
FROM Students AS S
JOIN Grades AS g ON s.Id = g.StudentId
GROUP BY s.Name;

-- 7. Виведи ім'я студента, який отримав найвищу оцінку з предмету "Math"
SELECT Students.Name, Grades.Grade
FROM Students
JOIN Grades ON Students.Id = Grades.StudentId
WHERE Grade = (SELECT MAX(Grade) FROM Grades WHERE Subject = 'Math') AND Subject = 'Math';

-- 8. Зміни статус студента Oleg на 'Active'.
UPDATE Students
SET Status = 'Active'
WHERE Id = 3;

-- 9. Видали оцінку студента Ivan з предмету "Physics"
DELETE FROM Grades
WHERE Id = 2;

-- 10. Виведи ім'я студента та назву предмета, з якого він отримав оцінку нижче середньої оцінки з цього ж предмету.
SELECT Students.Name, Grades.Grade, Grades.Subject
FROM Students
JOIN Grades ON Students.Id = Grades.StudentId
WHERE Grade < (SELECT AVG(Grade) FROM Grades);