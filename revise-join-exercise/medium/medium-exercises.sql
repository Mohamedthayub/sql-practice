use PRACTICE;

SHOW TABLES;



/*
Level 2: Intermediate (5 exercises)
Exercise 6: Find all employees whose salary is greater than 40,000 and display their department names.

Exercise 7: Display the employee name, department name, and project name using three-table JOINs.

Exercise 8: Find departments that don't have any employees.

Exercise 9: Display all employees working in the Marketing department.

Exercise 10: Find employees who have a project assigned to them.

*/


select e.employee_name,e.salary,d.department_name from employees as e 
inner join departments as d on e.department_id = d.department_id
where e.salary > 40000


select e.employee_name,d.department_name,p.project_name from employees as e 
inner join departments as d on e.department_id = d.department_id
inner join projects as p on  e.employee_id = p.employee_id



SELECT
    d.department_id,
    d.department_name
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;



select * from departments as d ;


select * from projects;

select e.employee_name,d.department_name from employees as e 
inner join departments as d on e.department_id = d.department_id
where  d.department_name = 'Marketing';


select e.employee_name,p.project_name from employees as e 
inner join projects as p on e.employee_id = p.employee_id;