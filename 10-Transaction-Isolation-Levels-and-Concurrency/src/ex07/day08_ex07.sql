-- Interleave sessions A and B in order. See the module README.
-- A
BEGIN ISOLATION LEVEL READ COMMITTED;
-- B
BEGIN ISOLATION LEVEL READ COMMITTED;
-- A
UPDATE pizzeria SET name='Morty Pizza' WHERE id = 1;
-- B
UPDATE pizzeria SET name='Rick Pizza' WHERE id = 2;
-- A
UPDATE pizzeria SET name='Summer Pizza' WHERE id = 2;
-- B
UPDATE pizzeria SET name='Jerry Pizza' WHERE id = 1;
-- A
COMMIT;
-- B
COMMIT;
