 use XWORKZDB;
 
 CREATE TABLE District (
    DistrictID INT ,
    DistrictName VARCHAR(50),
    Population INT,
    AreaSqKm INT,
    ForestCoverPercentage DECIMAL(5,2),
    LiteracyRate DECIMAL(5,2),
    StateName VARCHAR(50),
    Headquarter VARCHAR(50),
    PinCode VARCHAR(10),
    NotablePlaces VARCHAR(100)
    
);
 
 SELECT* FROM  District;
 
ALTER TABLE District RENAME  COLUMN Notableplaces to FamousPlaces; 

 INSERT INTO District values(1, 'Bangalore Urban', 12000000, 2190, 15.5, 89.0, 'Karnataka', 'Bangalore City', '560001', 'Lalbagh, Cubbon Park');
 INSERT INTO District values(2, 'Mysore', 3500000, 6854, 28.7, 83.5, 'Karnataka', 'Mysore City', '570001', 'Mysore Palace, Chamundi Hills');
 INSERT INTO District values(3, 'Chikmagalur', 1150000, 7201, 60.5, 79.0, 'Karnataka', 'Chikmagalur City', '577101', 'Coffee Plantations, Mullayanagiri');
 INSERT INTO District values(4, 'Kodagu', 554000, 4102, 64.0, 82.0, 'Karnataka', 'Madikeri', '571201', 'Abbey Falls, Dubare');
 INSERT INTO District values(5, 'Udupi', 1170000, 3582, 35.2, 86.0, 'Karnataka', 'Udupi', '576101', 'Krishna Temple, Malpe Beach');
 INSERT INTO District values(6, 'Dakshina Kannada', 2080000, 4861, 42.0, 88.6, 'Karnataka', 'Mangalore', '575001', 'Panambur Beach, St. Aloysius Chapel');
 INSERT INTO District values(7, 'Belagavi', 4800000, 13415, 32.0, 78.0, 'Karnataka', 'Belagavi City', '590001', 'Gokak Falls, Belgaum Fort');
 INSERT INTO District values(8, 'Hubli-Dharwad', 2100000, 4260, 22.0, 80.5, 'Karnataka', 'Dharwad', '580001', 'Nrupatunga Betta, Unkal Lake');
 INSERT INTO District values(9, 'Bellary', 2500000, 8447, 19.5, 77.0, 'Karnataka', 'Ballari', '583101', 'Hampi, Tungabhadra Dam');
 INSERT INTO District values(10, 'Raichur', 2000000, 6839, 17.0, 70.0, 'Karnataka', 'Raichur', '584101', 'Raichur Fort, Ek Minar ki Masjid');
 INSERT INTO District values(11, 'Bidar', 1700000, 5448, 21.0, 75.0, 'Karnataka', 'Bidar', '585401', 'Bidar Fort, Gurudwara Nanak Jhira Sahib');
 INSERT INTO District values(12, 'Gulbarga', 2600000, 10951, 20.5, 72.0, 'Karnataka', 'Kalaburagi', '585101', 'Sharana Basaveshwara Temple');
 INSERT INTO District values(13, 'Koppal', 1400000, 5557, 18.0, 73.0, 'Karnataka', 'Koppal', '583231', 'Anegundi, Mahadeva Temple');
 INSERT INTO District values(14, 'Bagalkot', 1900000, 6593, 23.0, 75.5, 'Karnataka', 'Bagalkot', '587101', 'Badami Caves, Pattadakal');
 INSERT INTO District values(15, 'Davangere', 2100000, 5924, 24.0, 76.0, 'Karnataka', 'Davangere', '577001', 'Kundwada Lake');
 INSERT INTO District values(16, 'Shimoga', 1800000, 8477, 52.0, 81.0, 'Karnataka', 'Shivamogga', '577201', 'Jog Falls, Agumbe');
 INSERT INTO District values(17, 'Tumkur', 2700000, 10597, 27.0, 77.5, 'Karnataka', 'Tumakuru', '572101', 'Devarayanadurga, Siddaganga Mutt');
 INSERT INTO District values(18, 'Hassan', 2100000, 6826, 45.0, 80.0, 'Karnataka', 'Hassan', '573201', 'Belur, Halebidu, Shravanabelagola');
 INSERT INTO District values(19, 'Mandya', 1800000, 4961, 25.5, 76.5, 'Karnataka', 'Mandya', '571401', 'KRS Dam, Brindavan Gardens');
 INSERT INTO District values(20, 'Kolar', 1500000, 3969, 20.0, 74.5, 'Karnataka', 'Kolar', '563101', 'Kolar Gold Fields, Someshwara Temple');


