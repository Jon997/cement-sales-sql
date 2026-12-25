create table departments (branch_id int, department_id int primary key, dep_chif_id int);
create table salesman (id int primary key, name text, department_id int references departments);
create table items (id text, name text, price numeric, is_actual int);
create table services (id text, name text, price numeric, is_actual int);
create table sales (salesman_id int, item_id text, quantity int, final_price numeric);
-- After importing the CSV files, run this to check the row counts (20, 19, 75, 15, 3000)
select 'departments' as table_name, count(*) from departments
union all select 'salesman', count(*) from salesman
union all select 'items', count(*) from items
union all select 'services', count(*) from services
union all select 'sales', count(*) from sales;