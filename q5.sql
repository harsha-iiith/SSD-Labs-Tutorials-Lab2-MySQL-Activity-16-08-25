-- Q5: Procedure with cursor that loops through each subscriber and calls GetWatchHistoryBySubscriber() to print their watch history

USE SQLLAB2;
DELIMITER //

CREATE PROCEDURE DisplayAllWatchHistory()
BEGIN
    DECLARE current_subscriber_id INT;
    DECLARE done INT DEFAULT 0;
    DECLARE subscriber_cursor CURSOR FOR
        SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    OPEN subscriber_cursor;
    read_subscribers: LOOP
        FETCH subscriber_cursor INTO current_subscriber_id;
        IF done = 1 THEN
            LEAVE read_subscribers;
        END IF;
        SELECT SubscriberName AS `Active_Subscriber`
        FROM Subscribers
        WHERE SubscriberID = current_subscriber_id;
        CALL GetWatchHistoryBySubscriber(current_subscriber_id);
    END LOOP;
    CLOSE subscriber_cursor;
END //

DELIMITER ;