SELECT pizza_name, price, pizzeria.name AS pizzeria_name
FROM (
    SELECT id AS menu_id FROM menu
    EXCEPT
    SELECT menu_id FROM person_order
) AS forgotten_menu
JOIN menu ON menu.id = forgotten_menu.menu_id
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
ORDER BY pizza_name, price;
