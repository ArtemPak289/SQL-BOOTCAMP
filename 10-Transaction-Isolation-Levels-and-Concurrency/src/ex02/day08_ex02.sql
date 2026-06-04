-- SESSSION #1                                                                      SESSSION #2 --
BEGIN ISOLATION LEVEL REPEATABLE READ;
                                                                                    BEGIN ISOLATION LEVEL REPEATABLE READ ;
SELECT name,rating FROM pizzeria;
                                                                                    SELECT name,rating FROM pizzeria;
UPDATE pizzeria SET rating = 4.0 WHERE name = 'Pizza Hut';
                                                                                    UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
COMMIT;
                                                                                    COMMIT;
SELECT name,rating FROM pizzeria;       
                                                                                    SELECT name,rating FROM pizzeria;