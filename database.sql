-- =====================================================
-- GO WILD WILDLIFE PARK DATABASE SYSTEM
-- MySQLite Compatible
-- Unit 2: Creating Systems to Manage Information
-- =====================================================

-- =====================================================
-- PART 1: CREATE DATABASE AND TABLES
-- =====================================================

-- Create database (SQLite uses file-based, but for syntax compatibility)
-- .open gowild_wildlife.db

-- Drop tables if they exist (for clean re-runs)
DROP TABLE IF EXISTS Animal;
DROP TABLE IF EXISTS Species;
DROP TABLE IF EXISTS Diet;
DROP TABLE IF EXISTS Keeper;
DROP TABLE IF EXISTS Enclosure;
DROP TABLE IF EXISTS AnimalDiet;
DROP TABLE IF EXISTS AnimalKeeper;
DROP TABLE IF EXISTS AnimalEnclosure;

-- =====================================================
-- TABLE 1: SPECIES
-- Stores species information
-- =====================================================
CREATE TABLE Species (
    SpeciesID TEXT PRIMARY KEY,
    SpeciesType TEXT NOT NULL,
    SpeciesGroup TEXT NOT NULL,
    Lifestyle TEXT NOT NULL,
    ConservationStatus TEXT NOT NULL,
    CHECK (ConservationStatus IN ('Critically Endangered', 'Endangered', 'Threatened', 'Vulnerable', 'Least Concern'))
);

-- =====================================================
-- TABLE 2: DIET
-- Stores diet types and feeding frequency
-- =====================================================
CREATE TABLE Diet (
    DietID TEXT PRIMARY KEY,
    DietType TEXT NOT NULL CHECK (DietType IN ('Omnivore', 'Herbivore', 'Carnivore')),
    NumberOfFeedsPerDay INTEGER NOT NULL CHECK (NumberOfFeedsPerDay >= 1 AND NumberOfFeedsPerDay <= 10)
);

-- =====================================================
-- TABLE 3: KEEPER
-- Stores staff/keeper information
-- =====================================================
CREATE TABLE Keeper (
    KeeperID TEXT PRIMARY KEY,
    KeeperName TEXT NOT NULL,
    KeeperDOB DATE NOT NULL,
    KeeperRank TEXT NOT NULL CHECK (KeeperRank IN ('Junior', 'Standard', 'Senior')),
    CONSTRAINT chk_dob CHECK (KeeperDOB <= date('now', '-16 years'))
);

-- =====================================================
-- TABLE 4: ENCLOSURE
-- Stores enclosure information
-- =====================================================
CREATE TABLE Enclosure (
    EnclosureID TEXT PRIMARY KEY,
    EnclosureType TEXT NOT NULL,
    Location TEXT NOT NULL,
    CHECK (EnclosureType IN ('Moat', 'Field', 'Aquarium', 'Glass', 'Fence', 'Walled', 'Pen'))
);

-- =====================================================
-- TABLE 5: ANIMAL (Main table - normalised)
-- =====================================================
CREATE TABLE Animal (
    AnimalID TEXT PRIMARY KEY,
    AnimalName TEXT NOT NULL,
    Gender TEXT NOT NULL CHECK (Gender IN ('M', 'F')),
    YearArrived INTEGER NOT NULL CHECK (YearArrived >= 1900 AND YearArrived <= strftime('%Y', date('now'))),
    SpeciesID TEXT NOT NULL,
    DietID TEXT NOT NULL,
    KeeperID TEXT NOT NULL,
    EnclosureID TEXT NOT NULL,
    FOREIGN KEY (SpeciesID) REFERENCES Species(SpeciesID) ON DELETE RESTRICT,
    FOREIGN KEY (DietID) REFERENCES Diet(DietID) ON DELETE RESTRICT,
    FOREIGN KEY (KeeperID) REFERENCES Keeper(KeeperID) ON DELETE SET NULL,
    FOREIGN KEY (EnclosureID) REFERENCES Enclosure(EnclosureID) ON DELETE RESTRICT
);

-- =====================================================
-- PART 2: INSERT DATA FROM CSV (Normalised)
-- =====================================================

