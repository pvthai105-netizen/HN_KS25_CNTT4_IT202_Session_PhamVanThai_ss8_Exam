create database CompanyDB;
use CompanyDB;

create table Department(
	dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee(
	emp_id int primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date ,
    salary decimal(12,2) not null,
    dept_id int, 
    foreign key (dept_id) references Department(dept_id)
);

create table Project(
	project_id int primary key auto_increment,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references Employee(emp_id)
);

select * from Employee;
select * from Department;
select * from Project;
-- thay doi cau truc bangr = alter
alter table Employee 
add column email varchar(100) unique;

alter table Project
modify column project_name varchar(200) not null;

alter table Project
add constraint chk_date check(end_date >= start_date);

-- cau 3: them moi du lieu
insert into Department (dept_id, dept_name, location) 
values
	(1, 'IT', 'Ha Noi'),
    (2, 'HR', 'HCM'),
    (3, 'Marketing', 'Da Nang');
    
insert into Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email)
values 
	(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
    (2, 'Tran Thi B',   0, '1995-05-20', 1200, 1, 'b@gmail.com'),
    (3, 'Le Minh C',    1, '1988-10-10', 2000, 2, 'c@gmail.com'),
    (4, 'Pham Thi D',   0, '1992-12-05', 1800, 3, 'd@gmail.com');
    
insert into Project (project_id, project_name, emp_id, start_date, end_date) 
values
    (101, 'Website Redesign',   1, '2024-01-01', '2024-06-01'),
    (102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
    (103, 'Marketing Campaign', 4, '2024-03-01', NULL);
    
-- cap nhat du lieu 
update Employee
set salary = salary + 200
where dept_id = 1;

update Project 
set end_date = '2024-12-31'
where end_date is null;

-- xoa du lieu 
delete from Project 
where start_date < '2024-02-01';

-- cau 4 truy van du lieu
-- 1. case & as
select 
	emp_name, 
    email, 
    gender,
	case gender
		when 1 then 'Nam'
        when 0 then 'Nu'
        else 'other'
	end as Gioi_tinh
from Employee;

-- 2. hamf he thong
select 
	upper(emp_name) emp_name,
    timestampdiff(year, birth_date, curdate()) age
from Employee;

-- 3.inner join
select e.emp_name, e.salary, d.dept_name
from Employee e
join Department d on e.dept_id = d.dept_id;

-- 4. orrder by & limt 
select 
	emp_id, emp_name, salary
from Employee
order by salary desc
limit 2;

-- 5. group by & having 
select 
	 d.dept_name,
     count(e.emp_id) total_emp
from Employee e
join Department d on e.dept_id = d.dept_id
group by d.dept_id , d.dept_name
having count(e.emp_id) >= 2;

-- 6. scalar subquery
select 
	 emp_id,
     emp_name,
     salary
from Employee
where salary > (select avg(salary) from Employee);

-- 7. in operalator subquery
select 
	emp_id,
    emp_name,
    salary, 
    email
from Employee 
where emp_id in (select emp_id from Project where emp_id is not null);

-- 8. correlated subquere
select 
		e1.emp_id,
        e1.emp_name,
        e1.salary, 
        e1.dept_id
from Employee e1
where salary = (select max(salary) from Employee e2 where e1.dept_id = e2.dept_id );

    