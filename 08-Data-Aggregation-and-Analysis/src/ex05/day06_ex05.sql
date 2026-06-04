comment on table person_discounts is 'Table to store personal discounts for customers at pizzerias';
comment on column person_discounts.id is 'Primary key of person_discounts';
comment on column person_discounts.person_id is 'Foreign key referencing the person table';
comment on column person_discounts.pizzeria_id is 'Foreign key referencing the pizzeria table';
comment on column person_discounts.discount is 'Discount value in percent';
