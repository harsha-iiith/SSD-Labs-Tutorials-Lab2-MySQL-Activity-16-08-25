-- Q1: ListAllSubscribers() - Stored procedure that uses a cursor to iterate through all Subscribers and prints their names
USE SQLLAB2;
DELIMITER //

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_name VARCHAR(100);
    DECLARE subscriber_cursor CURSOR FOR 
        SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    OPEN subscriber_cursor;
    read_loop: LOOP
        FETCH subscriber_cursor INTO sub_name;
        IF done THEN
            LEAVE read_loop;
        END IF;        
        SELECT  sub_name AS SubscriberInfo;
    END LOOP;
    CLOSE subscriber_cursor;
END //
DELIMITER ;