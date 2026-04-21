CREATE TABLE BT2SS6;
USE BT2SS6;

SELECT hotel_id, room_name, price_per_night
FROM Rooms
WHERE price_per_night = (
    SELECT MIN(price_per_night)
    FROM Rooms
    WHERE hotel_id = r.hotel_id
);