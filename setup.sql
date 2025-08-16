CREATE DATABASE IF NOT EXISTS SQLLAB2;
USE SQLLAB2;

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS WatchHistory;
DROP TABLE IF EXISTS Subscribers;
DROP TABLE IF EXISTS Shows;

-- Create Tables
CREATE TABLE Shows (
    ShowID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    ReleaseYear INT
);

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    SubscriptionDate DATE
);

CREATE TABLE WatchHistory (
    HistoryID INT PRIMARY KEY,
    ShowID INT,
    SubscriberID INT,
    WatchTime INT, -- Duration in minutes
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);

-- Insert Sample Data
INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES
(1, 'Stranger Things', 'Sci-Fi', 2016),
(2, 'The Crown', 'Drama', 2016),
(3, 'The Witcher', 'Fantasy', 2019),
(4, 'Breaking Bad', 'Crime', 2008),
(5, 'Game of Thrones', 'Fantasy', 2011),
(6, 'The Office', 'Comedy', 2005);

INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES
(1, 'Emily Clark', '2023-01-10'),
(2, 'Chris Adams', '2023-02-15'),
(3, 'Jordan Smith', '2023-03-05'),
(4, 'Alex Johnson', '2023-04-20'),
(5, 'Sarah Wilson', '2023-05-12');

INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES
(1, 1, 1, 100),
(2, 1, 2, 10),
(3, 2, 1, 20),
(4, 2, 2, 40),
(5, 2, 3, 10),
(6, 3, 2, 10),
(7, 3, 1, 10),
(8, 1, 3, 85),
(9, 2, 4, 150),
(10, 4, 1, 75),
(11, 4, 5, 200),
(12, 5, 6, 30);