-- WHERE
SELECT * FROM District WHERE Population > 500000;
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate < 75;
SELECT DistrictName, ForestCoverPercentage FROM District WHERE ForestCoverPercentage > 50;
SELECT DistrictName, AreaSqKm FROM District WHERE AreaSqKm > 10000;
SELECT DistrictName, StateName FROM District WHERE StateName = 'Karnataka';

 -- AND
 
 SELECT DistrictName, Population, LiteracyRate FROM District WHERE Population > 2000000 AND LiteracyRate > 80;
SELECT DistrictName, AreaSqKm, ForestCoverPercentage FROM District WHERE AreaSqKm > 6000 AND ForestCoverPercentage > 30;
SELECT DistrictName, Population, LiteracyRate FROM District WHERE Population < 2000000 AND LiteracyRate < 75;
SELECT DistrictName, Population, AreaSqKm FROM District WHERE Population > 3000000 AND AreaSqKm < 7000;
SELECT DistrictName, ForestCoverPercentage, LiteracyRate FROM District WHERE ForestCoverPercentage < 20 AND LiteracyRate > 75;

-- OR
SELECT * FROM District WHERE DistrictName = 'Mysore' OR DistrictName = 'Bangalore Urban';
SELECT DistrictName, Population, LiteracyRate FROM District WHERE Population > 5000000 OR LiteracyRate < 75;
SELECT DistrictName, AreaSqKm, ForestCoverPercentage FROM District WHERE AreaSqKm < 4000 OR ForestCoverPercentage > 50;
SELECT DistrictName, Population, AreaSqKm FROM District WHERE Population > 3000000 OR AreaSqKm < 5000;
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate < 70 OR LiteracyRate > 85;

-- IN 
SELECT * FROM District WHERE DistrictID IN (1,5,10,15);
SELECT * FROM District WHERE DistrictName IN ('Mysore','Kodagu','Udupi');
SELECT DistrictName, Population FROM District WHERE Population IN (12000000, 3500000, 1150000);
SELECT DistrictName, AreaSqKm FROM District WHERE AreaSqKm IN (2190, 6854, 7201);
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate IN (70.0, 74.5, 89.0);
-- NOTIN
SELECT * FROM District WHERE DistrictID NOT IN (1,5,10,15);
SELECT * FROM District WHERE DistrictName NOT IN ('Mysore','Kodagu','Udupi');
SELECT DistrictName, Population FROM District WHERE Population NOT IN (12000000, 3500000, 1150000);
SELECT DistrictName, AreaSqKm FROM District WHERE AreaSqKm NOT IN (2190, 6854, 7201);
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate NOT IN (70.0, 74.5, 89.0);
-- BETWEEN
SELECT * FROM District WHERE Population BETWEEN 1000000 AND 3000000;
SELECT DistrictName, AreaSqKm FROM District WHERE AreaSqKm BETWEEN 4000 AND 7000;
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate BETWEEN 75 AND 85;
SELECT DistrictName, ForestCoverPercentage FROM District WHERE ForestCoverPercentage BETWEEN 20 AND 40;
SELECT DistrictName, DistrictID FROM District WHERE DistrictID BETWEEN 5 AND 15;

-- NOTBETWEEN
SELECT * FROM District WHERE Population NOT BETWEEN 1000000 AND 3000000;
SELECT DistrictName, AreaSqKm FROM District WHERE AreaSqKm NOT BETWEEN 4000 AND 7000;
SELECT DistrictName, LiteracyRate FROM District WHERE LiteracyRate NOT BETWEEN 75 AND 85;
SELECT DistrictName, ForestCoverPercentage FROM District WHERE ForestCoverPercentage NOT BETWEEN 20 AND 40;
SELECT DistrictName, DistrictID FROM District WHERE DistrictID NOT BETWEEN 5 AND 15;


CREATE TABLE Wildlife (
    SanctuaryID INT ,
    SanctuaryName VARCHAR(100),
    DistrictName VARCHAR(50),
    AreaSqKm INT,
    EstablishedYear INT,
    MajorSpecies VARCHAR(100),
    VisitorCount INT,
    EntryFee DECIMAL(6,2),
    OpenSeason VARCHAR(50),
    NearbyCity VARCHAR(50)
);

SELECT* FROM Wildlife;

