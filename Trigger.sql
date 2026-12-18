-- LOGS TABLE CREATE
-- create table employee_logs (
--   id serial primary key,
--   emp_name varchar(255),
--   action varchar(25),
--   action_time timestamp default now()
-- )


-- CREATE TRIGGER (OR TRIGGER SYNTAX)
create trigger save_employee_delete_logs
after delete
on employees
for each row
execute function logs_employee_deletion()


-- {BEFORE | AFTER | INSTADE OF} {INSERT | UPDATE | DELETE | TRUNCATE}
-- ON TABLE NAME
-- [FOR EACH ROW] 
-- EXECUTE FUNCTION NAME function_name();


-- EXECUTE FUNCTION FOR TRIGGER (Return type will be trigger)
create function logs_employee_deletion()
returns trigger
language plpgsql
as
$$
  begin
  insert into employee_logs(emp_name, action) values(old.name, 'delete');
  return old;
  end;
$$


-- TEST THE TRIGGER
select delete_emp_by_id(10)
