-- CREATE USERS TABLE
-- create table users(
--   id serial primary key,
--   name varchar(100),
--   email varchar(150),
--   country varchar(50),
--   signup_date date
-- )


------------------------------

-- 'EXPLAIN ANALYZE' FOR EXPLAIN HOW MUCH TIME SPEND IN EXECUTION TIME
EXPLAIN ANALYZE 
select * from users where email = 'user99910@example.com'



-- CREATING INDEX
create index idx_users_email
on users(email)


-- DROP INDEXING
-- drop index idx_users_email