# Mission 3 — Module 16: Advanced SQL Concepts (PostgreSQL)

> **Quick Study Guide** built from handwritten class notes and practice SQL scripts.  
> Every topic includes **easy-to-remember mental models** (English + বাংলা নোট), **clean syntax templates**, **golden rules**, and **direct links to the `.sql` practice files**.

---

## Attached Practice Files (`.sql`)

| # | Topic | Practice File | What It Covers |
|---|-------|---------------|----------------|
| 1 | Joins, Aliases & `USING()` | [`Name ALIAS and Syntax of USING.sql`](./Name%20ALIAS%20and%20Syntax%20of%20USING.sql) | `INNER JOIN`, table aliases (`AS e`, `AS d`), and `USING(department_id)` |
| 2 | Date `EXTRACT` & Aggregations | [`SQL Problem Solve.sql`](./SQL%20Problem%20Solve.sql) | `GROUP BY`, `ROUND(AVG(...))`, `COUNT(*)`, `LIMIT 1`, `EXTRACT(year FROM ...)` |
| 3 | Subqueries | [`Subqueries.sql`](./Subqueries.sql) | Inner & outer queries (`MAX`, `AVG`, department-filtered queries) |
| 4 | Functions in PostgreSQL | [`Function in PostgreSQL.sql`](./Function%20in%20PostgreSQL.sql) | `CREATE FUNCTION`, `RETURNS int` vs `RETURNS void`, calling with `SELECT` |
| 5 | Stored Procedures | [`PROCEDURE.sql`](./PROCEDURE.sql) | `CREATE PROCEDURE`, `DECLARE`, `BEGIN ... END`, calling with `CALL` |
| 6 | Triggers in SQL | [`Trigger.sql`](./Trigger.sql) | `CREATE TRIGGER`, `AFTER DELETE`, `RETURNS TRIGGER`, `OLD` record logging |
| 7 | Indexing & `EXPLAIN ANALYZE` | [`Indexing.sql`](./Indexing.sql) | `CREATE INDEX`, `DROP INDEX`, measuring query speed with `EXPLAIN ANALYZE` |

---

## 1. Joins, Table Aliases & `USING()` Syntax

> Practice file: [`Name ALIAS and Syntax of USING.sql`](./Name%20ALIAS%20and%20Syntax%20of%20USING.sql)

When combining rows from two related tables (`employees` and `departments`), you can write the join in three progressively cleaner ways:

1. **Standard `INNER JOIN ... ON`:**
   ```sql
   SELECT * FROM employees
   INNER JOIN departments
     ON employees.department_id = departments.department_id;
   ```
2. **Table Name Alias (`AS`):** Shortens table names so queries stay clean and readable.
   ```sql
   SELECT * FROM employees AS e
   INNER JOIN departments AS d
     ON e.department_id = d.department_id;
   ```
3. **`USING()` Shortcut:** Use `USING(column_name)` when **both tables share the exact same column name** (here, `department_id`).
   ```sql
   SELECT * FROM employees
   INNER JOIN departments USING (department_id);
   ```

> **Memory Tip:** Same column name in both tables? Skip `ON a.col = b.col` and just write `USING (col)`.

---

## 2. Date Extract From String (`::date` & `EXTRACT`)

> Practice file: [`SQL Problem Solve.sql`](./SQL%20Problem%20Solve.sql)

```sql
SELECT EXTRACT(year FROM '2020-12-25'::date);
```

### How It Works (As Handwritten)
- **`::date` (Type Casting):**  
  `::date` দেওয়ার কারণ হলো **String Format কে Date Format এ রূপান্তর করা** (it converts a text string like `'2020-12-25'` into a real PostgreSQL `DATE` value).
- **`EXTRACT(part FROM date_value)`:**  
  কোনো `DATE` Format এর value থেকে **নির্দিষ্ট অংশ বের করার জন্য** `EXTRACT` ব্যবহার করা হয় — যেমন এখানে `year` বলা হয়েছে, তাই আমরা শুধু সাল (`2020`) পাবো। (You can also extract `month`, `day`, etc.)

### Applied Example (From [`SQL Problem Solve.sql`](./SQL%20Problem%20Solve.sql))
```sql
-- Count how many employees were hired each year
SELECT EXTRACT(year FROM hire_date) AS hired_year, COUNT(*)
FROM employees
GROUP BY hired_year;
```
Also practiced in [`SQL Problem Solve.sql`](./SQL%20Problem%20Solve.sql):
- Rounded average salary per department: `ROUND(AVG(salary))` with `GROUP BY department_name`
- Employee count per department: `COUNT(*)` with `GROUP BY department_name`
- Department with the highest average salary: `ORDER BY avg_salary DESC LIMIT 1`

