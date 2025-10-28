-- Create the COMPANY database
-- CREATE DATABASE IF NOT EXISTS COMPANY;
-- USE COMPANY;

-- Create DEPARTMENT table
-- CREATE TABLE DEPARTMENT (
--     Dname VARCHAR(50) PRIMARY KEY,
--     Dnumber INT UNIQUE NOT NULL,
--     Mgr_ssn CHAR(9),
--     Mgr_start_date DATE
-- );

-- Create EMPLOYEE table
-- CREATE TABLE EMPLOYEE (
--     Fname VARCHAR(50) NOT NULL,
--     Minit CHAR(1),
--     Lname VARCHAR(50) NOT NULL,
--     Ssn CHAR(9) PRIMARY KEY,
--     Bdate DATE,
--     Address VARCHAR(100),
--     Sex CHAR(1),
--     Salary DECIMAL(10,2),
--     Super_ssn CHAR(9),
--     Dno INT,
--     FOREIGN KEY (Super_ssn) REFERENCES EMPLOYEE(Ssn),
--     FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
-- );

-- Create DEPT_LOCATIONS table
-- CREATE TABLE DEPT_LOCATIONS (
--     Dnumber INT,
--     Dlocation VARCHAR(50),
--     PRIMARY KEY (Dnumber, Dlocation),
--     FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber)
-- );

-- Create PROJECT table
-- CREATE TABLE PROJECT (
--     Pname VARCHAR(50) NOT NULL,
--     Pnumber INT PRIMARY KEY,
--     Plocation VARCHAR(50),
--     Dnum INT,
--     FOREIGN KEY (Dnum) REFERENCES DEPARTMENT(Dnumber)
-- );

-- Create WORKS_ON table
-- CREATE TABLE WORKS_ON (
--     Essn CHAR(9),
--     Pno INT,
--     Hours DECIMAL(5,2),
--     PRIMARY KEY (Essn, Pno),
--     FOREIGN KEY (Essn) REFERENCES EMPLOYEE(Ssn),
--     FOREIGN KEY (Pno) REFERENCES PROJECT(Pnumber)
-- );

-- Create DEPENDENT table
-- CREATE TABLE DEPENDENT (
--     Essn CHAR(9),
--     Dependent_name VARCHAR(50),
--     Sex CHAR(1),
--     Bdate DATE,
--     Relationship VARCHAR(20),
--     PRIMARY KEY (Essn, Dependent_name),
--     FOREIGN KEY (Essn) REFERENCES EMPLOYEE(Ssn)
-- );

-- INSERT INTO DEPARTMENT (Dname, Dnumber, Mgr_ssn, Mgr_start_date) VALUES
-- ('Headquarters', 1, '123456789', '2020-01-15'),
-- ('Administration', 4, '987654321', '2019-03-20'),
-- ('Research', 5, '333445555', '2021-06-10'),
-- ('Software', 6, '999887777', '2022-02-01'),
-- ('Hardware', 7, '453453453', '2020-11-30');

-- INSERT INTO EMPLOYEE (Fname, Minit, Lname, Ssn, Bdate, Address, Sex, Salary, Super_ssn, Dno) VALUES
-- ('Ahmed', 'R', 'Khan', '123456789', '1985-05-15', 'Gulshan, Karachi, Pakistan', 'M', 95000.00, NULL, 1),
-- ('Fatima', 'B', 'Ali', '333445555', '1988-12-08', 'Dhanmondi, Dhaka, Bangladesh', 'F', 88000.00, '123456789', 5),
-- ('Abdul', 'H', 'Rahman', '999887777', '1990-07-19', 'Clifton, Karachi, Pakistan', 'M', 82000.00, '333445555', 4),
-- ('Ayesha', 'S', 'Chowdhury', '987654321', '1987-06-20', 'Uttara, Dhaka, Bangladesh', 'F', 92000.00, NULL, 4),
-- ('Mohammad', 'K', 'Hussain', '666884444', '1992-09-15', 'Lahore Cantt, Pakistan', 'M', 78000.00, '333445555', 5),
-- ('Nusrat', 'J', 'Islam', '453453453', '1991-07-31', 'Banani, Dhaka, Bangladesh', 'F', 75000.00, '333445555', 5),
-- ('Imran', 'A', 'Malik', '888665555', '1986-03-29', 'Islamabad, Pakistan', 'M', 89000.00, '987654321', 1),
-- ('Sabrina', 'M', 'Haque', '555555555', '1984-11-10', 'Gulshan, Dhaka, Bangladesh', 'F', 105000.00, NULL, 1);

