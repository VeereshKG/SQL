CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    Duration INT constraint chk_dura CHECK (Duration > 0),
    Fees DECIMAL(10,2) NOT NULL,
    Instructor VARCHAR(50) UNIQUE);

select* from Course;
desc Course;

Alter table course modify column Instructor VARCHAR(50) not null;

INSERT INTO Course VALUES (101, 'Computer Science', 4, 150000.00, 'Dr. Rao');
INSERT INTO Course VALUES (102, 'Electronics', 4, 140000.00, 'Dr. Shetty');
INSERT INTO Course VALUES (103, 'Mechanical', 4, 130000.00, 'Dr. Naik');
INSERT INTO Course VALUES (104, 'Civil', 4, 120000.00, 'Dr. Patil');
INSERT INTO Course VALUES (105, 'IT', 4, 125000.00, 'Dr. Reddy');
INSERT INTO Course VALUES (106, 'Biotech', 3, 135000.00, 'Dr. Gowda');
INSERT INTO Course VALUES (107, 'AI & ML', 2, 160000.00, 'Dr. Kumar');
INSERT INTO Course VALUES (108, 'Data Science', 2, 170000.00, 'Dr. Hegde');
INSERT INTO Course VALUES (109, 'Cyber Security', 2, 165000.00, 'Dr. Kulkarni');
INSERT INTO Course VALUES (110, 'Robotics', 3, 155000.00, 'Dr. Desai');

ALTER TABLE Course DROP CONSTRAINT  chk_dura;