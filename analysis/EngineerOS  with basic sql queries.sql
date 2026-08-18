DROP DATABASE IF EXISTS EngineerOS;
CREATE DATABASE EngineerOS;

USE EngineerOS;
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    role VARCHAR(50)
);
CREATE TABLE Sprint (
    sprint_id INT PRIMARY KEY AUTO_INCREMENT,
    sprint_name VARCHAR(50),
    start_date DATE,
    end_date DATE
);
CREATE TABLE Task (
    task_id INT PRIMARY KEY AUTO_INCREMENT,
    task_name VARCHAR(100),
    employee_id INT,
    sprint_id INT,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (sprint_id) REFERENCES Sprint(sprint_id)
);
CREATE TABLE Bug (
    bug_id INT PRIMARY KEY AUTO_INCREMENT,
    bug_title VARCHAR(100),
    task_id INT,
    severity VARCHAR(20),
    status VARCHAR(20),
    FOREIGN KEY (task_id) REFERENCES Task(task_id)
);
SHOW TABLES;
INSERT INTO Employee(employee_name, department, role)
VALUES
('Rahul','Development','Backend Developer'),
('Priya','Development','Frontend Developer'),
('Arjun','Testing','QA Engineer'),
('Sneha','Development','Full Stack Developer'),
('Kiran','Testing','QA Analyst');
INSERT INTO Sprint(sprint_name, start_date, end_date)
VALUES
('Sprint 1','2026-01-01','2026-01-14'),
('Sprint 2','2026-01-15','2026-01-28'),
('Sprint 3','2026-02-01','2026-02-14');
INSERT INTO Task(task_name, employee_id, sprint_id, estimated_hours, actual_hours, status)
VALUES
('Login Module',1,1,8,10,'Completed'),
('Dashboard',2,1,12,10,'Completed'),
('Bug Fixing',3,2,5,8,'Completed'),
('API Development',1,2,15,18,'Completed'),
('Profile Page',4,2,10,9,'Completed'),
('Payment Module',2,3,20,25,'Completed'),
('Testing APIs',5,3,8,11,'Completed'),
('Report Generation',4,3,12,12,'Completed');
INSERT INTO Bug(bug_title, task_id, severity, status)
VALUES
('Login Error',1,'High','Closed'),
('Dashboard Crash',2,'Medium','Open'),
('API Timeout',4,'High','Closed'),
('Payment Failure',6,'Critical','Open'),
('UI Alignment',5,'Low','Closed'),
('Report Export Error',8,'Medium','Open');
SELECT * FROM Employee;
SELECT * FROM Sprint;
SELECT * FROM Task;
SELECT * FROM Bug;
SELECT task_name,
       estimated_hours,
       actual_hours
FROM Task
WHERE actual_hours > estimated_hours;
SELECT * FROM Employee;
SELECT * FROM Task;
SELECT task_name,
       estimated_hours,
       actual_hours
FROM Task
WHERE actual_hours > estimated_hours;
SELECT COUNT(*) AS completed_tasks
FROM Task
WHERE status='Completed';
SELECT E.employee_name,
       COUNT(T.task_id) AS total_tasks
FROM Employee E
JOIN Task T
ON E.employee_id=T.employee_id
GROUP BY E.employee_name;
SELECT E.employee_name,
       AVG(T.actual_hours) AS average_hours
FROM Employee E
JOIN Task T
ON E.employee_id=T.employee_id
GROUP BY E.employee_name;
SELECT severity,
       COUNT(*) AS total_bugs
FROM Bug
GROUP BY severity;
SELECT T.task_name,
       COUNT(B.bug_id) AS bug_count
FROM Task T
JOIN Bug B
ON T.task_id=B.task_id
GROUP BY T.task_name
ORDER BY bug_count DESC;
SELECT S.sprint_name,
       COUNT(T.task_id) AS total_tasks
FROM Sprint S
JOIN Task T
ON S.sprint_id=T.sprint_id
GROUP BY S.sprint_name;
SELECT E.employee_name,
       SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id=T.employee_id
GROUP BY E.employee_name
ORDER BY total_hours DESC;
SELECT *
FROM Bug
WHERE status='Open';
SELECT *
FROM Bug
WHERE severity='Critical';
SELECT task_name
FROM Task
WHERE actual_hours<=estimated_hours;
SELECT
E.employee_name,
COUNT(T.task_id) AS tasks_completed,
SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id=T.employee_id
GROUP BY E.employee_name;
SELECT
E.employee_name,
T.task_name,
S.sprint_name,
T.estimated_hours,
T.actual_hours,
B.bug_title,
B.severity
FROM Employee E
JOIN Task T
ON E.employee_id=T.employee_id
JOIN Sprint S
ON T.sprint_id=S.sprint_id
LEFT JOIN Bug B
ON T.task_id=B.task_id;
CREATE VIEW DelayedTasks AS
SELECT task_name,
       estimated_hours,
       actual_hours,
       actual_hours - estimated_hours AS delay_hours
FROM Task
WHERE actual_hours > estimated_hours;
SELECT * FROM DelayedTasks;
CREATE VIEW EmployeeProductivity AS
SELECT
    E.employee_name,
    COUNT(T.task_id) AS total_tasks,
    SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id = T.employee_id
GROUP BY E.employee_name;
SELECT * FROM EmployeeProductivity;
DELIMITER //

CREATE PROCEDURE GetTasksByEmployee(IN emp_id INT)
BEGIN
    SELECT *
    FROM Task
    WHERE employee_id = emp_id;
END //

DELIMITER ;
CALL GetTasksByEmployee(1);
DELIMITER //

CREATE PROCEDURE OpenBugList()
BEGIN
    SELECT *
    FROM Bug
    WHERE status='Open';
END //

DELIMITER ;
CALL OpenBugList();
DELIMITER //

CREATE TRIGGER CheckHours
BEFORE INSERT ON Task
FOR EACH ROW
BEGIN
    IF NEW.actual_hours < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Actual hours cannot be negative';
    END IF;
END //

DELIMITER ;
DELIMITER //

CREATE TRIGGER DefaultBugStatus
BEFORE INSERT ON Bug
FOR EACH ROW
BEGIN
    IF NEW.status IS NULL OR NEW.status = '' THEN
        SET NEW.status = 'Open';
    END IF;
END //

DELIMITER ;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
SHOW PROCEDURE STATUS
WHERE Db = 'EngineerOS';
SHOW TRIGGERS;
SELECT * FROM Employee;
SELECT * FROM Task;
SELECT * FROM Bug;
SELECT * FROM Sprint;