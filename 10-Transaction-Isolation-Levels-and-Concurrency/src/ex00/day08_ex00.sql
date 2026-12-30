-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN;
-- A
UPDATE pizzeria SET rating  = 5.0 WHERE name = 'Pizza Hut';
-- A
SELECT name,rating FROM pizzeria;
-- B
SELECT name, rating FROM pizzeria;
-- A
ROLLBACK;
-- B
SELECT name,rating FROM pizzeria;
-- A
BEGIN;
-- A
UPDATE pizzeria SET rating  = 5.0 WHERE name = 'Pizza Hut';
-- A
SELECT name,rating FROM pizzeria;
-- A
COMMIT;
-- B
SELECT name,rating FROM pizzeria;
