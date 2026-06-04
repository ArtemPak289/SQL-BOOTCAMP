-- SESSSION #1                                                                      SESSSION #2 --
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
                                                                                    BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT SUM(rating) FROM pizzeria;

                                                                                    INSERT INTO pizzeria(id,name,rating) VALUES(10,'Kazan Pizza',5);
                                                                                    COMMIT;

SELECT SUM(rating) FROM pizzeria;
COMMIT;


SELECT SUM(rating) FROM pizzeria;

                                                                                    SELECT SUM(rating) FROM pizzeria;

