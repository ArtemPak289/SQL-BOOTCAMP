-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- B
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- A
SELECT SUM(rating) FROM pizzeria;
-- B
INSERT INTO pizzeria(id,name,rating) VALUES(11,'Kazan Pizza 2',4);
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
