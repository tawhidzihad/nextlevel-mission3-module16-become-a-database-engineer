-- DEPARTMENT TABLE CREATE
-- create table departments (
--   department_id serial primary key,
--   department_name varchar(255)
-- )

-- DEPARTMENT DATA INSERT
-- insert into departments (department_name)
-- values
-- ('IT'),
-- ('HR'),
-- ('Finance'),
-- ('Marketing'),
-- ('Sales'),
-- ('Engineering'),
-- ('Customer Support'),
-- ('Management');


-- EMPLOYEE TABLE CREATE
-- create table employees (
--   employee_id serial primary key,
--   employee_name varchar(255),
--   department_id int references departments(department_id),
--   salary decimal(10, 2),
--   hire_date date
-- )

-- EMPLOYEES DATA INSERT
-- insert into employees (employee_name, department_id, salary, hire_date)
-- values
-- ('John Smith', 1, 55000.00, '2022-01-15'),
-- ('Sarah Johnson', 2, 45000.00, '2021-03-20'),
-- ('Michael Brown', 3, 60000.00, '2020-06-10'),
-- ('Emily Davis', 4, 48000.00, '2023-02-12'),
-- ('David Wilson', 5, 52000.00, '2022-08-25'),
-- ('Jessica Taylor', 1, 65000.00, '2019-11-05'),
-- ('Daniel Anderson', 6, 75000.00, '2018-04-18'),
-- ('Olivia Thomas', 2, 47000.00, '2023-07-01'),
-- ('James Martin', 3, 62000.00, '2021-09-14'),
-- ('Sophia White', 4, 50000.00, '2022-05-30'),
-- ('Robert Harris', 5, 54000.00, '2020-12-11'),
-- ('Isabella Clark', 6, 80000.00, '2019-02-22'),
-- ('William Lewis', 1, 58000.00, '2023-01-08'),
-- ('Mia Robinson', 7, 42000.00, '2022-10-19'),
-- ('Benjamin Walker', 3, 67000.00, '2020-03-15'),
-- ('Charlotte Hall', 4, 51000.00, '2021-06-25'),
-- ('Lucas Allen', 5, 56000.00, '2023-04-17'),
-- ('Amelia Young', 6, 78000.00, '2018-08-09'),
-- ('Henry King', 7, 44000.00, '2022-12-03'),
-- ('Evelyn Wright', 1, 61000.00, '2021-11-21'),
-- ('Alexander Scott', 2, 49000.00, '2020-07-16'),
-- ('Harper Green', 3, 64000.00, '2019-05-12'),
-- ('Sebastian Baker', 4, 53000.00, '2023-09-28'),
-- ('Abigail Adams', 5, 57000.00, '2022-02-14'),
-- ('Jack Nelson', 6, 82000.00, '2018-01-30'),
-- ('Ella Carter', 7, 46000.00, '2021-04-06'),
-- ('Owen Mitchell', 1, 59000.00, '2020-10-23'),
-- ('Grace Perez', 2, 51000.00, '2023-06-18'),
-- ('Matthew Roberts', 5, 55000.00, '2022-07-07'),
-- ('Lily Turner', 3, 69000.00, '2019-12-20');




-- INNER JOIN TO RETRIVE EMPLOYEE AND DEPARTMENT INFORMATION:
-- select * from employees
-- inner join departments on employees.department_id = departments.department_id

-- NAME ALIAS
-- select * from employees as e
-- inner join departments as d on e.department_id = d.department_id

-- USING() SYNTAX
-- select * from employees inner join departments using(department_id)


-- SHOW DEPARTMENT NAME WITH AVARAGE SALARY:
select department_name, round(avg(salary)) from employees
inner join departments using(department_id)
group by department_name



-- COUNT EMPLOYEES IN EACH DEPARTMENT:
select department_name, count(*) from employees
inner join departments using(department_id)
group by department_name



-- FIND THE DEPARTNAME WITH THE HIGHEST AVARAGE SALARY:
select department_name, round(avg(salary)) as avg_salary from employees
inner join departments using(department_id)
group by department_name order by avg_salary desc limit 1



-- COUNT EMPLOYEES HIRED EACH YEAR
-- select extract(year from '2020-12-25'::date)
-- select extract(year from hire_date) from employees
select extract(year from hire_date) as hired_year, count(*) from employees
group by hired_year
