-- Test VIEW ExpensiveElectronics for gadgets in Electronics that are more expensive than 1000
CREATE VIEW ExpensiveElectronics AS
SELECT Name, Price
FROM Electronics
WHERE Price > 1000;

SELECT * FROM ExpensiveElectronics;