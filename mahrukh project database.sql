CREATE DATABASE IF NOT EXISTS SecuritySystem;
USE SecuritySystem;

-- Drop tables in reverse order of foreign key dependencies
DROP TABLE IF EXISTS Alerts;
DROP TABLE IF EXISTS AccessLogs;
DROP TABLE IF EXISTS Sensors;
DROP TABLE IF EXISTS Cameras;
DROP TABLE IF EXISTS Users;
-------------------
-- Table for Users
CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Role VARCHAR(50) NOT NULL,   -- e.g., Admin, Operator, Guard
    PasswordHash VARCHAR(255) NOT NULL
);

-- DML for Users
INSERT INTO Users (Name, Email, Role, PasswordHash)
VALUES 
('Ali Khan', 'ali@example.com', 'Admin', 'hash123'),
('Sara Ahmed', 'sara@example.com', 'Guard', 'hash456'),
('Bilal Hussain', 'bilal@example.com', 'Operator', 'hash789');

SELECT * FROM Users; -- View all users
UPDATE Users SET Role = 'Admin' WHERE UserID = 3; -- Update a role
DELETE FROM Users WHERE UserID = 2; -- Delete a user

-------------------------------------------------------
-- Table for Cameras
CREATE TABLE Cameras (
    CameraID INT PRIMARY KEY AUTO_INCREMENT,
    Location VARCHAR(100) NOT NULL,
    Status VARCHAR(20) NOT NULL,  -- e.g., Active, Inactive
    InstallationDate DATE
);

-- DML for Cameras
INSERT INTO Cameras (Location, Status, InstallationDate)
VALUES
('Main Gate', 'Active', '2025-01-15'),
('Lobby', 'Inactive', '2025-02-01'),
('Parking Lot', 'Active', '2025-03-05');

SELECT * FROM Cameras;
UPDATE Cameras SET Status = 'Inactive' WHERE CameraID = 1;
DELETE FROM Cameras WHERE CameraID = 2;

-------------------------------------------------------
-- Table for Sensors
CREATE TABLE Sensors (
    SensorID INT PRIMARY KEY AUTO_INCREMENT,
    Type VARCHAR(50) NOT NULL,    -- e.g., Motion, Door, Fire
    Location VARCHAR(100) NOT NULL,
    Status VARCHAR(20) NOT NULL,  -- e.g., Active, Inactive
    InstallationDate DATE
);

-- DML for Sensors
INSERT INTO Sensors (Type, Location, Status, InstallationDate)
VALUES
('Motion', 'Main Gate', 'Active', '2025-01-10'),
('Fire', 'Kitchen', 'Inactive', '2025-02-20'),
('Door', 'Back Entrance', 'Active', '2025-03-12');

SELECT * FROM Sensors;
UPDATE Sensors SET Status = 'Inactive' WHERE SensorID = 3;
DELETE FROM Sensors WHERE SensorID = 2;

-------------------------------------------------------
-- Table for Access Logs
CREATE TABLE AccessLogs (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    AccessTime DATETIME NOT NULL,
    AccessType VARCHAR(50) NOT NULL, -- e.g., Entry, Exit
    Location VARCHAR(100),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- DML for Access Logs
INSERT INTO AccessLogs (UserID, AccessTime, AccessType, Location)
VALUES
(1, '2025-03-01 08:30:00', 'Entry', 'Main Gate'),
(1, '2025-03-01 17:45:00', 'Exit', 'Main Gate'),
(3, '2025-03-02 09:00:00', 'Entry', 'Lobby');

SELECT * FROM AccessLogs;
UPDATE AccessLogs SET AccessType = 'Exit' WHERE LogID = 3;
DELETE FROM AccessLogs WHERE LogID = 2;

-------------------------------------------------------
-- Table for Alerts
CREATE TABLE Alerts (
    AlertID INT PRIMARY KEY AUTO_INCREMENT,
    SensorID INT,
    CameraID INT,
    AlertTime DATETIME NOT NULL,
    AlertType VARCHAR(50) NOT NULL,  -- e.g., Intrusion, Fire, System Error
    Status VARCHAR(20) NOT NULL,     -- e.g., Resolved, Pending
    FOREIGN KEY (SensorID) REFERENCES Sensors(SensorID),
    FOREIGN KEY (CameraID) REFERENCES Cameras(CameraID)
);

-- DML for Alerts
INSERT INTO Alerts (SensorID, CameraID, AlertTime, AlertType, Status)
VALUES
(1, 1, '2025-03-05 02:15:00', 'Intrusion', 'Pending'),
(3, 3, '2025-03-06 14:10:00', 'System Error', 'Resolved');

SELECT * FROM Alerts;
UPDATE Alerts SET Status = 'Resolved' WHERE AlertID = 1;
DELETE FROM Alerts WHERE AlertID = 2;