-- Insert Species Data
INSERT INTO Species (SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus) VALUES
('S3', 'Gorilla', 'Mammal', 'Troop', 'Threatened'),
('S4', 'Orang-utan', 'Mammal', 'Solitary', 'Critically Endangered'),
('S6', 'Rhinoceros', 'Mammal', 'Solitary', 'Critically Endangered'),
('S7', 'Crocodile', 'Reptile', 'Social', 'Vulnerable'),
('S8', 'Elephant', 'Mammal', 'Herd', 'Threatened'),
('S9', 'Armadillo', 'Mammal', 'Solitary', 'Endangered'),
('S10', 'Giant Tortoise', 'Reptile', 'Herd', 'Vulnerable'),
('S11', 'Lion', 'Mammal', 'Pride', 'Vulnerable'),
('S12', 'Raccoon', 'Mammal', 'Solitary', 'Least Concern'),
('S13', 'Leopard', 'Mammal', 'Solitary', 'Threatened'),
('S14', 'Chinchilla', 'Mammal', 'Solitary', 'Endangered'),
('S15', 'Tamarin', 'Mammal', 'Troop', 'Critically Endangered'),
('S16', 'Penguin', 'Bird', 'Group', 'Threatened'),
('S17', 'Sea Turtle', 'Reptile', 'Solitary', 'Endangered'),
('S18', 'Sloth', 'Mammal', 'Solitary', 'Endangered'),
('S19', 'Kakapo', 'Bird', 'Solitary', 'Endangered'),
('S20', 'Hippopotamus', 'Mammal', 'Herd', 'Vulnerable');

-- Insert Diet Data
INSERT INTO Diet (DietID, DietType, NumberOfFeedsPerDay) VALUES
('D1', 'Omnivore', 6),
('D2', 'Herbivore', 6),
('D3', 'Carnivore', 4),
('D4', 'Omnivore', 1),
('D5', 'Herbivore', 1),
('D6', 'Carnivore', 3),
('D7', 'Omnivore', 2),
('D8', 'Herbivore', 2),
('D9', 'Omnivore', 4),
('D10', 'Omnivore', 5),
('D11', 'Omnivore', 3),
('D12', 'Herbivore', 3);

-- Insert Keeper Data
INSERT INTO Keeper (KeeperID, KeeperName, KeeperDOB, KeeperRank) VALUES
('K1', 'Dave', '1964-06-18', 'Senior'),
('K2', 'Kayden', '1985-01-21', 'Junior'),
('K3', 'Suki', '1998-08-09', 'Standard'),
('K4', 'Temi', '2000-04-16', 'Senior');

-- Insert Enclosure Data
INSERT INTO Enclosure (EnclosureID, EnclosureType, Location) VALUES
('E1', 'Moat', 'North'),
('E2', 'Glass', 'North'),
('E3', 'Fence', 'South'),
('E4', 'Walled', 'East'),
('E5', 'Pen', 'West'),
('E6', 'Field', 'Central'),
('E7', 'Aquarium', 'South');

