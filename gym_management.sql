-- CREATE DATABASE
CREATE DATABASE gym_management; 
USE gym_management;
-- TABLE CREATION 
CREATE TABLE Trainers ( trainer_id INT PRIMARY KEY AUTO_INCREMENT, trainer_name VARCHAR(50), specialization VARCHAR(50) );
CREATE TABLE Members ( member_id INT PRIMARY KEY AUTO_INCREMENT, member_name VARCHAR(50), age INT, gender VARCHAR(10), join_date DATE, trainer_id INT, FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id) );
CREATE TABLE MembershipPlans ( plan_id INT PRIMARY KEY AUTO_INCREMENT, plan_name VARCHAR(30), duration_months INT, fee DECIMAL(10,2) );
CREATE TABLE MemberPlans ( member_plan_id INT PRIMARY KEY AUTO_INCREMENT, member_id INT, plan_id INT, start_date DATE, end_date DATE, FOREIGN KEY (member_id) REFERENCES Members(member_id), FOREIGN KEY (plan_id) REFERENCES MembershipPlans(plan_id) );
CREATE TABLE Attendance ( attendance_id INT PRIMARY KEY AUTO_INCREMENT, member_id INT, attendance_date DATE, status VARCHAR(20), FOREIGN KEY (member_id) REFERENCES Members(member_id) );
CREATE TABLE Payments ( payment_id INT PRIMARY KEY AUTO_INCREMENT, member_id INT, amount DECIMAL(10,2), payment_date DATE, payment_method VARCHAR(20), FOREIGN KEY (member_id) REFERENCES Members(member_id) );
CREATE TABLE WorkoutSessions ( session_id INT PRIMARY KEY AUTO_INCREMENT, member_id INT, trainer_id INT, session_date DATE, duration_minutes INT, FOREIGN KEY (member_id) REFERENCES Members(member_id), FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id) );
-- DISPLAY QUERIES 
SELECT * FROM Members; 
SELECT * FROM Trainers; 
SELECT * FROM MembershipPlans;
SELECT * FROM Payments; 
SELECT * FROM Attendance; 
SELECT * FROM WorkoutSessions;
-- Basic Queries
-- Display member names and ages
SELECT member_name, age FROM Members;
-- Display trainer names and specialization
SELECT trainer_name, specialization FROM Trainers;
-- Display plan names and fees
SELECT plan_name, fee FROM MembershipPlans;
-- WHERE Queries
-- Members older than 25
SELECT * FROM Members WHERE age > 25;
-- Female members
SELECT * FROM Members WHERE gender = 'Female';
-- Payments above 5000
SELECT * FROM Payments WHERE amount > 5000;
-- ORDER BY Queries
-- Members ordered by age
SELECT * FROM Members ORDER BY age ASC;
-- Aggregate Functions
-- Total members
SELECT COUNT(*) AS total_members FROM Members;
-- Maximum age
SELECT MAX(age) AS oldest_member FROM Members;
-- Total revenue
SELECT SUM(amount) AS total_revenue FROM Payments;
-- GROUP BY Queries
-- Members by gender
SELECT gender, COUNT(*) FROM Members GROUP BY gender;
-- JOIN Queries
-- Member with trainer
SELECT m.member_name, t.trainer_name FROM Members m JOIN Trainers t ON m.trainer_id = t.trainer_id;
-- Join multiple tables
SELECT m.member_name, t.trainer_name, p.plan_name FROM Members m JOIN Trainers t ON m.trainer_id = t.trainer_id JOIN MemberPlans mp ON m.member_id = mp.member_id JOIN MembershipPlans p ON mp.plan_id = p.plan_id;
-- Subqueries
-- Second highest payment
SELECT MAX(amount) AS second_highest FROM Payments WHERE amount < (SELECT MAX(amount) FROM Payments);
-- Members whose total payment is above the overall average payment
SELECT m.member_name, SUM(p.amount) AS total_paid FROM Members m JOIN Payments p ON m.member_id = p.member_id GROUP BY m.member_name HAVING SUM(p.amount) > ( SELECT AVG(amount) FROM Payments );