-- INSERT INTO DEPT_LOCATIONS (Dnumber, Dlocation) VALUES
-- (1, 'Karachi'),
-- (1, 'Dhaka'),
-- (4, 'Lahore'),
-- (5, 'Dhaka'),
-- (5, 'Chittagong'),
-- (6, 'Islamabad'),
-- (7, 'Sylhet');

-- INSERT INTO PROJECT (Pname, Pnumber, Plocation, Dnum) VALUES
-- ('FinTech Solution', 1, 'Karachi', 5),
-- ('E-Commerce Platform', 2, 'Dhaka', 5),
-- ('Healthcare App', 3, 'Lahore', 5),
-- ('Banking System', 10, 'Dhaka', 4),
-- ('Mobile Payment', 20, 'Islamabad', 1),
-- ('Education Portal', 30, 'Chittagong', 4),
-- ('Agriculture Tech', 40, 'Sylhet', 6),
-- ('Textile ERP', 50, 'Karachi', 7);

-- INSERT INTO WORKS_ON (Essn, Pno, Hours) VALUES
-- ('123456789', 1, 35.0),
-- ('123456789', 2, 8.0),
-- ('333445555', 2, 12.0),
-- ('333445555', 3, 15.0),
-- ('333445555', 10, 8.0),
-- ('333445555', 20, 12.0),
-- ('999887777', 30, 25.0),
-- ('999887777', 10, 15.0),
-- ('987654321', 30, 22.0),
-- ('987654321', 20, 18.0),
-- ('666884444', 3, 38.0),
-- ('453453453', 1, 25.0),
-- ('453453453', 2, 18.0),
-- ('888665555', 20, 30.0),
-- ('555555555', 1, 20.0),
-- ('555555555', 2, 12.0);

-- INSERT INTO DEPENDENT (Essn, Dependent_name, Sex, Bdate, Relationship) VALUES
-- ('333445555', 'Zara', 'F', '2015-04-05', 'Daughter'),
-- ('333445555', 'Rayyan', 'M', '2018-10-25', 'Son'),
-- ('333445555', 'Sania', 'F', '1990-05-03', 'Spouse'),
-- ('987654321', 'Arif', 'M', '1989-02-28', 'Spouse'),
-- ('123456789', 'Bilal', 'M', '2016-01-01', 'Son'),
-- ('123456789', 'Hania', 'F', '2019-12-31', 'Daughter'),
-- ('123456789', 'Sadia', 'F', '1988-05-05', 'Spouse'),
-- ('999887777', 'Usman', 'M', '2020-06-15', 'Son'),
-- ('453453453', 'Alishba', 'F', '2021-03-14', 'Daughter'),
-- ('666884444', 'Hamza', 'M', '2019-11-11', 'Son');

-- UPDATE DEPARTMENT SET Mgr_ssn = '123456789' WHERE Dnumber = 1;
-- UPDATE DEPARTMENT SET Mgr_ssn = '987654321' WHERE Dnumber = 4;
-- UPDATE DEPARTMENT SET Mgr_ssn = '333445555' WHERE Dnumber = 5;
-- UPDATE DEPARTMENT SET Mgr_ssn = '999887777' WHERE Dnumber = 6;
-- UPDATE DEPARTMENT SET Mgr_ssn = '453453453' WHERE Dnumber = 7;


-- QUERY 1: List all employees with their details
-- SELECT * FROM EMPLOYEE;

-- QUERY 2: Show only names and salaries of all employees
-- SELECT Fname, Lname, Salary FROM EMPLOYEE;

-- QUERY 3: Find all employees working in department number 5
-- SELECT Fname, Lname, Dno FROM EMPLOYEE WHERE Dno = 5;

-- QUERY 4: Show employees with their department names
-- SELECT E.Fname, E.Lname, D.Dname
-- FROM EMPLOYEE E
-- JOIN DEPARTMENT D ON E.Dno = D.Dnumber;

-- QUERY 5: Find all projects with their department names
-- SELECT P.Pname, P.Plocation, D.Dname
-- FROM PROJECT P
-- JOIN DEPARTMENT D ON P.Dnum = D.Dnumber;

