--
-- 数据库初始化脚本
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: django_migrations
CREATE TABLE "django_migrations" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "app" varchar(255) NOT NULL, "name" varchar(255) NOT NULL, "applied" datetime NOT NULL);
INSERT INTO django_migrations (id, app, name, applied) VALUES (1, 'EmployeeApp', '0001_initial', '2020-12-19 05:56:45.138527');

-- Table: EmployeeApp_departments
CREATE TABLE "EmployeeApp_departments" ("DepartmentId" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "DepartmentName" varchar(100) NOT NULL);
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (1, '信息技术部');
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (3, '自然资源部');
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (4, '物理科学部');
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (5, '食品科技部');
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (6, '体育教育部');
INSERT INTO EmployeeApp_departments (DepartmentId, DepartmentName) VALUES (9, '统计学部');

-- Table: EmployeeApp_employees
CREATE TABLE "EmployeeApp_employees" ("EmployeeId" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "EmployeeName" varchar(100) NOT NULL, "Department" varchar(100) NOT NULL, "DateOfJoining" date NOT NULL, "PhotoFileName" varchar(100) NOT NULL);
INSERT INTO EmployeeApp_employees (EmployeeId, EmployeeName, Department, DateOfJoining, PhotoFileName) VALUES (1, '张三', '信息技术部', '2017-05-02', 'user1.jpg');
INSERT INTO EmployeeApp_employees (EmployeeId, EmployeeName, Department, DateOfJoining, PhotoFileName) VALUES (4, '李四', '统计学部', '2020-12-08', 'user2.jpg');
INSERT INTO EmployeeApp_employees (EmployeeId, EmployeeName, Department, DateOfJoining, PhotoFileName) VALUES (6, '王五', '信息技术部', '2020-11-10', 'user3.jpg');
INSERT INTO EmployeeApp_employees (EmployeeId, EmployeeName, Department, DateOfJoining, PhotoFileName) VALUES (7, '赵六', '自然资源部', '2020-10-16', 'user4.jpg');
INSERT INTO EmployeeApp_employees (EmployeeId, EmployeeName, Department, DateOfJoining, PhotoFileName) VALUES (8, '钱七', '自然资源部', '2020-12-09', 'user5.jpg');

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
