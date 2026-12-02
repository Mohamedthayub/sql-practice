/*Exercise 11: Find employees who don't have any projects assigned.

Exercise 12: Display employees and their managers using SELF JOIN.

Exercise 13: Find the total number of employees in each department.

Expected output structure:
department_name	total_employees
Engineering	2
Marketing	1
HR	1


Exercise 14: Find the average salary of employees in each department.

Exercise 15: Find departments having more than one employee.

Hint: You will need JOIN + GROUP BY + HAVING.
*/

use PRACTICE;

SHOW TABLES;


SELECT
    e.employee_name
FROM employees AS e
LEFT JOIN projects AS p
ON e.employee_id = p.employee_id
WHERE p.project_id IS NULL;

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
ON e.manager_id = m.employee_id;

select count(*) as total_employees,d.department_name from employees as e
inner join departments as d  on e.department_id = d.department_id
group by department_name


select avg(e.salary) as average_salary,d.department_name from employees as e 
inner join  departments as d on e.department_id = d.department_id
group by department_name;




select count(*) as total_employees,d.department_name from employees as e
inner join departments as d  on e.department_id = d.department_id
group by department_name
having count(*) > 1;