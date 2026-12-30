-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN ISOLATION LEVEL REPEATABLE READ;
-- B
BEGIN ISOLATION LEVEL REPEATABLE READ ;
-- A
SELECT name,rating FROM pizzeria;
-- B
SELECT name,rating FROM pizzeria;
-- A
UPDATE pizzeria SET rating = 4.0 WHERE name = 'Pizza Hut';
-- B
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- A
COMMIT;
-- B
COMMIT;
-- A
SELECT name,rating FROM pizzeria;
-- B
SELECT name,rating FROM pizzeria;