-- QUERY 6: Show employees and their managers
-- SELECT E.Fname AS Employee_Name, E.Lname AS Employee_Lname,
--        M.Fname AS Manager_Name, M.Lname AS Manager_Lname
-- FROM EMPLOYEE E
-- LEFT JOIN EMPLOYEE M ON E.Super_ssn = M.Ssn;

-- QUERY 7: Count number of employees in each department
-- SELECT D.Dname, COUNT(E.Ssn) AS Employee_Count
-- FROM DEPARTMENT D
-- LEFT JOIN EMPLOYEE E ON D.Dnumber = E.Dno
-- GROUP BY D.Dname;

-- QUERY 8: Find average salary by department
-- SELECT D.Dname, ROUND(AVG(E.Salary), 2) AS Average_Salary
-- FROM DEPARTMENT D
-- JOIN EMPLOYEE E ON D.Dnumber = E.Dno
-- GROUP BY D.Dname;

-- QUERY 9: Find total hours worked on each project
-- SELECT P.Pname, SUM(W.Hours) AS Total_Hours
-- FROM PROJECT P
-- JOIN WORKS_ON W ON P.Pnumber = W.Pno
-- GROUP BY P.Pname;

-- QUERY 10: Find employees earning more than 80,000, sorted by salary (descending)
-- SELECT Fname, Lname, Salary
-- FROM EMPLOYEE
-- WHERE Salary > 80000
-- ORDER BY Salary DESC;

-- QUERY 11: Find projects located in Dhaka
-- SELECT Pname, Pnumber, Plocation
-- FROM PROJECT
-- WHERE Plocation = 'Dhaka';

-- QUERY 12: Find employees whose first name starts with 'A'
-- SELECT Fname, Lname
-- FROM EMPLOYEE
-- WHERE Fname LIKE 'A%';

-- QUERY 13: Find employees who earn more than average salary
-- SELECT Fname, Lname, Salary
-- FROM EMPLOYEE
-- WHERE Salary > (SELECT AVG(Salary) FROM EMPLOYEE);

-- QUERY 14: Find departments that have more than 2 employees
-- SELECT D.Dname, COUNT(E.Ssn) AS Employee_Count
-- FROM DEPARTMENT D
-- JOIN EMPLOYEE E ON D.Dnumber = E.Dno
-- GROUP BY D.Dname
-- HAVING COUNT(E.Ssn) > 2;

-- QUERY 15: Find employees who have dependents
-- SELECT DISTINCT E.Fname, E.Lname
-- FROM EMPLOYEE E
-- JOIN DEPENDENT D ON E.Ssn = D.Essn;

-- QUERY 16: Show employees, their departments, and projects they work on
-- SELECT E.Fname, E.Lname, D.Dname, P.Pname, W.Hours
-- FROM EMPLOYEE E
-- JOIN DEPARTMENT D ON E.Dno = D.Dnumber
-- JOIN WORKS_ON W ON E.Ssn = W.Essn
-- JOIN PROJECT P ON W.Pno = P.Pnumber
-- ORDER BY E.Lname, P.Pname;

-- QUERY 17: Find all department locations
-- SELECT D.Dname, L.Dlocation
-- FROM DEPARTMENT D
-- JOIN DEPT_LOCATIONS L ON D.Dnumber = L.Dnumber;

-- QUERY 18: Count dependents for each employee
-- SELECT E.Fname, E.Lname, COUNT(Dep.Essn) AS Number_of_Dependents
-- FROM EMPLOYEE E
-- LEFT JOIN DEPENDENT Dep ON E.Ssn = Dep.Essn
-- GROUP BY E.Fname, E.Lname;

-- QUERY 19: Give 10% raise to all employees in Research department (demonstration)
-- Display current salaries before update
-- SELECT Fname, Lname, Salary AS Current_Salary, 
--        ROUND(Salary * 1.10, 2) AS New_Salary
-- FROM EMPLOYEE 
-- WHERE Dno = (SELECT Dnumber FROM DEPARTMENT WHERE Dname = 'Research');

-- QUERY 20: Find employees working on multiple projects
-- SELECT E.Fname, E.Lname, COUNT(W.Pno) AS Number_of_Projects
-- FROM EMPLOYEE E
-- JOIN WORKS_ON W ON E.Ssn = W.Essn
-- GROUP BY E.Fname, E.Lname
-- HAVING COUNT(W.Pno) > 1;

select * from department; 
select * from dependent; 
select * from dept_locations; 
select * from employee;
select * from project; 
select * from works_on; 







