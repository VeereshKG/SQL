CREATE TABLE University (
    UnivID INT,
    UnivName VARCHAR(50),
    Location VARCHAR(50),
    Contact BIGINT,
    NoOfDepartments INT,
    NoOfStudents INT,
    Type VARCHAR(20),
    Ranking INT,
    EstablishedYear INT,
    Chancellor VARCHAR(50)
);
select* from university;
desc  university;

ALTER TABLE University ADD HostelCapacity INT;
ALTER TABLE University ADD Accreditation VARCHAR(30);

ALTER TABLE University DROP COLUMN type;
ALTER TABLE University DROP COLUMN accreditation;

ALTER TABLE University RENAME COLUMN UnivID TO UniversityID;
ALTER TABLE University RENAME COLUMN UnivName TO UniversityName;
ALTER TABLE University RENAME COLUMN contact TO contactInfo;
ALTER TABLE University RENAME COLUMN EstablishedYear TO YearEstablished;
ALTER TABLE University RENAME COLUMN chancellor TO ChancellorName;

ALTER TABLE University MODIFY COLUMN universityId bigint;
ALTER TABLE University MODIFY COLUMN Location VARCHAR(60);
ALTER TABLE University MODIFY COLUMN NoOfDepartments bigint;
ALTER TABLE University MODIFY COLUMN NoOfStudents BIGINT;

INSERT INTO University VALUES (1, 'Bangalore University', 'Bangalore', 9845012345, 50, 150000, 12, 1964, 'Dr. Jayakar Shetty', 5000);
INSERT INTO University VALUES (2, 'University of Mysore', 'Mysore', 9845023456, 45, 120000, 10, 1916, 'Prof. G. Hemantha Kumar', 4000);
INSERT INTO University VALUES (3, 'Visvesvaraya Technological University', 'Belagavi', 9845034567, 60, 180000, 8, 1998, 'Dr. Karisiddappa', 6000);
INSERT INTO University VALUES (4, 'Karnatak University', 'Dharwad', 9845045678, 40, 90000, 15, 1949, 'Dr. Pramod Gai', 3500);
INSERT INTO University VALUES (5, 'Mangalore University', 'Mangalore', 9845056789, 35, 75000, 18, 1980, 'Prof. P. Subrahmanya Yadapadithaya', 3000);
INSERT INTO University VALUES (6, 'Gulbarga University', 'Kalaburagi', 9845067890, 30, 70000, 20, 1980, 'Prof. Dayanand Agsar', 2800);
INSERT INTO University VALUES (7, 'Kuvempu University', 'Shimoga', 9845078901, 28, 65000, 22, 1987, 'Prof. B. P. Veerabhadrappa', 2500);
INSERT INTO University VALUES (8, 'Tumkur University', 'Tumkur', 9845089012, 25, 50000, 25, 2004, 'Prof. Y. S. Siddegowda', 2000);
INSERT INTO University VALUES (9, 'Davangere University', 'Davangere', 9845090123, 20, 45000, 28, 2009, 'Prof. S. S. Mahadeva', 1800);
INSERT INTO University VALUES (10, 'Rani Channamma University', 'Belagavi', 9845101234, 22, 40000, 30, 2010, 'Prof. Shivanand B. Hosamani', 1600);
INSERT INTO University VALUES (11, 'Raichur University', 'Raichur', 9845112345, 18, 30000, 35, 2019, 'Prof. M. Hanumanthappa', 1200);
INSERT INTO University VALUES (12, 'Vijayanagara Sri Krishnadevaraya University', 'Ballari', 9845123456, 24, 38000, 32, 2010, 'Prof. K. Rathnakar', 1400);
INSERT INTO University VALUES (13, 'Bangalore City University', 'Bangalore', 9845134567, 30, 70000, 14, 2017, 'Prof. Lingaraja Gandhi', 2800);
INSERT INTO University VALUES (14, 'Bangalore North University', 'Kolar', 9845145678, 27, 55000, 21, 2017, 'Prof. Niranjan Vanalli', 2200);
INSERT INTO University VALUES (15, 'Sri Siddhartha Academy of Higher Education', 'Tumkur', 9845156789, 15, 25000, 40, 2008, 'Dr. G. Parameshwara', 1000);
INSERT INTO University VALUES (16, 'CMR University', 'Bangalore', 9845167890, 20, 35000, 38, 2013, 'Dr. Sabitha Ramamurthy', 1500);
INSERT INTO University VALUES (17, 'Jain University', 'Bangalore', 9845178901, 22, 45000, 16, 1990, 'Dr. Chenraj Roychand', 1800);
INSERT INTO University VALUES (18, 'Christ University', 'Bangalore', 9845189012, 35, 60000, 6, 1969, 'Fr. Paul Achandy', 2500);
INSERT INTO University VALUES (19, 'Reva University', 'Bangalore', 9845190123, 18, 32000, 29, 2012, 'Dr. P. Shyama Raju', 1300);
INSERT INTO University VALUES (20, 'Alliance University', 'Bangalore', 9845201234, 20, 37000, 26, 2010, 'Dr. Anubha Singh', 1400);
select* from university;

-- AND
UPDATE University SET NoOfStudents = 2000 WHERE NoOfDepartments = 60 AND HostelCapacity = 6000;

-- OR
UPDATE University SET Ranking = 2 WHERE Location = 'Bangalore' OR Location = 'Mysore';

-- IN
UPDATE University SET ChancellorName = 'Dr. raju Chancellor' WHERE UniversityId IN (1, 3, 5, 7);

-- NOT IN
UPDATE University SET HostelCapacity =  500 WHERE UniversityId NOT IN (2, 4, 6);

-- BETWEEN / NOT BETWEEN
UPDATE University SET NoOfDepartments = 3 WHERE YearEstablished BETWEEN 1950 AND 2000;

UPDATE University SET NoOfStudents =  1000 WHERE YearEstablished NOT BETWEEN 1900 AND 1970;

select* from university;
-- AND
DELETE FROM University WHERE NoOfStudents = 60000 AND Ranking = 6;
select* from University WHERE NoOfStudents = 60000 AND Ranking = 6;
-- OR
DELETE FROM University WHERE Location = 'Raichur' OR Location = 'Ballari';

-- IN
DELETE FROM University WHERE UniversityId IN (15, 18, 20);

-- NOT IN
DELETE FROM University WHERE UniversityId NOT IN (1, 2, 3, 4, 5);

-- BETWEEN / NOT BETWEEN
DELETE FROM University WHERE YearEstablished BETWEEN 1800 AND 1900;
DELETE FROM University WHERE YearEstablished NOT BETWEEN 1950 AND 2000;
-- agg
SELECT COUNT(*) AS TotalUniversities FROM University;
SELECT AVG(NoOfStudents) AS AvgStudents FROM University;
SELECT SUM(NoOfDepartments) AS TotalDepartments FROM University;
SELECT MAX(HostelCapacity) AS MaxHostel FROM University;
SELECT MIN(YearEstablished) AS OldestUniversity FROM University;