-- Insert Animal Data (from the CSV provided - normalised)
INSERT INTO Animal (AnimalID, AnimalName, Gender, YearArrived, SpeciesID, DietID, KeeperID, EnclosureID) VALUES
('A4', 'Oliver', 'M', 2011, 'S3', 'D1', 'K1', 'E2'),
('A6', 'Roger', 'M', 2000, 'S4', 'D1', 'K1', 'E1'),
('A7', 'Clive', 'M', 2013, 'S6', 'D2', 'K2', 'E3'),
('A8', 'Eddie', 'M', 2016, 'S7', 'D3', 'K2', 'E4'),
('A9', 'Arnie', 'M', 2012, 'S8', 'D2', 'K3', 'E5'),
('A10', 'Gavin', 'M', 2015, 'S9', 'D1', 'K3', 'E3'),
('A11', 'Lucy', 'F', 2011, 'S10', 'D2', 'K4', 'E2'),
('A12', 'Robbie', 'M', 2017, 'S11', 'D3', 'K4', 'E3'),
('A13', 'Laura', 'F', 2018, 'S12', 'D1', 'K1', 'E4'),
('A14', 'Casey', 'F', 2013, 'S13', 'D3', 'K2', 'E5'),
('A15', 'Trevor', 'M', 2000, 'S14', 'D2', 'K2', 'E2'),
('A16', 'Polly', 'F', 2017, 'S15', 'D1', 'K3', 'E3'),
('A17', 'Sarah', 'F', 2015, 'S16', 'D1', 'K3', 'E4'),
('A18', 'Stan', 'M', 2018, 'S17', 'D1', 'K4', 'E5'),
('A19', 'Kara', 'F', 2001, 'S18', 'D1', 'K4', 'E2'),
('A20', 'Henry', 'M', 2003, 'S19', 'D2', 'K1', 'E3'),
('A22', 'Eliza', 'F', 2003, 'S8', 'D2', 'K1', 'E4'),
('A23', 'George', 'M', 2000, 'S3', 'D1', 'K2', 'E5'),
('A24', 'Carlos', 'M', 2017, 'S7', 'D3', 'K2', 'E2'),
('A25', 'Lenie', 'F', 2015, 'S11', 'D3', 'K3', 'E3'),
('A26', 'Roberta', 'F', 2018, 'S12', 'D1', 'K3', 'E4'),
('A27', 'Peter', 'M', 2001, 'S16', 'D1', 'K4', 'E5'),
('A28', 'Percy', 'M', 2003, 'S16', 'D1', 'K4', 'E2'),
('A29', 'Petal', 'F', 2003, 'S16', 'D1', 'K1', 'E3'),
('A30', 'Sammie', 'F', 2013, 'S18', 'D1', 'K1', 'E4'),
('A31', 'Lionel', 'M', 2016, 'S11', 'D3', 'K2', 'E5'),
('A32', 'Gertrude', 'F', 2012, 'S3', 'D1', 'K2', 'E2'),
('A33', 'Olive', 'F', 2015, 'S4', 'D1', 'K3', 'E3'),
('A34', 'Ossie', 'M', 2011, 'S4', 'D1', 'K3', 'E4'),
('A35', 'Lena', 'F', 2017, 'S13', 'D3', 'K4', 'E5'),
('A36', 'Rommy', 'F', 2018, 'S6', 'D2', 'K4', 'E2'),
('A37', 'Tulisa', 'F', 2013, 'S15', 'D1', 'K1', 'E3'),
('A38', 'Chrissie', 'F', 2000, 'S7', 'D3', 'K1', 'E4'),
('A39', 'Elsie', 'F', 2017, 'S8', 'D2', 'K2', 'E5'),
('A40', 'Colin', 'M', 2015, 'S7', 'D3', 'K2', 'E2'),
('A41', 'Hattie', 'F', 2018, 'S20', 'D2', 'K3', 'E3'),
('A42', 'Robbie', 'M', 2017, 'S6', 'D2', 'K3', 'E4'),
('A43', 'Luna', 'F', 2018, 'S11', 'D3', 'K4', 'E5'),
('A44', 'Rebbi', 'M', 2013, 'S12', 'D1', 'K4', 'E2'),
('A45', 'Penni', 'F', 2000, 'S16', 'D1', 'K1', 'E3'),
('A46', 'Emmie', 'F', 2000, 'S8', 'D2', 'K1', 'E4'),
('A47', 'Lope', 'M', 2017, 'S13', 'D3', 'K2', 'E5'),
('A48', 'Cressida', 'F', 2015, 'S14', 'D2', 'K2', 'E2'),
('A49', 'Tommy', 'M', 2018, 'S15', 'D1', 'K3', 'E3');

-- =====================================================
-- PART 3: DATA VALIDATION VIEWS (Data Entry Forms equivalents)
-- =====================================================

-- Form 1: Animal Registration Form (with validation checks)
CREATE VIEW AnimalRegistrationForm AS
SELECT 
    'Form: Animal Registration' AS Form_Name,
    'Validation: Presence check, Range check (Year 1900-current), Gender lookup' AS Validation_Rules;

