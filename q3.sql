-- Q3: AddSubscriberIfNotExists(IN sub_name VARCHAR(100)) - Adds a new subscriber checking if the subscriber name already exists

USE SQLLAB2;
DELIMITER //
CREATE PROCEDURE AddSubscriberIfNotExists(IN sub_name VARCHAR(100))
BEGIN
    DECLARE subscriber_count INT DEFAULT 0;
    DECLARE new_subscriber_id INT;
    SELECT COUNT(*) INTO subscriber_count 
    FROM Subscribers 
    WHERE SubscriberName = sub_name;
    IF subscriber_count = 0 THEN
        SELECT COALESCE(MAX(SubscriberID), 0) + 1 INTO new_subscriber_id FROM Subscribers;
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) 
        VALUES (new_subscriber_id, sub_name, CURDATE());
        SELECT CONCAT('added ', sub_name) AS Result;
    ELSE
        SELECT CONCAT(sub_name, 'exists') AS Result;
    END IF; 
END //
DELIMITER ;