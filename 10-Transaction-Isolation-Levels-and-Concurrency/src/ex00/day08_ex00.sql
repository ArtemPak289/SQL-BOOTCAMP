
-- STEP 1 
-- Session #1
BEGIN;

UPDATE pizzeria SET rating  = 5.0 WHERE name = 'Pizza Hut';

SELECT name,rating FROM pizzeria;

ROLLBACK;

-- STEP 2
-- Session #2

SELECT name,rating FROM pizzeria;

-- STEP 3
-- Session #1

BEGIN;

UPDATE pizzeria SET rating  = 5.0 WHERE name = 'Pizza Hut';

SELECT name,rating FROM pizzeria;

COMMIT;

-- STEP 4

SELECT name,rating FROM pizzeria;






