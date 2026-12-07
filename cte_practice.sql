use employees;
with avg_salary as(
select emp_no,avg(salary) as average_salary
from salaries
group by emp_no)
select * from avg_salary;

with avg_salary as(
select emp_no,avg(salary) as average_salary
from salaries 
group by emp_no 
having average_salary > 60000)
select * from avg_salary;

with avg_salary as(
select emp_no,avg(salary) as average_salary
from salaries 
group by emp_no)
select * from avg_salary
where average_salary >(
select avg(salary)
from salaries);

with max_salary as(
select emp_no, max(salary) as maximum_salary
from salaries 
group by emp_no)
select * from max_salary;

with dev_dept as(
select e.emp_no,dept_name 
from employees e
inner join dept_emp de
on e.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
where d.dept_name = "Development")
select * from dev_dept;

with dept_each as (
select d.dept_name,
count(de.emp_no) as total_employees 
from departments d
inner join dept_emp de
on de.dept_no = d.dept_no
group by d.dept_name)
select * from dept_each;

with dept_each as (
select d.dept_name,
count(de.emp_no) as total_employees
from departments d
inner join dept_emp de
on de.dept_no = d.dept_no
group by d.dept_name
having total_employees > 30000)
select * from dept_each;

with avg_salary as (
select d.dept_name,
avg(s.salary) as average_salary
from departments d
inner join dept_emp de
on d.dept_no = de.dept_no
inner join salaries s
on de.emp_no = s.emp_no
group by d.dept_name
)
select * from avg_salary;

with max_salary as(
select emp_no, max(salary) as maximum_salary
from salaries 
group by emp_no
having maximum_salary > 100000)
select * from max_salary;

with avg_salary as(
select emp_no,avg(salary) as average_salary
from salaries
group by emp_no
having average_salary > 70000)
select * from avg_salary
order by average_salary desc limit 10;


