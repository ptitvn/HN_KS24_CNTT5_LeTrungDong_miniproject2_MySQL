SELECT guest_name, phone FROM guests;

SELECT DISTINCT room_type FROM rooms;

SELECT room_type, price_per_day
FROM rooms
ORDER BY price_per_day ASC;

SELECT room_id, room_type, price_per_day
FROM rooms
WHERE price_per_day > 1000000;

SELECT booking_id, guest_id, room_id, check_in, check_out
FROM bookings
WHERE YEAR(check_in) = 2024 OR YEAR(check_out) = 2024;

SELECT room_type, COUNT(*) AS so_luong_phong
FROM rooms
GROUP BY room_type;
