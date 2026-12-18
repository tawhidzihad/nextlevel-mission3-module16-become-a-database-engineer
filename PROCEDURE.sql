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



-- CREATE PROCEDURE (OR PROCEDURE SYNTAX) 
create procedure delete_emp_using_id(emp_id int)
language plpgsql
as
$$
  begin
    delete from employees where id = emp_id;
  end;
$$

call delete_emp_using_id(9)



-- select avg(salary) from employees
-- where department = 'IT'


-- AUTO INCREASE LOW SALARY
create procedure increase_low_salary(department_name varchar(255))
language plpgsql
as
$$
  declare
  avg_salary int;
  begin
    select avg(salary) into avg_salary from employees
    where department = department_name;

    update employees set salary = salary * 1.1
    where department = department_name and salary < avg_salary;
  end;
$$


call increase_low_salary('IT')
