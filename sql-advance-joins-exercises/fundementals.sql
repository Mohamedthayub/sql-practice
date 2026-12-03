USE PRACTICE;
SHOW TABLES;
/*
No.	Exercise
1	Display employee name, department name and salary for all employees who have a matching department.
2	Find employees who don't belong to any existing department.
3	Find departments that don't have any employees.
4	Display all employees, including those who don't have projects assigned.
5	Find employees who have no manager.
-- */

select e.employee_name,d.department_name from employees as e 
inner join departments as d  on  e.department_id = d.department_id;

select e.employee_name,d.department_name from employees as e 
left join departments as d on e.department_id = d.department_id
where e.department_id is null;


SELECT
    d.department_name
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

select  e.employee_name,p.project_name from employees as e 
left join projects  as p on e.employee_id  = p.employee_id
where p.project_name is null;

select * from employees;
select e.employee_name,d.department_name from employees as e 
left join  departments as d on  e.department_id = d.department_id
where manager_id is null;




select * from employees;