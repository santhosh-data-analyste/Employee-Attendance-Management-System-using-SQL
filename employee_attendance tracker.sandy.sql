CREATE DATABASE employee_attendance;
USE employee_attendance;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    emp_id INT,
    attendance_date DATE,
    check_in TIME,
    check_out TIME,
    status VARCHAR(20),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
INSERT INTO employees VALUES
(101,'Arun','HR',35000,'2022-01-10'),
(102,'Priya','IT',50000,'2021-03-15'),
(103,'Kiran','Finance',45000,'2020-07-01'),
(104,'Sneha','IT',55000,'2019-09-20'),
(105,'Rahul','HR',40000,'2023-02-11');
INSERT INTO attendance VALUES
(1,101,'2026-05-01','09:05:00','18:00:00','Present'),
(2,102,'2026-05-01','09:45:00','18:30:00','Late'),
(3,103,'2026-05-01','09:00:00','17:45:00','Present'),
(4,104,'2026-05-01',NULL,NULL,'Absent'),
(5,105,'2026-05-01','09:20:00','18:10:00','Present'),

(6,101,'2026-05-02','09:15:00','18:05:00','Present'),
(7,102,'2026-05-02','10:00:00','18:20:00','Late'),
(8,103,'2026-05-02',NULL,NULL,'Absent'),
(9,104,'2026-05-02','09:10:00','18:00:00','Present'),
(10,105,'2026-05-02','09:30:00','18:15:00','Late');

SELECT * FROM attendance;
SELECT *
FROM attendance
WHERE status = 'Present';
SELECT *
FROM attendance
WHERE status = 'Absent';
SELECT *
FROM attendance
WHERE status = 'Late';
SELECT COUNT(*) AS present_count
FROM attendance
WHERE status = 'Present';
SELECT department,
COUNT(*) AS total_employees
FROM employees
GROUP BY department;
SELECT department,
AVG(salary) AS avg_salary
FROM employees
GROUP BY department;
SELECT e.emp_name,
e.department,
a.attendance_date,
a.status
FROM employees e
INNER JOIN attendance a
ON e.emp_id = a.emp_id;
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);
SELECT status,
COUNT(*) AS total
FROM attendance
GROUP BY status;
SELECT emp_id,
COUNT(*) AS late_count
FROM attendance
WHERE status='Late'
GROUP BY emp_id
HAVING COUNT(*) > 1;
SELECT emp_name,
department,
salary,
RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employees;
SELECT *
FROM employees
WHERE joining_date > '2021-12-31';