---

## 3. Subqueries (Inner Query & Outer Query)

> Practice file: [`Subqueries.sql`](./Subqueries.sql)

### Concept (As Handwritten)
- **Subquery কী?**  
  কোনো একটা **Main Query-এর মধ্যে আবার অন্য Query করাকেই Subquery বলে** (a query nested inside another query).
- **লেখার নিয়ম:**  
  যেখানে Subquery করা দরকার, সেখানে **First Bracket `( )`** দিয়ে তার মধ্যে Query-টি লিখতে হয়।
- **২টি অংশ মনে রাখুন:**
  - **Inner Query:** ব্র্যাকেট `( )`-এর ভেতরের Query-টাকে **Inner Query** বলে (এটা আগে চলে)।
  - **Outer Query:** বাইরের Main Query-টাকে **Outer Query** বলে (Inner Query-এর রেজাল্ট ব্যবহার করে)।

```text
Outer Query (Main Query)
  └── WHERE column = ( Inner Query inside parentheses )
```

### Examples (From [`Subqueries.sql`](./Subqueries.sql))
```sql
-- 1. Find employees who get the highest salary
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 2. Find employees earning more than the average salary
SELECT * FROM employees
WHERE salary > (
  SELECT AVG(salary) FROM employees
);

-- 3. Name of the employee with the highest salary in HR department
SELECT name FROM employees
WHERE salary = (
  SELECT MAX(salary) FROM employees
  WHERE department = 'HR'
);
```

---

## 4. Functions in PostgreSQL

> Practice file: [`Function in PostgreSQL.sql`](./Function%20in%20PostgreSQL.sql)

### Syntax Template (As Handwritten)
```sql
CREATE FUNCTION <function_name>(<arg> <type>)   -- (1) Optional parameters with types
RETURNS <void | data_type>                      -- (2) Return type (e.g., int, varchar, or void)
LANGUAGE <SQL | PLPGSQL>                        -- (3) Language used inside the body
AS
$$
  -- Function Body;                             -- (4) Statements end with ;
$$;
```

### Key Rules to Remember (As Handwritten)
1. **Arguments (`ARG`):** চাইলে Parameter/Argument নিতে পারি, **কিন্তু সেটার অবশ্যই Data Type বলে দিতে হবে** (e.g., `employee_id int`). না চাইলে `()` খালি রাখা যায়।
2. **`RETURNS`:** Function কোনো মান ফেরত দিলে তার Type (`int`, `varchar`, etc.) দিতে হবে, আর কিছু Return না করলে `void` দিতে হবে।
3. **`LANGUAGE`:** সাধারণত `SQL` বা `PLPGSQL` ব্যবহার হয়।
4. **Inside the `$$ ... $$` Body:**
   - **অবশ্যই Body-এর ভিতরে প্রতিটি Statement/লাইন শেষ হলে `;` (semicolon) ব্যবহার করতে হবে।**
   - Multiple parameters বা multiple columns/items আলাদা করতে `,` (comma) ব্যবহার করতে হবে।
5. **Run Before Using:**  
   **Function ব্যবহার করার আগে অবশ্যই `CREATE FUNCTION ...` কোডটি RUN করতে হবে** (যাতে ডাটাবেজে সেভ হয়), তারপর `SELECT function_name();` দিয়ে কল করতে হবে।

### Examples (From [`Function in PostgreSQL.sql`](./Function%20in%20PostgreSQL.sql))
```sql
-- Function that returns a value (int)
CREATE FUNCTION emp_count()
RETURNS int
LANGUAGE sql
AS
$$
  SELECT COUNT(*) FROM employees;
$$;

SELECT emp_count();

-- Function with parameter & no return (void)
CREATE FUNCTION delete_emp_by_id(employee_id int)
RETURNS void
LANGUAGE sql
AS
$$
  DELETE FROM employees WHERE id = employee_id;
$$;

SELECT delete_emp_by_id(10);
```

---

## 5. Stored Procedures (`PROCEDURE`)

> Practice file: [`PROCEDURE.sql`](./PROCEDURE.sql)

