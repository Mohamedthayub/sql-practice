use PRACTICE;

SHOW TABLES;

/*
No.	Exercise
6	Count the total number of employees in each department, including empty departments.
7	Find the highest salary in each department.
8	Find the lowest salary in each department.
9	Calculate the total salary expenditure for each department.
10	Find the average salary of employees in each department.
11	Find departments having an average salary greater than 40,000.
12	Find departments having at least two employees.
*/

select  d.department_name,count(e.employee_id) as total_employees from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name;


select  d.department_name,max(e.salary) as higest_salary from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name;


select d.department_name  min(e.salary) as lowest_salary from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name;

select d.department_name, sum(e.salary) as total_salary from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name


select  d.department_name,avg(e.salary) as average_salary from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name



select  d.department_name,avg(e.salary) as lowest_salary from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name
having avg(e.salary) > 40000;


select  d.department_name , count(*) as total_employees from employees as e 
inner join departments as d on e.department_id = d.department_id
group by d.department_name
having count(*) >= 2 