-- Q2: GetWatchHistoryBySubscriber(IN sub_id INT) - Returns all shows watched by the subscriber along with watch time

USE SQLLAB2;
DELIMITER //

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    SELECT 
        s.Title AS ShowTitle,
        s.Genre,
        s.ReleaseYear,
        wh.WatchTime,
        sub.SubscriberName
    FROM WatchHistory wh
    JOIN Shows s ON wh.ShowID = s.ShowID
    JOIN Subscribers sub ON wh.SubscriberID = sub.SubscriberID
    WHERE wh.SubscriberID = sub_id
    ORDER BY wh.WatchTime DESC;
END //

DELIMITER ;