### What Makes a Procedure Different? (As Handwritten)
**Procedure একদম Function-এর মতোই, তবে:**
- এখানে **`RETURNS` করতে হয় না** (it does not return a value directly).
- এর ভিতরে **Transaction (`COMMIT`) ও `ROLLBACK` করা যায়**।
- Function কল হয় `SELECT` দিয়ে, কিন্তু Procedure কল হয় **`CALL`** দিয়ে।

### Syntax Template (As Handwritten)
```sql
CREATE PROCEDURE <procedure_name>(<arg> <type>)
LANGUAGE plpgsql
AS
$$
  DECLARE
    -- Variable declaration (must specify data type);
  BEGIN
    -- All statements start here (end each query with ;);
  END;
$$;
```

### Block-by-Block Rules (As Handwritten)
- **`DECLARE`:** `DECLARE` ব্যবহার করে local **Variable সেট করা যায়, এবং অবশ্যই তার Data Type বলে দিতে হবে** (e.g., `avg_salary int;`).
- **`BEGIN`:** এখানে মূল Code লেখা শুরু হয় এবং **প্রতিটি Query/Statement শেষ হলে `;` ব্যবহার করতে হবে**।
- **`END;`:** মানে Procedure ব্লকের শেষ।

### Examples (From [`PROCEDURE.sql`](./PROCEDURE.sql))
```sql
-- 1. Simple procedure to delete an employee
CREATE PROCEDURE delete_emp_using_id(emp_id int)
LANGUAGE plpgsql
AS
$$
  BEGIN
    DELETE FROM employees WHERE id = emp_id;
  END;
$$;

CALL delete_emp_using_id(9);

-- 2. Procedure using DECLARE variable + INTO + UPDATE
CREATE PROCEDURE increase_low_salary(department_name varchar(255))
LANGUAGE plpgsql
AS
$$
  DECLARE
    avg_salary int;
  BEGIN
    SELECT AVG(salary) INTO avg_salary FROM employees
    WHERE department = department_name;

    UPDATE employees SET salary = salary * 1.1
    WHERE department = department_name AND salary < avg_salary;
  END;
$$;

CALL increase_low_salary('IT');
```

### Quick Comparison: `FUNCTION` vs `PROCEDURE`

| Feature | `FUNCTION` | `PROCEDURE` |
|---------|------------|-------------|
| `RETURNS` clause | Required (`int`, `void`, `trigger`, etc.) | Not used |
| `DECLARE ... BEGIN ... END;` | Optional in `SQL`, used in `PLPGSQL` | Standard in `PLPGSQL` |
| Transaction (`COMMIT`/`ROLLBACK`) | Not allowed inside standard functions | Supported |
| How to execute | `SELECT func_name(...);` | `CALL proc_name(...);` |

---

## 6. Triggers in SQL

> Practice file: [`Trigger.sql`](./Trigger.sql)

A **Trigger** automatically runs a function whenever a specific event (`INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`) happens on a table.

### Syntax Template (As Handwritten)
```sql
CREATE TRIGGER <trigger_name>
AFTER DELETE                                  -- (1) Timing + Event
ON <table_name>                               -- (2) Target Table
FOR EACH ROW
EXECUTE FUNCTION <function_name>();           -- (3) Trigger Function
```

### Step-by-Step Meaning `(1)` `(2)` `(3)` (As Handwritten)
1. **Timing & Event `(1)`:**
   - **Timing:** `BEFORE`, `AFTER`, অথবা `INSTEAD OF` হতে পারে।
   - **Event:** `INSERT`, `UPDATE`, `DELETE`, অথবা `TRUNCATE` হতে পারে।
2. **Target Table `(2)`:**  
   এখানে সেই **Table-এর নাম** হবে **যেই Table-এর উপরে এই Trigger চালাতে চাচ্ছি**।
3. **Trigger Function `(3)`:**  
   এটা হবে সেই **Function যা কল হলে Trigger-এর যেই Logic সেটা রান হবে**। (এই Function-এর Return Type অবশ্যই `RETURNS trigger` হতে হবে।)

### Golden Record Rule (As Handwritten)
```text
DELETE  =  OLD     (Use OLD.<column> to access the deleted row)
INSERT  =  NEW     (Use NEW.<column> to access the newly inserted row)
UPDATE  =  OLD & NEW  (OLD = before change, NEW = after change)
```

