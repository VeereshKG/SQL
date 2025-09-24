CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL unique,
    Age INT, constraint chk_age check (Age >= 18),
    Email VARCHAR(100) UNIQUE,
    Course VARCHAR(50) NOT NULL
);
select* from student;
desc  student;

INSERT INTO Student VALUES (1, 'Ravi Kumar', 20, 'ravi.k@example.com', 'Computer Science');
INSERT INTO Student VALUES (2, 'Anita Rao', 22, 'anita.r@example.com', 'Electronics');
INSERT INTO Student VALUES (3, 'Suresh Naik', 19, 'suresh.n@example.com', 'Mechanical');
INSERT INTO Student VALUES (4, 'Meena Patil', 21, 'meena.p@example.com', 'Civil');
INSERT INTO Student VALUES (5, 'Rahul Shetty', 23, 'rahul.s@example.com', 'IT');
INSERT INTO Student VALUES (6, 'Pooja Gowda', 20, 'pooja.g@example.com', 'Biotech');
INSERT INTO Student VALUES (7, 'Vinay Hegde', 24, 'vinay.h@example.com', 'Computer Science');
INSERT INTO Student VALUES (8, 'Divya Reddy', 19, 'divya.r@example.com', 'Electronics');
INSERT INTO Student VALUES (9, 'Manoj Kulkarni', 22, 'manoj.k@example.com', 'Civil');
INSERT INTO Student VALUES (10, 'Kavya Desai', 21, 'kavya.d@example.com', 'IT');

Alter table Student modify column Email varchar(100) not null;

 alter table Student drop constraint chk_age;
