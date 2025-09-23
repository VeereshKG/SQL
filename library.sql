CREATE TABLE Library (
    LibraryID INT,
    LibraryName VARCHAR(50),
    Location VARCHAR(50),
    Contact BIGINT,
    NoOfBooks INT,
    NoOfMembers INT,
    Type VARCHAR(20),
    OpenHours VARCHAR(20),
    EstablishedYear INT,
    HeadLibrarian VARCHAR(50)
);

select* from library;
desc  library;

ALTER TABLE Library DROP COLUMN HeadLibrarian;
ALTER TABLE Library DROP COLUMN type;

ALTER TABLE Library ADD DigitalAccess VARCHAR(10);
ALTER TABLE Library ADD NoOfStaff INT;

ALTER TABLE Library RENAME COLUMN LibraryID TO LibID;
ALTER TABLE Library RENAME COLUMN LibraryName TO LibName;
ALTER TABLE Library RENAME COLUMN NoOfStaff TO StaffCount;
ALTER TABLE Library RENAME COLUMN EstablishedYear TO YearFounded;
ALTER TABLE Library RENAME COLUMN contact TO ContactInfo;

ALTER TABLE Library MODIFY COLUMN NoOfBooks BIGINT;
ALTER TABLE Library MODIFY COLUMN NoOfMembers BIGINT;
ALTER TABLE Library MODIFY COLUMN YearFounded BIGINT;
ALTER TABLE Library MODIFY COLUMN Location VARCHAR(100);

INSERT INTO Library VALUES (101, 'State Central Library', 'Bangalore', 9846012345, 300000, 15000, '10', 1915, 'Yes', 120);
INSERT INTO Library VALUES (102, 'City Central Library', 'Mysore', 9846023456, 150000, 10000, '12', 1920, 'Yes', 80);
INSERT INTO Library VALUES (103, 'Mangalore City Library', 'Mangalore', 9846034567, 120000, 8000, '9', 1950, 'No', 65);
INSERT INTO Library VALUES (104, 'Kuvempu Library', 'Shimoga', 9846045678, 95000, 7000, '8', 1965, 'Yes', 55);
INSERT INTO Library VALUES (105, 'Tumkur District Library', 'Tumkur', 9846056789, 80000, 6000, '10', 1975, 'No', 50);
INSERT INTO Library VALUES (106, 'Davangere Public Library', 'Davangere', 9846067890, 70000, 5500, '11', 1985, 'Yes', 45);
INSERT INTO Library VALUES (107, 'Udupi Carnegie Library', 'Udupi', 9846078901, 65000, 5200, '7', 1921, 'No', 40);
INSERT INTO Library VALUES (108, 'Gulbarga Central Library', 'Kalaburagi', 9846089012, 90000, 6500, '5', 1940, 'Yes', 60);
INSERT INTO Library VALUES (109, 'Raichur City Library', 'Raichur', 9846090123, 55000, 4000, '4', 1988, 'No', 35);
INSERT INTO Library VALUES (110, 'Ballari District Library', 'Ballari', 9846101234, 60000, 4200, '9', 1972, 'Yes', 38);
INSERT INTO Library VALUES (111, 'Kolar Public Library', 'Kolar', 9846112345, 48000, 3900, '8', 1990, 'No', 30);
INSERT INTO Library VALUES (112, 'Hassan Knowledge Centre', 'Hassan', 9846123456, 52000, 4100, '10', 2000, 'Yes', 32);
INSERT INTO Library VALUES (113, 'Bidar District Library', 'Bidar', 9846134567, 47000, 3700, '6', 1982, 'No', 28);
INSERT INTO Library VALUES (114, 'Chitradurga City Library', 'Chitradurga', 9846145678, 45000, 3600, '5', 1995, 'Yes', 25);
INSERT INTO Library VALUES (115, 'Mandya Public Library', 'Mandya', 9846156789, 43000, 3500, '2', 2005, 'Yes', 24);
INSERT INTO Library VALUES (116, 'Shivamogga Smart Library', 'Shimoga', 9846167890, 50000, 4200, '8', 2010, 'Yes', 26);
INSERT INTO Library VALUES (117, 'Bellary Gandhi Library', 'Ballari', 9846178901, 40000, 3400, '4', 1935, 'No', 22);
INSERT INTO Library VALUES (118, 'Chikkamagaluru District Library', 'Chikkamagaluru', 9846189012, 42000, 3300, '7', 1987, 'Yes', 23);
INSERT INTO Library VALUES (119, 'Yadgir Public Library', 'Yadgir', 9846190123, 35000, 3000, '9', 2008, 'No', 18);
INSERT INTO Library VALUES (120, 'Ramanagara Knowledge Hub', 'Ramanagara', 9846201234, 38000, 3100, '8', 2012, 'Yes', 20);

select* from library;
-- AND
UPDATE Library SET NoOfBooks = 2000 WHERE NoOfMembers = 5500 AND StaffCount = 45;

-- OR
UPDATE Library SET StaffCount = 10 WHERE Location = 'Bangalore' OR Location = 'Mysore';

-- IN
UPDATE Library SET DigitalAccess = 'Yes' WHERE LibID IN (101, 102, 110, 112);

-- NOT IN
UPDATE Library SET OpenHours = '5' WHERE LibID NOT IN (105, 115, 120);

-- BETWEEN / NOT BETWEEN
UPDATE Library SET NoOfMembers =  500 WHERE YearFounded BETWEEN 1950 AND 2000;

UPDATE Library SET NoOfBooks = 5000 WHERE YearFounded NOT BETWEEN 1850 AND 1950;
select* from library;
-- AND
DELETE FROM Library WHERE NoOfMembers = 4200 AND DigitalAccess = 'yes';

-- OR
DELETE FROM Library WHERE Location = 'Raichur' OR Location = 'Yadgir';

-- IN
DELETE FROM Library WHERE LibID IN (107, 109);

-- NOT IN
DELETE FROM Library WHERE LibID NOT IN (101,105,119);

-- BETWEEN / NOT BETWEEN
DELETE FROM Library WHERE YearFounded BETWEEN 1800 AND 1850;
DELETE FROM Library WHERE YearFounded NOT BETWEEN 1900 AND 2000;

SELECT COUNT(*) AS TotalLibraries FROM Library;
SELECT AVG(NoOfBooks) AS AvgBooks FROM Library;
SELECT SUM(NoOfMembers) AS TotalMembers FROM Library;
SELECT MAX(StaffCount) AS MaxStaff FROM Library;
SELECT MIN(YearFounded) AS OldestLibrary FROM Library;

