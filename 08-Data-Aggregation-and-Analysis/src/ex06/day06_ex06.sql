create sequence seq_person_discounts start with 1;
alter sequence seq_person_discounts owned by person_discounts.id;
alter table person_discounts alter column id set default nextval('seq_person_discounts');
select setval('seq_person_discounts', (select coalesce(max(id), 0) from person_discounts) + 1, false);
