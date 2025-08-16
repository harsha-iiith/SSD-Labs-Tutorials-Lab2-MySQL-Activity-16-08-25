CS6.302 - Software System Development
Lab 2: SQL Stored Procedures and Cursors

Name: Pittada Sai Harsha Vardhan
Roll Number: 2025204021

EXECUTION STEPS:
================

1. Setup Database:
   - Open MySQL Workbench
   - Create a new database: CREATE DATABASE SQLLAB2;
   - Use the database: USE SQLLAB2;

2. Create Tables and Insert Sample Data:
   - Execute the provided table creation and insertion statements in setup.sql first
   - This will create Shows, Subscribers, and WatchHistory tables with sample data

3. Execute Stored Procedures (in order):
   
   a) Question 1 - ListAllSubscribers():
      - Run q1.sql to create the procedure
      - Test: CALL ListAllSubscribers();
   
   b) Question 2 - GetWatchHistoryBySubscriber():
      - Run q2.sql to create the procedure
      - Test: CALL GetWatchHistoryBySubscriber(1);
   
   c) Question 3 - AddSubscriberIfNotExists():
      - Run q3.sql to create the procedure
      - Test: CALL AddSubscriberIfNotExists('John Doe');
   
   d) Question 4 - SendWatchTimeReport():
      - Run q4.sql to create the procedure
      - Test: CALL SendWatchTimeReport();
   
   e) Question 5 - DisplayAllSubscribersWatchHistory():
      - Run q5.sql to create the procedure
      - Test: CALL DisplayAllSubscribersWatchHistory();

GIT REPOSITORY LINK:
===================
https://github.com/harsha-iiith/SSD-Labs-Tutorials-Lab2-MySQL-Activity-16-08-25.git

FILES INCLUDED:
===============
- q1.sql: ListAllSubscribers() procedure
- q2.sql: GetWatchHistoryBySubscriber() procedure  
- q3.sql: AddSubscriberIfNotExists() procedure
- q4.sql: SendWatchTimeReport() procedure
- q5.sql: DisplayAllSubscribersWatchHistory() procedure
- README.TXT: This file with execution instructions