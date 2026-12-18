-- CREATE EMPLOYEES TABLE
-- create table employees (
--   id serial primary key,
--   name varchar(255),
--   department varchar(255),
--   salary int
-- )


-- DATA INSERT INTO EMPLOYEES TABLE
-- insert into employees (name, department, salary) values
-- ('John Doe', 'IT', 55000),
-- ('Alice Smith', 'HR', 45000),
-- ('Michael Brown', 'Finance', 60000),
-- ('Sarah Wilson', 'Marketing', 48000),
-- ('David Miller', 'IT', 65000),
-- ('Emma Johnson', 'Sales', 42000),
-- ('James Taylor', 'Finance', 58000),
-- ('Olivia Davis', 'HR', 47000),
-- ('Robert Anderson', 'Marketing', 52000),
-- ('Sophia Martinez', 'Sales', 50000);



-- FIND THE HIGHEST SALARY
select max(salary) from employees 


-- FIND WHICH EMPLOYESS GETS THE HIGHEST SALARY
select * from employees 
where salary = (select max(salary) from employees)


-- FIND EMPLOYEES WHO EARN MORE THAN THE AVARAGE SALARY
select avg(salary) from employees --52200.000000000000

select * from employees
where salary > (
  select avg(salary) from employees
)


-- NAME OF THE EMPLOYEE WHO GETS THE HIGHEST SALARY IN HR DEPARTMENT
-- select * from employees
  
select max(salary) from employees
where department = 'HR'

  
select name from employees
where salary = (
  select max(salary) from employees
  where department = 'HR'
)