INSERT INTO Wildlife VALUES (101, 'Bannerghatta National Park', 'Bangalore Urban', 260, 1974, 'Tiger, Elephant, Leopard', 120000, 80.00, 'All Year', 'Bangalore');
INSERT INTO Wildlife VALUES (102, 'Bandipur Tiger Reserve', 'Mysore', 874, 1973, 'Tiger, Deer, Peacock', 180000, 100.00, 'Oct-May', 'Mysore');
INSERT INTO Wildlife VALUES (103, 'Nagarhole National Park', 'Kodagu', 643, 1988, 'Elephant, Tiger, Gaur', 150000, 120.00, 'Oct-May', 'Madikeri');
INSERT INTO Wildlife VALUES (104, 'Bhadra Wildlife Sanctuary', 'Chikmagalur', 492, 1974, 'Tiger, Leopard, Bison', 90000, 75.00, 'Oct-Mar', 'Chikmagalur');
INSERT INTO Wildlife VALUES (105, 'Dandeli Wildlife Sanctuary', 'Uttara Kannada', 866, 1956, 'Black Panther, Crocodile, Hornbill', 80000, 60.00, 'Oct-May', 'Dandeli');
INSERT INTO Wildlife VALUES (106, 'Kudremukh National Park', 'Chikmagalur', 600, 1987, 'Lion-tailed Macaque, Tiger', 70000, 50.00, 'Oct-May', 'Kalasa');
INSERT INTO Wildlife VALUES (107, 'Sharavathi Valley Wildlife Sanctuary', 'Shimoga', 431, 1972, 'Lion-tailed Macaque, Otter', 60000, 40.00, 'Nov-Apr', 'Sagar');
INSERT INTO Wildlife VALUES (108, 'Someshwara Wildlife Sanctuary', 'Udupi', 314, 1974, 'Elephant, Deer, Leopard', 55000, 30.00, 'Oct-May', 'Hebri');
INSERT INTO Wildlife VALUES (109, 'Pushpagiri Wildlife Sanctuary', 'Kodagu', 102, 1987, 'Hornbill, Macaque, Barking Deer', 40000, 25.00, 'Nov-Apr', 'Madikeri');
INSERT INTO Wildlife VALUES (110, 'Mookambika Wildlife Sanctuary', 'Udupi', 370, 1974, 'Tiger, Panther, Sloth Bear', 35000, 20.00, 'Oct-May', 'Kollur');
INSERT INTO Wildlife VALUES (111, 'Cauvery Wildlife Sanctuary', 'Mandya', 510, 1987, 'Mahseer Fish, Otter, Crocodile', 45000, 30.00, 'Nov-Apr', 'Mandya');
INSERT INTO Wildlife VALUES (112, 'BRT Wildlife Sanctuary', 'Chamarajanagar', 540, 1974, 'Tiger, Elephant, Gaur', 50000, 35.00, 'Oct-May', 'Chamarajanagar');
INSERT INTO Wildlife VALUES (113, 'Ranganathittu Bird Sanctuary', 'Mandya', 67, 1940, 'Painted Stork, Pelican', 90000, 25.00, 'Nov-Jun', 'Srirangapatna');
INSERT INTO Wildlife VALUES (114, 'Jayamangali Blackbuck Reserve', 'Tumkur', 798, 2007, 'Blackbuck, Wolf, Fox', 20000, 15.00, 'All Year', 'Madhugiri');
INSERT INTO Wildlife VALUES (115, 'Anshi National Park', 'Uttara Kannada', 339, 1987, 'Black Panther, Malabar Civet', 25000, 20.00, 'Oct-May', 'Karwar');
INSERT INTO Wildlife VALUES (116, 'Adichunchanagiri Peacock Sanctuary', 'Mandya', 88, 1981, 'Peacock, Jungle Fowl', 15000, 10.00, 'All Year', 'Nagamangala');
INSERT INTO Wildlife VALUES (117, 'Gudavi Bird Sanctuary', 'Shimoga', 74, 1986, 'Herons, Egrets, Darters', 18000, 10.00, 'Jun-Dec', 'Soraba');
INSERT INTO Wildlife VALUES (118, 'Melkote Wildlife Sanctuary', 'Mandya', 45, 1974, 'Wolf, Leopard, Sloth Bear', 12000, 15.00, 'All Year', 'Melkote');
INSERT INTO Wildlife VALUES (119, 'Arabithittu Wildlife Sanctuary', 'Mysore', 14, 1985, 'Deer, Leopard, Peacock', 10000, 5.00, 'All Year', 'Mysore');
INSERT INTO Wildlife VALUES (120, 'Bankapura Peacock Sanctuary', 'Haveri', 139, 2006, 'Peacock, Partridge', 8000, 5.00, 'All Year', 'Haveri');

