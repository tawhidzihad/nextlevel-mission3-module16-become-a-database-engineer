-- CREATE A FUNCTION (OR FUNCTION DECLRATION)
create function emp_count()
returns int
language sql
as 
$$
  select count(*) from employees;
$$


select emp_count()



-- FUNCTION BUT NO RETURN (VOID)
create function delete_emp_by_id(employee_id int)
returns void
language sql
as
$$
  delete from employees where id = employee_id;
$$


select delete_emp_by_id(10)