-- Form 2: Species Registration Form
CREATE VIEW SpeciesForm AS
SELECT 
    'Form: Species Registration' AS Form_Name,
    'Validation: Presence check, Conservation Status lookup (5 values)' AS Validation_Rules;

-- Form 3: Diet Registration Form
CREATE VIEW DietForm AS
SELECT 
    'Form: Diet Registration' AS Form_Name,
    'Validation: Range check (1-10 feeds), Diet Type lookup' AS Validation_Rules;

-- Form 4: Keeper Registration Form
CREATE VIEW KeeperForm AS
SELECT 
    'Form: Keeper Registration' AS Form_Name,
    'Validation: Age check (min 16 years), Rank lookup' AS Validation_Rules;

-- Form 5: Enclosure Registration Form
CREATE VIEW EnclosureForm AS
SELECT 
    'Form: Enclosure Registration' AS Form_Name,
    'Validation: Type lookup, Location presence check' AS Validation_Rules;

-- =====================================================
-- PART 4: QUERIES FOR TASK 3
-- =====================================================

-- QUERY 1: Alphabetical sorted list of keepers (ID, name, rank)
-- Design View Equivalent:
-- SELECT KeeperID, KeeperName, KeeperRank FROM Keeper ORDER BY KeeperName ASC;

CREATE VIEW Query1_KeepersSorted AS
SELECT KeeperID AS 'Keeper ID', 
       KeeperName AS 'Keeper Name', 
       KeeperRank AS 'Rank'
FROM Keeper 
ORDER BY KeeperName ASC;

-- QUERY 2: Number of animals in each enclosure type
CREATE VIEW Query2_AnimalsPerEnclosure AS
SELECT e.EnclosureType AS 'Enclosure Type',
       COUNT(a.AnimalID) AS 'Number of Animals'
FROM Enclosure e
LEFT JOIN Animal a ON e.EnclosureID = a.EnclosureID
GROUP BY e.EnclosureType
ORDER BY COUNT(a.AnimalID) DESC;

-- QUERY 3: Parameter query for keepers by rank (shows name and DOB)
-- In SQLite, parameter queries are handled in application layer
-- This view demonstrates the structure
CREATE VIEW Query3_KeepersByRank AS
SELECT KeeperName AS 'Keeper Name', 
       KeeperDOB AS 'Date of Birth',
       KeeperRank AS 'Rank'
FROM Keeper
WHERE KeeperRank = 'Senior';  -- Replace 'Senior' with parameter in actual use
-- Usage in app: SELECT * FROM Keeper WHERE KeeperRank = :rank;

-- QUERY 4: Species with more than 3 feeds per day
CREATE VIEW Query4_SpeciesHighFeeds AS
SELECT s.SpeciesType AS 'Species',
       d.NumberOfFeedsPerDay AS 'Feeds Per Day'
FROM Species s
JOIN Animal a ON s.SpeciesID = a.SpeciesID
JOIN Diet d ON a.DietID = d.DietID
WHERE d.NumberOfFeedsPerDay > 3
GROUP BY s.SpeciesType;

-- QUERY 5: Omnivores critically endangered
CREATE VIEW Query5_OmnivoresCriticallyEndangered AS
SELECT a.AnimalID AS 'Animal ID',
       a.YearArrived AS 'Arrival Year',
       s.SpeciesID AS 'Species ID',
       k.KeeperID AS 'Keeper ID',
       s.SpeciesType AS 'Species',
       s.ConservationStatus AS 'Status',
       d.DietType AS 'Diet'
FROM Animal a
JOIN Species s ON a.SpeciesID = s.SpeciesID
JOIN Diet d ON a.DietID = d.DietID
JOIN Keeper k ON a.KeeperID = k.KeeperID
WHERE d.DietType = 'Omnivore' 
  AND s.ConservationStatus = 'Critically Endangered';

-- =====================================================
-- PART 5: TASK 4 - ADVANCED REPORTING QUERIES
-- =====================================================

-- Query: Animals supervised by Dave and Temi, grouped by keeper
CREATE VIEW Query6_AnimalsByDaveAndTemi AS
SELECT k.KeeperName AS 'Keeper',
       a.AnimalID AS 'Animal ID',
       a.AnimalName AS 'Animal Name',
       s.SpeciesType AS 'Species'