-- where
SELECT * FROM Wildlife WHERE AreaSqKm > 500;
SELECT SanctuaryName, VisitorCount FROM Wildlife WHERE VisitorCount < 50000;
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee > 50.00;
SELECT SanctuaryName, EstablishedYear FROM Wildlife WHERE EstablishedYear < 1980;
SELECT SanctuaryName, NearbyCity FROM Wildlife WHERE NearbyCity = 'Bangalore';

-- and
SELECT SanctuaryName, AreaSqKm, VisitorCount 
FROM Wildlife 
WHERE AreaSqKm > 500 AND VisitorCount > 50000;

SELECT SanctuaryName, EntryFee, VisitorCount 
FROM Wildlife 
WHERE EntryFee > 50.00 AND VisitorCount < 100000;

SELECT SanctuaryName, AreaSqKm, EstablishedYear 
FROM Wildlife 
WHERE AreaSqKm < 400 AND EstablishedYear > 1980;

SELECT SanctuaryName, AreaSqKm, EntryFee 
FROM Wildlife 
WHERE AreaSqKm > 300 AND EntryFee < 50.00;

SELECT SanctuaryName, AreaSqKm, VisitorCount 
FROM Wildlife 
WHERE VisitorCount > 100000 AND AreaSqKm > 600;

-- OR
SELECT * FROM Wildlife WHERE SanctuaryName = 'Bandipur Tiger Reserve' OR SanctuaryName = 'Nagarhole National Park';
SELECT SanctuaryName, AreaSqKm FROM Wildlife WHERE AreaSqKm > 800 OR VisitorCount > 150000;
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee < 20.00 OR EntryFee > 100.00;
SELECT SanctuaryName, EstablishedYear FROM Wildlife WHERE EstablishedYear < 1975 OR EstablishedYear > 2000;
SELECT SanctuaryName, NearbyCity FROM Wildlife WHERE NearbyCity = 'Mysore' OR NearbyCity = 'Madikeri';
-- in
SELECT * FROM Wildlife WHERE SanctuaryID IN (101, 105, 110);
SELECT SanctuaryName, NearbyCity FROM Wildlife WHERE NearbyCity IN ('Bangalore', 'Mysore', 'Madikeri');
SELECT SanctuaryName, MajorSpecies FROM Wildlife WHERE MajorSpecies IN ('Tiger, Elephant, Leopard', 'Black Panther, Crocodile, Hornbill');
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee IN (20.00, 50.00, 100.00);
SELECT SanctuaryName, AreaSqKm FROM Wildlife WHERE AreaSqKm IN (260, 492, 874);
-- notin
SELECT * FROM Wildlife WHERE SanctuaryID NOT IN (101, 105, 110);
SELECT SanctuaryName, NearbyCity FROM Wildlife WHERE NearbyCity NOT IN ('Bangalore', 'Mysore', 'Madikeri');
SELECT SanctuaryName, MajorSpecies FROM Wildlife WHERE MajorSpecies NOT IN ('Tiger, Elephant, Leopard', 'Black Panther, Crocodile, Hornbill');
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee NOT IN (20.00, 50.00, 100.00);
SELECT SanctuaryName, AreaSqKm FROM Wildlife WHERE AreaSqKm NOT IN (260, 492, 874);
 -- between
 
 SELECT * FROM Wildlife WHERE AreaSqKm BETWEEN 300 AND 600;
SELECT SanctuaryName, VisitorCount FROM Wildlife WHERE VisitorCount BETWEEN 20000 AND 100000;
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee BETWEEN 10.00 AND 50.00;
SELECT SanctuaryName, EstablishedYear FROM Wildlife WHERE EstablishedYear BETWEEN 1970 AND 1990;
SELECT SanctuaryName, SanctuaryID FROM Wildlife WHERE SanctuaryID BETWEEN 105 AND 115;

-- notbetween
SELECT * FROM Wildlife WHERE AreaSqKm NOT BETWEEN 300 AND 600;
SELECT SanctuaryName, VisitorCount FROM Wildlife WHERE VisitorCount NOT BETWEEN 20000 AND 100000;
SELECT SanctuaryName, EntryFee FROM Wildlife WHERE EntryFee NOT BETWEEN 10.00 AND 50.00;
SELECT SanctuaryName, EstablishedYear FROM Wildlife WHERE EstablishedYear NOT BETWEEN 1970 AND 1990;
SELECT SanctuaryName, SanctuaryID FROM Wildlife WHERE SanctuaryID NOT BETWEEN 105 AND 115;