### Working Audit Log Example (From [`Trigger.sql`](./Trigger.sql))
```sql
-- Step 1: Create the trigger function (RETURNS TRIGGER)
CREATE FUNCTION logs_employee_deletion()
RETURNS trigger
LANGUAGE plpgsql
AS
$$
  BEGIN
    INSERT INTO employee_logs(emp_name, action)
    VALUES (OLD.name, 'delete');
    RETURN OLD;
  END;
$$;

-- Step 2: Attach the trigger to the employees table
CREATE TRIGGER save_employee_delete_logs
AFTER DELETE
ON employees
FOR EACH ROW
EXECUTE FUNCTION logs_employee_deletion();

-- Step 3: Test it (deleting an employee automatically logs into employee_logs)
SELECT delete_emp_by_id(10);
```

---

## 7. Indexing & `EXPLAIN ANALYZE` in SQL

> Practice file: [`Indexing.sql`](./Indexing.sql)

### What Is Indexing? (As Handwritten)
- **Indexing হলো বইয়ের সূচিপত্র বা তালিকার (List) মতো**, যা দিয়ে ডাটাবেজ অনেক দ্রুত নির্দিষ্ট ডেটা খুঁজে বের করে।
- Database Table-এ যদি **`PRIMARY KEY` (যেমন `id serial primary key`)** ব্যবহার করা হয়, তখন PostgreSQL **স্বয়ংক্রিয়ভাবে একটি Index তৈরি করে দেয়**।
- আর চাইলে আমরা **নিজেও আলাদা Column-এর উপর Index তৈরি করতে পারি**।

### Create & Drop Index Syntax (As Handwritten)
```sql
CREATE INDEX <index_name>         -- (1) Meaningful index name
ON <table_name>(<column_name>);   -- (2) Table name & Column name
```
- **`(1)` Naming Rule:** এখানে Name দেওয়ার সময় **এমনভাবে নাম দিতে হবে যেন দেখলে বোঝা যায় এটা কোন Table-এর কোন Column-এর সাথে Index করা হয়েছে** (যেমন: `idx_users_email`)।
- **`(2)` Target:** এখানে সেই **Table-এর নাম** এবং সেই **Column-এর নাম** দিতে হবে যার উপর Index করতে চাচ্ছি।

**Delete an Index:**
```sql
DROP INDEX <index_name>;   -- এটা দিয়ে তৈরি করা Index-টা ডিলিট করা যায়
```

### `EXPLAIN ANALYZE` (As Handwritten)
- **`EXPLAIN ANALYZE` দিয়ে Query-এর Execution Plan দেখা যায়, এবং Query-টি চলতে কত সময় লাগলো সেটাও দেখা যায়।**
- এটা দিয়ে Index বানানোর আগে এবং পরে Query-এর Speed তুলনা করা যায়!

### Example (From [`Indexing.sql`](./Indexing.sql))
```sql
-- 1. Check execution plan & execution time BEFORE indexing
EXPLAIN ANALYZE
SELECT * FROM users WHERE email = 'user99910@example.com';

-- 2. Create a descriptive index on users(email)
CREATE INDEX idx_users_email
ON users(email);

-- 3. Re-run EXPLAIN ANALYZE to see the faster Index Scan!

-- 4. Remove the index if no longer needed
-- DROP INDEX idx_users_email;
```

---

## 1-Minute Revision Cheat Sheet

- **`::date`** → String কে `DATE` বানায়; **`EXTRACT(year FROM ...)`** → Date থেকে `year`/`month`/`day` বের করে।
- **Subquery** → `( )` এর ভিতরের **Inner Query** আগে চলে, বাইরের **Outer Query** তার রেজাল্ট ব্যবহার করে।
- **Function** → `CREATE FUNCTION` আগে Run করতে হয়; `RETURNS void` বা type দেয়; Parameter নিলে Type বাধ্যতামূলক; `SELECT` দিয়ে কল হয়।
- **Procedure** → Return লাগে না; Transaction/Rollback সাপোর্ট করে; `DECLARE` এ variable, `BEGIN ... END;` এ কোড; `CALL` দিয়ে চলে।
- **Trigger** → `{BEFORE | AFTER | INSTEAD OF} {INSERT | UPDATE | DELETE | TRUNCATE}` + `ON table` + `FOR EACH ROW` + `EXECUTE FUNCTION fn()`; **`DELETE = OLD`**, **`INSERT = NEW`**।
- **Index** → বইয়ের সূচিপত্রের মতো ফাস্ট সার্চ (`idx_table_column`); `DROP INDEX` দিয়ে মুছে ফেলা যায়; **`EXPLAIN ANALYZE`** দিয়ে Query Plan ও Execution Time দেখা যায়।