FROM Animal a
JOIN Keeper k ON a.KeeperID = k.KeeperID
JOIN Species s ON a.SpeciesID = s.SpeciesID
WHERE k.KeeperName IN ('Dave', 'Temi')
ORDER BY k.KeeperName, a.AnimalName;

-- Animals per keeper with counts
CREATE VIEW Query7_AnimalsPerKeeperReport AS
SELECT k.KeeperName AS 'Keeper',
       COUNT(a.AnimalID) AS 'Number of Animals',
       GROUP_CONCAT(a.AnimalName) AS 'Animals Under Care'
FROM Keeper k
LEFT JOIN Animal a ON k.KeeperID = a.KeeperID
GROUP BY k.KeeperID
ORDER BY COUNT(a.AnimalID) DESC;

-- Master report with totals
CREATE VIEW Query8_MasterReportWithTotals AS
SELECT * FROM Query7_AnimalsPerKeeperReport
UNION ALL
SELECT 'TOTAL ANIMALS', COUNT(*), '' FROM Animal;

-- =====================================================
-- PART 6: AUTOMATED FUNCTIONS (Stored Procedures via Triggers)
-- =====================================================

-- Automated function 1: Auto-generate Animal ID on insert
-- (SQLite uses triggers for auto-numbering with custom format)
CREATE TABLE IF NOT EXISTS AnimalCounter (
    last_number INTEGER DEFAULT 100
);
INSERT INTO AnimalCounter (last_number) SELECT MAX(CAST(SUBSTR(AnimalID, 2) AS INTEGER)) FROM Animal WHERE AnimalID GLOB 'A*';

-- Trigger to auto-assign Animal ID
DROP TRIGGER IF EXISTS auto_animal_id;
CREATE TRIGGER auto_animal_id BEFORE INSERT ON Animal
WHEN NEW.AnimalID IS NULL OR NEW.AnimalID = ''
BEGIN
    UPDATE AnimalCounter SET last_number = last_number + 1;
    SELECT 
        CASE 
            WHEN NEW.AnimalID IS NULL OR NEW.AnimalID = '' 
            THEN 'A' || CAST((SELECT last_number FROM AnimalCounter) AS TEXT)
            ELSE NEW.AnimalID
        END;
END;

-- Automated function 2: Update feeding schedule log
CREATE TABLE FeedingLog (
    LogID INTEGER PRIMARY KEY AUTOINCREMENT,
    AnimalID TEXT,
    FeedDate DATE,
    FeedTime TIME,
    FOREIGN KEY (AnimalID) REFERENCES Animal(AnimalID)
);

-- Trigger to log feeding when scheduled
DROP TRIGGER IF EXISTS log_feeding;
CREATE TRIGGER log_feeding AFTER UPDATE OF DietID ON Animal
BEGIN
    INSERT INTO FeedingLog (AnimalID, FeedDate, FeedTime)
    VALUES (NEW.AnimalID, date('now'), time('now'));
END;

-- Automated function 3: Calculate animal age
CREATE VIEW AnimalAges AS
SELECT AnimalID, AnimalName,
       (strftime('%Y', date('now')) - YearArrived) AS Age,
       CASE 
           WHEN (strftime('%Y', date('now')) - YearArrived) < 5 THEN 'Young'
           WHEN (strftime('%Y', date('now')) - YearArrived) BETWEEN 5 AND 15 THEN 'Adult'
           ELSE 'Senior'
       END AS AgeCategory
FROM Animal;

-- =====================================================
-- PART 7: DATA INTEGRITY FEATURES
-- =====================================================

-- Indexes for performance
CREATE INDEX idx_animal_species ON Animal(SpeciesID);
CREATE INDEX idx_animal_keeper ON Animal(KeeperID);
CREATE INDEX idx_animal_enclosure ON Animal(EnclosureID);
CREATE INDEX idx_keeper_name ON Keeper(KeeperName);
CREATE INDEX idx_species_status ON Species(ConservationStatus);

