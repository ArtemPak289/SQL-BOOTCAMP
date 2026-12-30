-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN;
-- B
BEGIN;
-- A
SELECT name,rating FROM pizzeria;
-- B
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- B
COMMIT;
-- A
SELECT name,rating FROM pizzeria;
-- A
COMMIT;
-- A
SELECT name,rating FROM pizzeria;
-- B
SELECT name,rating FROM pizzeria;
