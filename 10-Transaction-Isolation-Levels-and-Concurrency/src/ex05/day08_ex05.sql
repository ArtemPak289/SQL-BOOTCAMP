-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- B
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- A
SELECT SUM(rating) FROM pizzeria;
-- B
INSERT INTO pizzeria(id,name,rating) VALUES(10,'Kazan Pizza',5);
-- B
COMMIT;
-- A
SELECT SUM(rating) FROM pizzeria;
-- A
COMMIT;
-- A
SELECT SUM(rating) FROM pizzeria;
-- B
SELECT SUM(rating) FROM pizzeria;