-- Check constraint validation queries
CREATE VIEW ValidationReport AS
SELECT 'Keeper Age Validation' AS Check_Name,
       COUNT(*) AS Invalid_Records,
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END AS Status
FROM Keeper
WHERE (strftime('%Y', date('now')) - strftime('%Y', KeeperDOB)) < 16
UNION ALL
SELECT 'Feeds Per Day Validation',
       COUNT(*),
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM Diet
WHERE NumberOfFeedsPerDay < 1 OR NumberOfFeedsPerDay > 10
UNION ALL
SELECT 'Year Arrived Validation',
       COUNT(*),
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM Animal
WHERE YearArrived > strftime('%Y', date('now'));

-- =====================================================
-- PART 8: COMPREHENSIVE REPORTING VIEWS
-- =====================================================

-- Complete Animal Management Report
CREATE VIEW CompleteAnimalReport AS
SELECT a.AnimalID,
       a.AnimalName,
       a.Gender,
       a.YearArrived,
       s.SpeciesType,
       s.ConservationStatus,
       s.Lifestyle,
       d.DietType,
       d.NumberOfFeedsPerDay,
       k.KeeperName,
       k.KeeperRank,
       e.EnclosureType,
       e.Location
FROM Animal a
JOIN Species s ON a.SpeciesID = s.SpeciesID
JOIN Diet d ON a.DietID = d.DietID
JOIN Keeper k ON a.KeeperID = k.KeeperID
JOIN Enclosure e ON a.EnclosureID = e.EnclosureID;

-- Conservation Status Summary
CREATE VIEW ConservationSummary AS
SELECT ConservationStatus,
       COUNT(*) AS NumberOfSpecies,
       GROUP_CONCAT(DISTINCT SpeciesType) AS Species
FROM Species
GROUP BY ConservationStatus
ORDER BY 
    CASE ConservationStatus
        WHEN 'Critically Endangered' THEN 1
        WHEN 'Endangered' THEN 2
        WHEN 'Threatened' THEN 3
        WHEN 'Vulnerable' THEN 4
        ELSE 5
    END;

-- Keeper Workload Analysis
CREATE VIEW KeeperWorkload AS
SELECT k.KeeperName,
       k.KeeperRank,
       COUNT(a.AnimalID) AS AnimalsUnderCare,
       COUNT(DISTINCT a.SpeciesID) AS DistinctSpecies,
       COUNT(DISTINCT a.EnclosureID) AS EnclosuresManaged
FROM Keeper k
LEFT JOIN Animal a ON k.KeeperID = a.KeeperID
GROUP BY k.KeeperID
ORDER BY AnimalsUnderCare DESC;

-- Enclosure Occupancy Report
CREATE VIEW EnclosureOccupancy AS
SELECT e.EnclosureID,
       e.EnclosureType,
       e.Location,
       COUNT(a.AnimalID) AS CurrentOccupancy,
       CASE 
           WHEN COUNT(a.AnimalID) = 0 THEN 'Empty'
           WHEN COUNT(a.AnimalID) <= 3 THEN 'Low'
           WHEN COUNT(a.AnimalID) <= 6 THEN 'Medium'
           ELSE 'High'
       END AS OccupancyLevel
FROM Enclosure e
LEFT JOIN Animal a ON e.EnclosureID = a.EnclosureID
GROUP BY e.EnclosureID;

-- =====================================================
-- PART 9: TESTING QUERIES (for test plan)
-- =====================================================

-- Test 1: Normal data validation - count all records
SELECT 'Total Animals' AS Test, COUNT(*) AS Result FROM Animal
UNION
SELECT 'Total Keepers', COUNT(*) FROM Keeper
UNION
SELECT 'Total Species', COUNT(*) FROM Species
UNION
SELECT 'Total Enclosures', COUNT(*) FROM Enclosure;

