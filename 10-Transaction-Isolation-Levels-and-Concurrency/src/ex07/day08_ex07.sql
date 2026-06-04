-- SESSSION #1                                                                      SESSSION #2 --
BEGIN BEGIN TRANSACTION ISOLATION LEVEL READ COMMITED;                              
                                                                                    BEGIN BEGIN TRANSACTION ISOLATION LEVEL READ COMMITED;

UPDATE pizzeria SET name='Morty Pizza' WHERE id = 1;

                                                                                    UPDATE pizzeria SET name='Rick Pizza' WHERE id = 2;

UPDATE pizzeria SET name='Summer Pizza' WHERE id = 2;

                                                                                    UPDATE pizzeria SET name='Jerry Pizza' WHERE id = 1;

COMMIT;

                                                                                    COMMIT;