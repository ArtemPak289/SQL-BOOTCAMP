-- SESSSION #1                                                                      SESSSION #2 --
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
                                                                                    BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT name,rating FROM pizzeria;


                                                                                    UPDATE pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';
                                                                                    COMMIT;


SELECT name,rating FROM pizzeria;
COMMIT;

SELECT name,rating FROM pizzeria;

                                                                                     SELECT name,rating FROM pizzeria;