-- Test 2: Referential integrity check
SELECT 'Animals with invalid Species' AS Test, COUNT(*) AS InvalidCount
FROM Animal a
LEFT JOIN Species s ON a.SpeciesID = s.SpeciesID
WHERE s.SpeciesID IS NULL
UNION
SELECT 'Animals with invalid Keeper', COUNT(*)
FROM Animal a
LEFT JOIN Keeper k ON a.KeeperID = k.KeeperID
WHERE k.KeeperID IS NULL
UNION
SELECT 'Animals with invalid Enclosure', COUNT(*)
FROM Animal a
LEFT JOIN Enclosure e ON a.EnclosureID = e.EnclosureID
WHERE e.EnclosureID IS NULL;

-- Test 3: Extreme data check
SELECT 'Feeds > 10' AS Test, COUNT(*) AS ExtremeCount FROM Diet WHERE NumberOfFeedsPerDay > 10
UNION
SELECT 'Year arrived > current year', COUNT(*) FROM Animal WHERE YearArrived > 2025;

-- =====================================================
-- PART 10: USERS AND PERMISSIONS (SQLite compatible)
-- =====================================================

-- Create views for different user roles
-- Manager view (all data)
CREATE VIEW ManagerAccess AS SELECT * FROM CompleteAnimalReport;

-- Keeper view (limited data)
CREATE VIEW KeeperAccess AS
SELECT AnimalName, SpeciesType, EnclosureType, Location, DietType, NumberOfFeedsPerDay
FROM CompleteAnimalReport;

-- Admin view (with sensitive data)
CREATE VIEW AdminAccess AS
SELECT * FROM CompleteAnimalReport
UNION ALL
SELECT * FROM KeeperWorkload;

-- =====================================================
-- PART 11: SAMPLE DATA ENTRY FORMS (as queries)
-- =====================================================

-- Form validation lookup values
CREATE VIEW LookupValues AS
SELECT 'Gender' AS Field, 'M' AS Value UNION SELECT 'Gender', 'F'
UNION
SELECT 'KeeperRank', 'Junior' UNION SELECT 'KeeperRank', 'Standard' UNION SELECT 'KeeperRank', 'Senior'
UNION
SELECT 'ConservationStatus', 'Critically Endangered' UNION SELECT 'ConservationStatus', 'Endangered'
UNION SELECT 'ConservationStatus', 'Threatened' UNION SELECT 'ConservationStatus', 'Vulnerable'
UNION SELECT 'ConservationStatus', 'Least Concern'
UNION
SELECT 'DietType', 'Omnivore' UNION SELECT 'DietType', 'Herbivore' UNION SELECT 'DietType', 'Carnivore'
UNION
SELECT 'EnclosureType', 'Moat' UNION SELECT 'EnclosureType', 'Field' UNION SELECT 'EnclosureType', 'Aquarium'
UNION SELECT 'EnclosureType', 'Glass' UNION SELECT 'EnclosureType', 'Fence' UNION SELECT 'EnclosureType', 'Walled'
UNION SELECT 'EnclosureType', 'Pen';

-- =====================================================
-- PART 12: FINAL SYSTEM VERIFICATION QUERIES
-- =====================================================

-- Verify all tables populated
SELECT '=== DATABASE STATUS ===' AS Status;
SELECT 'Table Name', 'Row Count' FROM 
(SELECT 'Animal' AS TableName, COUNT(*) AS RowCount FROM Animal
UNION SELECT 'Species', COUNT(*) FROM Species
UNION SELECT 'Diet', COUNT(*) FROM Diet
UNION SELECT 'Keeper', COUNT(*) FROM Keeper
UNION SELECT 'Enclosure', COUNT(*) FROM Enclosure);

-- Display sample of key reports
SELECT '=== SAMPLE REPORTS ===';
SELECT 'Query 1 - Keepers Alphabetical' AS Report;
SELECT * FROM Query1_KeepersSorted;

SELECT 'Query 2 - Animals per Enclosure';
SELECT * FROM Query2_AnimalsPerEnclosure;

SELECT 'Query 5 - Omnivores Critically Endangered';
SELECT * FROM Query5_OmnivoresCriticallyEndangered;

SELECT 'Query 7 - Animals per Keeper';
SELECT * FROM Query7_AnimalsPerKeeperReport;

-- =====================================================
-- END OF DATABASE SYSTEM
-- =====================================================
