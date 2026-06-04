-- SESSSION #1                                                                      SESSSION #2 --
BEGIN;                                                                              
                                                                                    BEGIN;

SELECT name,rating FROM pizzeria;

                                                                                    UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
                                                                                    COMMIT;
                                                                                    
SELECT name,rating FROM pizzeria;
COMMIT;

SELECT name,rating FROM pizzeria;
                                                                                    SELECT name,rating FROM pizzeria;
